import { defineConfig } from 'vite';

export default defineConfig({
  base: './', // CRITICAL: Prevents 404 asset errors in Flutter
});
