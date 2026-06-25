import { defineConfig } from 'vite';

export default defineConfig({
  // Use relative paths for built assets so it can be deployed in subdirectories (like our MiniApp Local Server)
  base: './',
});
