import type { Config } from 'tailwindcss';

const config: Config = {
  content: ['./app/**/*.{js,ts,jsx,tsx}', './components/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        brand: {
          sky: 'rgb(var(--brand-sky) / <alpha-value>)',
          beige: 'rgb(var(--brand-beige) / <alpha-value>)',
          purple: 'rgb(var(--brand-purple) / <alpha-value>)',
        },
        navy: 'rgb(var(--brand-purple) / <alpha-value>)',
        charcoal: 'rgb(var(--brand-purple) / <alpha-value>)',
        accent: 'rgb(var(--brand-sky) / <alpha-value>)',
        soft: 'rgb(var(--brand-sky) / <alpha-value>)',
        white: 'rgb(var(--brand-beige) / <alpha-value>)',
        black: 'rgb(var(--brand-purple) / <alpha-value>)',
        slate: {
          50: 'rgb(var(--brand-beige) / <alpha-value>)',
          100: 'rgb(var(--brand-sky) / <alpha-value>)',
          200: 'rgb(var(--brand-sky) / <alpha-value>)',
          300: 'rgb(var(--brand-sky) / <alpha-value>)',
          400: 'rgb(var(--brand-sky) / <alpha-value>)',
          500: 'rgb(var(--brand-purple) / <alpha-value>)',
          600: 'rgb(var(--brand-purple) / <alpha-value>)',
          700: 'rgb(var(--brand-purple) / <alpha-value>)',
          800: 'rgb(var(--brand-purple) / <alpha-value>)',
          900: 'rgb(var(--brand-purple) / <alpha-value>)',
          950: 'rgb(var(--brand-purple) / <alpha-value>)',
        },
        orange: {
          200: 'rgb(var(--brand-sky) / <alpha-value>)',
          500: 'rgb(var(--brand-purple) / <alpha-value>)',
        },
        green: {
          50: 'rgb(var(--brand-sky) / <alpha-value>)',
          700: 'rgb(var(--brand-purple) / <alpha-value>)',
        },
        red: {
          50: 'rgb(var(--brand-beige) / <alpha-value>)',
          700: 'rgb(var(--brand-purple) / <alpha-value>)',
        },
      },
      boxShadow: {
        soft: '0 18px 45px rgb(var(--brand-purple) / 0.08)',
      },
    },
  },
  plugins: [],
};

export default config;
