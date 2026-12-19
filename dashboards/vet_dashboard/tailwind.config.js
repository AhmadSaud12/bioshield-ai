/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        bioshield: {
          primary: '#0d9488',
          secondary: '#0f766e',
          accent: '#14b8a6',
          dark: '#0a2e2b',
          light: '#ccfbf1',
          warning: '#f59e0b',
          danger: '#ef4444',
          success: '#22c55e',
          info: '#3b82f6',
        }
      }
    },
  },
  plugins: [],
};
