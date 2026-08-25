# Barnes Cricket Club - Committee Task Hub (GitHub / Supabase version)

This is the GitHub-hosted version of the Committee Task Hub. Compared to the
Claude.ai artifact version, two things changed:

- **No Claude login required, for anyone, ever.** Tasks are stored in a real
  database (Supabase) instead of Claude's artifact storage, so there's no
  paid-plan gate blocking committee members from seeing shared tasks.
- **The "Extract actions from notes" AI feature has been removed.** Keeping
  it would have meant running a small server to protect the Anthropic API
  key. This version is a static site with no server at all.

Everything else - the eight sections, task detail, history, overdue
flagging, completed archive, search/filter, the crest and Barnes CC styling
- works the same as before.

---

## One-time setup

### 1. Create a Supabase project

1. Go to [supabase.com](https://supabase.com) and sign up (free tier is
   plenty for this).
2. Create a new project. Pick any name and region; save the database
   password it gives you somewhere safe (you won't need it for this app,
   but Supabase asks for one).
3. Once the project is ready, open the **SQL Editor** (left sidebar) and
   paste in the contents of `supabase/schema.sql` from this project. Click
   **Run**. This creates the `tasks` table and opens it up for the
   no-login shared access this app needs.
4. Go to **Settings > API**. You'll need two values from this page in a
   moment: the **Project URL** and the **anon public** key.

### 2. Create the GitHub repository

1. On GitHub, create a new repository named exactly **`barnes-cc-task-hub`**.
   (You can use a different name, but then edit the `base` value in
   `vite.config.js` to match before you push.)
2. Push this entire folder to that repository:
   ```
   git init
   git add .
   git commit -m "Committee Task Hub"
   git branch -M main
   git remote add origin https://github.com/YOUR-USERNAME/barnes-cc-task-hub.git
   git push -u origin main
   ```

### 3. Add your Supabase keys as repository secrets

The site is built automatically by GitHub Actions, so the Supabase keys
need to be there as secrets (never committed into the code itself):

1. In your GitHub repo: **Settings > Secrets and variables > Actions**.
2. Click **New repository secret** and add:
   - `VITE_SUPABASE_URL` - the Project URL from Supabase step 1.4
   - `VITE_SUPABASE_ANON_KEY` - the anon public key from Supabase step 1.4

### 4. Turn on GitHub Pages

1. **Settings > Pages**.
2. Under **Source**, choose **GitHub Actions**.

That's it. Go to the **Actions** tab and watch the "Deploy to GitHub Pages"
workflow run (it triggers automatically after step 2's push, and again any
time you push future changes). When it finishes, your live URL is:

```
https://YOUR-USERNAME.github.io/barnes-cc-task-hub/
```

Send that link to the committee. No account, no login, works for everyone.

---

## Making changes later

Come back to Claude and ask for the change, or edit `src/App.jsx` directly.
Commit and push to `main` - the GitHub Action rebuilds and redeploys
automatically within a minute or two. Nothing needs to be "published" or
"unpublished"; it's just a normal website.

## Local development (optional)

```
npm install
cp .env.example .env   # then fill in your Supabase URL and anon key
npm run dev
```

## Good to know

- **No live sync.** Unlike the Claude version, this doesn't push updates to
  other open tabs automatically - refresh to see someone else's changes.
  (Supabase can do live sync too, via "Realtime" subscriptions, if you want
  that later - it's a small addition, just ask.)
- **Last write wins.** If two people edit the exact same task at the exact
  same moment, the second save wins. Same limitation as the Claude version.
- **The anon key is meant to be public.** It ends up visible in the built
  JavaScript, and that's fine - it's how Supabase's public-site model
  works. Security comes from the Row Level Security policies in
  `supabase/schema.sql`, not from hiding this key.
- **Free tier limits are generous for this.** Supabase's free tier covers
  500MB of database storage - a club task tracker will use a tiny fraction
  of that.
