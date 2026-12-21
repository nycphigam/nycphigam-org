# Contributing

Thank you for helping maintain the nycphigam.org site.

## Workflow

1. Create a branch from `main`.
2. Make your change and run `make test`.
3. Open a pull request. Use a Conventional Commits title (`feat:`, `fix:`,
   `docs:`, `chore:`, …); CI checks this.
4. A maintainer reviews and merges. Merging to `main` deploys to production,
   so test locally first.

See [README.md](README.md) for local setup and deployment details.

## Secrets

Never commit secrets, such as API keys, passwords, or `.env` files. Configure
them as Heroku config vars. Stripe publishable keys (`pk_live_…`) are public
by design and are allowed; secret keys (`sk_…`, `rk_…`) are not.

Before you push, you can scan your changes with
[gitleaks](https://github.com/gitleaks/gitleaks):

```bash
gitleaks git . --config .gitleaks.toml
```

## Personal information

Do not commit personal information, such as member phone numbers, home
addresses, or private email addresses, unless the person agreed to publish it
on the site.
