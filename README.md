# just-my-type

Just My Type turns a photo of handwriting into a font. Everything is in one static page, `public/index.html`: there is no build step and no dependencies.

## Run locally

```sh
python3 -m http.server 8000 --directory public
```

Open http://localhost:8000. Signing in needs a web address like this one: a page opened straight from a file can't receive the e-mail sign-in link.

## Accounts (Supabase)

1. In the Supabase dashboard, open **SQL Editor**, paste `supabase/schema.sql` and run it.
2. Under **Project Settings → API**, copy the Project URL and the publishable (anon) key into `SUPABASE_URL` and `SUPABASE_KEY` in `public/index.html`. Never use the `service_role` key here.
3. Under **Authentication → URL Configuration**, set the Site URL to the live address and add every address the page runs at to **Redirect URLs**, for example `http://localhost:8000/` and `https://<your-project>.vercel.app/`.

## Deploy on Vercel

Import the GitHub repository in Vercel. `vercel.json` sets everything: no install, no build, and the site is served from `public/`, so the dashboard's Framework, Build and Output settings don't matter. Files outside `public/`, such as `supabase/schema.sql`, are not published.
