/** @type {import('tailwindcss').Config} */
export default {
  content: [
    './index.html',
    './src/**/*.{js,jsx}',
  ],
  theme: {
    extend: {
      colors: {
        primary: {
          50: '#eef7ff',
          100: '#d9edff',
          200: '#b8deff',
          300: '#8ecaff',
          400: '#61adff',
          500: '#3b8dff',
          600: '#216cf2',
          700: '#1b55cc',
          800: '#1a46a3',
          900: '#1a3b82',
        },
        accent: '#00c2a8',
        ink: '#0f172a',
      },
      fontFamily: {
        display: ['ui-sans-serif', 'system-ui', 'Segoe UI', 'Roboto', 'Helvetica', 'Arial'],
        body: ['ui-sans-serif', 'system-ui', 'Segoe UI', 'Roboto', 'Helvetica', 'Arial'],
      },
    },
  },
  plugins: [],
}

