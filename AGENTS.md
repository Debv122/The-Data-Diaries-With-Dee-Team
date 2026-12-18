# Project Guidelines (`AGENTS.md`)

## Git & Deployment Workflow (Mandatory)
- **Always commit, pull, push to GitHub, and deploy to Vercel after every task.**
  1. Check `git status` and stage only the files you changed (avoid staging unrelated local changes if another session is working in parallel).
  2. Commit with a clear, descriptive message.
  3. Pull latest changes cleanly (`git pull --rebase --autostash origin main`).
  4. Push to GitHub (`git push origin main` on `https://github.com/sumailasherif/datadiarieswithdee`).
  5. Confirm the Vercel deployment is triggered/live on https://datadiarieswithdee.vercel.app (or trigger/redeploy via Vercel if auto-deploy did not run).
- Do not leave completed work uncommitted, unpulled, unpushed, or undeployed at the end of a task.

## Project & Deployment Info
- **Live Vercel URL:** https://datadiarieswithdee.vercel.app
- **Production Git Remote (`origin`):** `https://github.com/sumailasherif/datadiarieswithdee.git` (branch `main`)
- **Team Upstream Remote (`team`):** `https://github.com/Debv122/The-Data-Diaries-With-Dee-Team.git`
- **Vercel Dashboard:** https://vercel.com/data-diaries-with-dee1/datadiarieswithdee
