# byhand.

**A little piece of someone, in every letter.** byhand turns a photo of handwriting into a font you can install and type with.

**Live:** https://byhand-app.vercel.app

![byhand](docs/header.jpg)

## Try it (3 minutes, no account needed)

1. On the home page, under **Write it once, type it forever**, pick a hand (Lucy, Chris, Adam or Magda) and type. Your words appear in their writing.
2. Click **Start creating your font**, then **or try our sample sheet first**. To use your own handwriting, print the writing sheet (English or Polish) linked on the same page and add a photo of it.
3. **Check the letters.** Every character is found and labelled. Click one to fix its label or its box.
4. **Style & download.** Name the font, adjust weight, smoothing and spacing, then click **Download font (.ttf)**. It works in Word, Pages, Figma and Canva.

> **Sign-in is in test mode.** Saving to an account and **My library** need an e-mail sign-in link. The project still uses Supabase's built-in e-mail, which only sends links to members of the project's team, so a link sent to any other address won't arrive. Everything above works without an account, and the screenshot below shows the library. To open sign-in to everyone, add an SMTP provider (step 4 of [Set up your own Supabase project](#set-up-your-own-supabase-project)).

| Try a hand | Check the letters |
|---|---|
| ![Live demo](docs/02-try-a-hand.jpg) | ![Check the letters](docs/04-check-the-letters.jpg) |
| **Style & download** | **Your library** |
| ![Style and download](docs/06-style-and-download.jpg) | ![Your library](docs/07-your-library.jpg) |

## What's inside

| | |
|---|---|
| **AI** | A small neural network, trained on pen-stroke letter models, recognises each letter in the browser. The photo leaves the device only if you save it. |
| **Font building** | Letter outlines are traced from the photo and written into a TrueType file in the browser. Missing letters can be filled from the other case. |
| **Database** | Supabase Postgres (`photos` and `fonts` tables) and a private storage bucket. Row-level security: each user sees only their own rows and files. |
| **Authentication** | Supabase e-mail sign-in links, no passwords. |
| **Hosting** | Vercel, deployed on every push to `main`. |
| **Front end** | Plain HTML, CSS and JavaScript, with no framework and no build step. Light and dark mode. Works with a keyboard and a screen reader (checked with axe against WCAG 2.2 AA). |
| **Security** | A Content Security Policy on every page, plus `nosniff`, `X-Frame-Options: DENY` and a strict referrer policy (`vercel.json`). The only key in the code is Supabase's public one. |

## Project structure

```
public/                 everything that is served
  index.html            landing page with the live demo
  create/index.html     the studio: recognition, font building, saving
  library/index.html    saved fonts and photos (signed in)
  404.html              page not found
  css/base.css          shared design tokens and components
  css/notebook.css      the exercise-book look all pages share
  img/                  handwriting cut-outs, icons, link preview
  fonts/                the four family hands and Newsreader
  writing-sheet-*.pdf   printable alphabet sheets
supabase/schema.sql     tables, row-level security, storage bucket
tools/                  builds the writing sheets
docs/                   README images
vercel.json             headers and Vercel settings
```

## Run locally

```sh
python3 -m http.server 8000 --directory public
```

Open http://localhost:8000. Sign-in needs a web address like this one: a page opened from a file can't receive the link.

## Set up your own Supabase project

1. In **SQL Editor**, run `supabase/schema.sql`.
2. From **Project Settings → API**, copy the Project URL and the publishable key into `SUPABASE_URL` and `SUPABASE_KEY` in `public/create/index.html` and `public/library/index.html`. Never use the `service_role` key.
3. In **Authentication → URL Configuration**, set the Site URL to the live address and add every address the site runs at to **Redirect URLs**, for example `http://localhost:8000/**` and `https://<your-project>.vercel.app/**`.
4. To let anyone sign in, add an SMTP provider in **Authentication → Emails → SMTP Settings**. The built-in e-mail only reaches your Supabase team, a few times an hour.

## Deploy on Vercel

Import the GitHub repository. `vercel.json` covers everything: there is no install or build step and the site is served from `public/`, so the dashboard's build settings don't matter. Files outside `public/`, such as `supabase/schema.sql`, are never published.

## Privacy

Photos are processed in the browser. Nothing is uploaded unless you sign in and save it, and saved files sit in a private bucket that only your account can read. The family handwriting on the site is shared with the writers' permission.
