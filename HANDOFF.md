# Project Handoff (`HANDOFF.md`)

## Standing Workflow Rule
- **Always commit, pull, push to GitHub, and deploy to Vercel after every task.** After verifying changes, stage only your modified files, commit with a clear message, run `git pull --rebase --autostash origin main`, push to `origin main`, and confirm the live Vercel deployment at https://datadiarieswithdee.vercel.app.

## Repository & Deployment
- **Live Website (Vercel):** https://datadiarieswithdee.vercel.app
- **Vercel Project:** https://vercel.com/data-diaries-with-dee1/datadiarieswithdee
- **Primary Remote (`origin`):** `https://github.com/sumailasherif/datadiarieswithdee.git` (`main` branch)
- **Team Remote (`team`):** `https://github.com/Debv122/The-Data-Diaries-With-Dee-Team.git`

## Recent Completed Changes
- Removed the **Community & Client Reviews** card (*“A weekly report that took 3 hours now takes 20 minutes.”*) from the hero proof strip in `index.html` and updated `.hero-proof-grid` to a 2-column grid for the remaining two proof cards (`1471462`).
- Removed Founder Bio, Corporate Training, and Python Coaching links from the footer (`4bf6a90`).
- Added Drive photos for 4 team members and displayed only Kambria & She Informed Initiative partners (`69d2b6a`).

## Notes for Next Session
- Project-level agent instructions are stored in `AGENTS.md` at the repo root (auto-loaded by Antigravity).
- Check `git status` before committing if multiple sessions are editing the workspace concurrently.
