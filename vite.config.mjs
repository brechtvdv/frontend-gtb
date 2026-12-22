import { defineConfig } from 'vite';
import { extensions, classicEmberSupport, ember } from '@embroider/vite';
import { babel } from '@rollup/plugin-babel';

// Tijdens ontwikkeling gaan API-aanroepen naar de lokale stack (app-gtb-website).
const backend = process.env.BACKEND ?? 'http://localhost:8080';
const api = [
  'news-items',
  'history-events',
  'products',
  'projects',
  'tips',
  'bezet',
  'aanvragen',
];
const proxy = Object.fromEntries(api.map((p) => [`^/${p}(\\?|$)`, backend]));

export default defineConfig({
  server: { proxy },
  preview: { proxy },
  plugins: [
    classicEmberSupport(),
    ember(),
    // extra plugins here
    babel({
      babelHelpers: 'runtime',
      extensions,
    }),
  ],
});
