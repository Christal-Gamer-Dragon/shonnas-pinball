# Shonna's Pinball Arcade

A pinball game made with love for Shonna. It has five tables (one is a secret), missions, a fruit cow collection, achievements and a leaderboard.

The whole game is one file, `index.html`. Open it in any web browser to play.

## Put it on the web with GitHub Pages

1. Upload `index.html` and this README to your GitHub repository.
2. In the repository, open **Settings**, then **Pages**.
3. Under **Build and deployment**, set **Source** to **Deploy from a branch**, pick the **main** branch and the **/ (root)** folder, then press **Save**.
4. After a minute or two the page shows your game's web address. It looks like `https://your-name.github.io/your-repo/`.

## Turn on the shared online leaderboard (optional, free)

Without this step the leaderboard still works, but each phone or computer only sees the scores played on it. These steps let everyone see everyone's scores.

1. Go to [supabase.com](https://supabase.com), sign up for free, and press **New project**. Pick any name and password, then wait a minute while it sets up.
2. In the left menu open **SQL Editor**. Paste in everything from `supabase-setup.sql` and press **Run**. You should see "Success".
3. Open **Project Settings**, then **API Keys**. Copy the **Publishable key** (it starts with `sb_publishable_`).
4. Open **Project Settings**, then **Data API** (or the **Connect** button at the top). Copy the **Project URL** (it looks like `https://abcdefgh.supabase.co`).
5. In `index.html`, find this line near the top of the script:

   ```js
   const LEADERBOARD={url:'',key:''};
   ```

   Paste your two values between the quotes, like this:

   ```js
   const LEADERBOARD={url:'https://abcdefgh.supabase.co',key:'sb_publishable_xxxxxxxx'};
   ```

6. Save the file and upload it to GitHub again.

The publishable key is meant to be public, so it is safe in a public repository. Never paste the **secret** key (it starts with `sb_secret_`) anywhere in the game.

### What is protected

- Visitors can only read scores and add new ones. Nobody can edit or delete scores from the website.
- Names must be 1 to 12 letters, numbers or spaces, and common bad words are blocked by both the game and the database.
- To remove a score, open **Table Editor** in Supabase, pick the `scores` table, and delete the row.

Because the game runs in the browser, a determined person could still send a made-up score. For a family game that is usually fine. If it happens, delete the row in Supabase.
