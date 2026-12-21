# nycphigam

Django site for [nycphigam.org](https://www.nycphigam.org), deployed on Heroku.

```bash
make setup
make run
```

Run `make help` to see all available commands.

## Deployment

- **Heroku app**: `nycphigam`
- **Deploys**: merging to `main` auto-deploys via the Heroku GitHub integration.
  No deploy workflow lives in this repo — releases appear as `Deploy <sha>` in
  `heroku releases -a nycphigam`. The `release` phase runs migrations.
- **Stack**: heroku-24, 1 web dyno (Basic). Addons: `heroku-postgresql`
  (essential-0) and `mailgun` (powers outbound email). No worker dyno is scaled
  even though the Procfile defines one.
- **DNS**: only `www.nycphigam.org` is configured (CNAME to Heroku). The bare
  apex `nycphigam.org` has no DNS record.
- **No IaC**: the app is configured via the Heroku console. `app.json` is a
  stale, unenforced manifest (says heroku-22 + worker; reality is heroku-24, no
  worker) — treat the console as the source of truth until it's fixed or the
  infra moves to Terraform.
- Useful commands: `heroku apps:info -a nycphigam`,
  `heroku releases -a nycphigam`, `heroku domains -a nycphigam`,
  `heroku ps -a nycphigam`.

## Repository conventions

- GitHub: `nycphigam/nycphigam-org`, branch `main`.
- PR titles are linted for semantic commits
  (`.github/workflows/semantic-commits.yml`) — use Conventional Commits
  (`feat:`, `fix:`, `chore:`, …).
- Pages: `/` (index + photo gallery), `/pig` (Pig Dinner), `/dues`,
  `/treasurer-vacancy`. Templates in `templates/`, views in `views.py`.

## Images

Run `make optimize-images` after you add or replace a source image used by the
site. The command creates or refreshes the adjacent `.optimized.webp` derivative
only when the source image is newer. Use `scripts/optimize-images.sh --force` to
rebuild every derivative.

The script requires `cwebp`, `fd`, and ImageMagick's `identify` command. Keep
source images in the repository; templates and the gallery use the generated
WebP files.

The gallery auto-discovers photos in
`static/photos/gallery/<YYYY-MM_EventName>/` (see `views.py`); per-photo crop
overrides live in `GALLERY_CROP_POSITIONS`.

Uses the
[Maxim Bootstrap theme](https://bootstrapmade.com/maxim-free-onepage-bootstrap-theme).

## Contributing and license

See [CONTRIBUTING.md](CONTRIBUTING.md). No license is granted: the source is
visible for collaboration, but all rights are reserved.
