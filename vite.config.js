import { defineConfig } from 'vite'
import elm from 'vite-plugin-elm'

export default defineConfig({
    plugins: [elm()],
    base: './',
    build: {
        outDir: 'dist',
        assetsDir: 'assets',
    }
})
