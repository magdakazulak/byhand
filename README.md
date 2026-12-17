# byhand.

**A little piece of someone, in every letter.** byhand turns a photo of handwriting into a real font you can install and type with.

**Live:** https://byhand-app.vercel.app

![byhand](docs/header.jpg)

## Try the whole flow (about 3 minutes)

No account and no photo needed:

1. Open https://byhand-app.vercel.app. In **"Write it once, type it forever"**, pick a hand (Lucy, Chris, Adam or Magda) and type anything: it appears in their writing.
2. Click **Start creating your font**. In the studio, click **"or try our sample sheet first"** (or add a photo of your own handwriting; printable sheets in English and Polish are linked on the page).
3. **Check the letters.** Every character is found and labelled. Click one to correct its label or its box.
4. **Style & download.** Name the font, adjust stroke weight, smoothing and spacing, type in the preview, then **Download font (.ttf)**. It installs like any other font and works in Word, Pages, Figma or Canva.
5. Optional: **Sign in** (top right) with your e-mail (a sign-in link, no password), then **Save to my account**. Saved fonts and photos are in **My library**, where you can preview every font at once, download or delete them, and open a saved photo in the studio again.

| Try a hand | Check the letters |
|---|---|
| ![Live demo](docs/02-try-a-hand.jpg) | ![Check the letters](docs/04-check-the-letters.jpg) |
| **Style & download** | **Your library** |
| ![Style and download](docs/06-style-and-download.jpg) | ![Your library](docs/07-your-library.jpg) |

## What's inside

| | |
|---|---|
| **AI** | Letters are recognised by a small neural network trained on pen-stroke letter models. It runs in the browser, so the photo never leaves the device unless you save it. |
| **Font building** | Glyph outlines are traced from the photo and written into a TrueType file in the browser. Missing letters can be filled from the other case. |
| **Database** | Supabase Postgres: `photos` and `fonts` tables, plus a private storage bucket for the files. Row-level security means every user sees only their own rows and files. |
| **Authentication** | Supabase e-mail sign-in links (no passwords). |
| **Hosting** | Vercel, deployed automatically from the `main` branch on GitHub. |
| **Front end** | Plain HTML, CSS and JavaScript: no framework, no build step. Light and dark mode, keyboard and screen-reader friendly (checked with axe, WCAG 2.2 AA). |
| **Security** | A Content Security Policy on every page, `nosniff`, `X-Frame-Options: DENY` and a strict referrer policy (`vercel.json`). Only the public Supabase key is in the code. |

## Project structure

```
public/                 everything that is served
  index.html            landing page with the live demo
  create/index.html     the studio: recognition, font building, saving
  library/index.html    saved fonts and photos (signed in)
  404.html              page not found
  css/base.css          shared design tokens and components
  css/notebook.css      the exercise-book look every page shares
  img/                  handwriting cut out of the paper, ink only
  fonts/                the four family handwriting fonts and Newsreader
  writing-sheet-*.pdf   printable sheets to write the alphabet on
supabase/schema.sql     tables, row-level security and the storage bucket
tools/                  builds the printable writing sheets
docs/                   images for this README
vercel.json             headers and Vercel settings
```

## Run locally

```sh
python3 -m http.server 8000 --directory public
```

Open http://localhost:8000. Signing in needs a web address like this one: a page opened straight from a file can't receive the sign-in link.

## Set up your own Supabase project

1. In the Supabase dashboard, open **SQL Editor**, paste `supabase/schema.sql` and run it.
2. Under **Project Settings → API**, copy the Project URL and the publishable key into `SUPABASE_URL` and `SUPABASE_KEY` in `public/create/index.html` and `public/library/index.html`. Never use the `service_role` key here.
3. Under **Authentication → URL Configuration**, set the Site URL to the live address and add every address the site runs at to **Redirect URLs**, for example `http://localhost:8000/**` and `https://<your-project>.vercel.app/**`.
4. Supabase's built-in e-mail only sends sign-in links to members of your Supabase team, a few per hour. To let anyone sign in, add your own SMTP provider under **Authentication → Emails → SMTP Settings**.

## Deploy on Vercel

Import the GitHub repository in Vercel. `vercel.json` sets everything: no install, no build, and the site is served from `public/`, so the dashboard's Framework, Build and Output settings don't matter. Every push to `main` deploys. Files outside `public/`, such as `supabase/schema.sql`, are not published.

## Privacy

Photos are processed in the browser. Nothing is uploaded unless you sign in and choose to save it, and saved files sit in a private bucket only your account can read. The family handwriting shown on the site is shared with the writers' permission.
