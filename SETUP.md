# Setup — WFU Economics speaker sign-up site

About 15–20 minutes, all free. Three parts: put the files online (GitHub Pages),
create the database (Supabase), and connect the two.

## 1. Put the files in your repo
In **github.com/falbav/WFUresearchseminar** → **Add file → Upload files** →
drag in `index.html`, `config.js`, `SETUP.md`, `supabase_setup.sql` → **Commit changes**.

## 2. Turn on GitHub Pages
Repo → **Settings** → **Pages** → under *Build and deployment*, Source = **Deploy
from a branch**, Branch = **main**, folder = **/ (root)** → **Save**.
After a minute your site is live at:
**https://falbav.github.io/WFUresearchseminar/**

It will open in **Preview mode** (sample data, nothing saved) until you finish step 4.

## 3. Create the free database (Supabase)
1. Go to **supabase.com** → sign up (free) → **New project**. Pick any name and a
   region close to NC (e.g. East US). Wait ~2 min for it to finish.
2. Left sidebar → **SQL Editor** → **New query** → paste the whole contents of
   **supabase_setup.sql** → **Run**. You should see "Success".
3. Left sidebar → **Project Settings** (gear) → **API**. Copy two things:
   - **Project URL** (like `https://abcd1234.supabase.co`)
   - the **anon public** key (a long string — the *anon* one, not *service_role*)

## 4. Connect them
Edit **config.js** in your repo (click the file → pencil icon) and paste your two
values between the quotes:

```js
SUPABASE_URL:      "https://abcd1234.supabase.co",
SUPABASE_ANON_KEY: "paste-the-anon-public-key",
HOST_PASSCODE:     "pick-a-passcode-for-hosts",
```

**Commit changes.** Reload the site — the yellow "Preview mode" banner disappears
and bookings now save for everyone.

## 5. Load the starter schedule (once)
On the live site, click **Host mode** (top right), enter your passcode, then
**Load starter schedule**. That fills in the spring speakers and their days.
After that you can **Add a speaker**, **Edit the day**, and set lunch/dinner rooms.

---

### Good to know
- **No logins.** Anyone with the link can book, cancel their own slot, and join
  lunch/dinner. Cancelling your own works on the same device you booked from; a
  host can cancel anything.
- The **anon key is safe to publish** — it's designed for public sites, and the
  database rules only allow the sign-up tables.
- **Host mode** is a convenience lock in the page, not real security (anyone
  technical could still write via the key), which is fine for a department sheet —
  think of it like a shared Google Sheet.
- The site keeps working if GitHub or Supabase change nothing; there's nothing to
  maintain month to month.
