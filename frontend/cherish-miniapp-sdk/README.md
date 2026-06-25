# Cherish MiniApp SDK

The official frontend SDK for developing Mini-Apps inside the Cherish Flutter framework.

## Installation

Currently, the SDK is installed via local path during development:
\`\`\`bash
npm install file:../cherish-miniapp-sdk
\`\`\`

## Usage

Import the SDK and use its methods to communicate with the Flutter Host Native layer:

\`\`\`typescript
import { request, setNavigationBarTitle } from '@cherish/miniapp-sdk';

// Change the Native AppBar Title
setNavigationBarTitle('My Awesome MiniApp');

// Fetch data using the Native Dio Client (Bypasses CORS)
const data = await request({
  url: 'https://jsonplaceholder.typicode.com/todos/1',
  method: 'GET'
});
\`\`\`

## ⚠️ Important Build Configuration

Because the Cherish Flutter Host extracts and serves Mini-Apps from nested local directories (e.g., \`http://127.0.0.1:8080/miniapps/{app_id}/{version}/\`), **you MUST use relative paths** for all your built assets (JS, CSS, images).

### Vite (Vue / React / Vanilla TS)
Add the \`base\` property to your \`vite.config.ts\`:
\`\`\`typescript
import { defineConfig } from 'vite';

export default defineConfig({
  base: './', // CRITICAL: Forces Vite to use relative paths for assets
});
\`\`\`

### Webpack / Create React App
Add the \`homepage\` property to your \`package.json\`:
\`\`\`json
{
  "homepage": "."
}
\`\`\`

### Vue CLI (Vue 2/3 without Vite)
Add \`publicPath\` to your \`vue.config.js\`:
\`\`\`javascript
module.exports = {
  publicPath: './'
}
\`\`\`
