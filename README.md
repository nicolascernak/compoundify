# Compoundify

A free personal finance tracker: enter what you start with, add each month's profit, and watch your balance grow.

Plain static site (no build step). Accounts and saved data use Supabase; hosting is Netlify.

## Files
- `index.html` – the whole app
- `config.js` – your Supabase project URL and public (anon) key
- `schema.sql` – run once in Supabase > SQL Editor to create the tables and privacy rules
- `netlify.toml` – hosting settings
- `favicon.svg` – tab icon

## One-time setup
1. Supabase: create a project, run `schema.sql` in the SQL Editor, copy the Project URL and anon key into `config.js`.
2. Supabase > Authentication > Sign In / Providers > Email: turn off "Confirm email" until a custom email sender is set up (the built-in sender is heavily rate limited).
3. Supabase > Authentication > URL Configuration: set Site URL to the Netlify address.
4. Netlify: Add new site > Import from Git > pick this repository. No build command; publish directory is the repo root.

Without `config.js` filled in, the site still works and saves to the visitor's browser only.
