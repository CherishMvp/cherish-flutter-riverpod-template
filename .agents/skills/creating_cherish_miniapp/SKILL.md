---
name: creating_cherish_miniapp
description: Step-by-step instructions for creating, configuring, and integrating a new frontend Mini-App into the Cherish Flutter Host.
---

# Creating a Cherish Mini-App

When asked to create a new Mini-App for the Cherish framework, you MUST follow this exact sequence to ensure it loads correctly in the Flutter host.

## 1. Scaffold the Frontend
1. Navigate to the `frontend/` directory.
2. Create the project: `npx -y create-vite@latest <app-name> --template vue-ts` (or `react-ts` if requested).
   > **CRITICAL RULE**: You MUST use a component-based modular framework (like Vue or React). Do NOT use `vanilla-ts` with `innerHTML` string injections. Engineering and maintainability are mandatory. Build the UI using proper components (.vue or .tsx files).

## 2. CRITICAL: Configure Asset Paths (Prevent 404s)
The Flutter `MiniAppLocalServer` serves files from nested directories. You MUST configure the frontend to use relative paths.
1. Create/Edit `vite.config.ts` (or equivalent) in the new project:
   \`\`\`typescript
   import { defineConfig } from 'vite';
   export default defineConfig({
     base: './', // CRITICAL: Prevents 404 asset errors in Flutter
   });
   \`\`\`

## 3. Link the SDK
1. In `package.json`, add the local SDK: `"@cherish/miniapp-sdk": "file:../cherish-miniapp-sdk"`.
2. Run `npm install`.

## 4. UI & Styling Requirements
1. **CRITICAL**: You MUST add the following global CSS rule to eliminate the cheap-looking mobile tap highlight shadow on buttons and items:
   ```css
   * {
     -webkit-tap-highlight-color: transparent;
   }
   ```
2. Develop the UI according to requirements using the chosen component framework.
3. In the main entry file, initialize the native title:
   \`\`\`typescript
   import { setNavigationBarTitle } from '@cherish/miniapp-sdk';
   setNavigationBarTitle('Your App Title');
   \`\`\`

## 5. Build and Package
1. Run `npm run build`.
2. Zip the contents of the `dist/` directory and place the zip file in the Flutter host's `assets/` directory:
   \`\`\`bash
   Compress-Archive -Path dist\* -DestinationPath ..\..\assets\<app_name>.zip -Force
   \`\`\`

## 6. Host Integration
Modify `lib/features/miniapp/presentation/miniapp_market_page.dart`:
1. Add the new app's metadata to the `availableApps` list.
2. Update the `_installZipApp` method's `if/else` logic to map the new `appId` to the correct `assets/<app_name>.zip` file.

## 7. Self-Test / Verification
Before completing the task:
1. Run `dart analyze` to ensure Dart syntax is correct.
2. Start/Restart the Flutter app.
3. Install the app via the Market Page and verify that no `MiniAppLocalServer 404` errors appear in the console.
4. Verify that the JSBridge callbacks (like native title change) are executed successfully.
