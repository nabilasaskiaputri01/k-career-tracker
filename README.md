# K-Career Tracker

Personal career command center for a path into South Korea's entertainment and live-events industry.

## Included
- Supabase email/password authentication.
- Private per-user records protected by Row Level Security.
- Dashboard, Job Radar, Application Tracker, Skill & Language, Portfolio Manager, Scholarship & University, Industry Monitor, and Career Roadmap.
- Responsive layout and installable PWA shell.
- GitHub Pages deployment workflow.

## Supabase
Project ref: \`lnuumfjtvlqwwbvfrlpw\`. The initial schema has been applied. The browser uses a publishable key only. Never add a service-role or secret key to this repository.

If email confirmation is enabled, verify your email before signing in.

## Deploy
In GitHub repository Settings → Pages, choose **GitHub Actions** as the build source. Pushes to \`main\` trigger the workflow. Confirm Pages is available for this private repository and account plan.

## Security
Both public tables have RLS enabled. Each authenticated user can only access rows where their user ID matches the row owner.

## Limitations in this first release
Job and industry entries are user-curated; automated job-board scraping and weekly digests are not active. Add official source links and deadlines so research stays auditable. The roadmap is guidance, not a guarantee of employment or visa eligibility.
