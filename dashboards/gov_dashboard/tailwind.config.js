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
          primary: '#1e40af',
          secondary: '#1e3a8a',
          accent: '#3b82f6',
          dark: '#0c1e4a',
          light: '#dbeafe',
          warning: '#f59e0b',
          danger: '#ef4444',
          success: '#22c55e',
          info: '#06b6d4',
        }
      }
    },
  },
  plugins: [],
};
