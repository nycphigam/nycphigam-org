# nycphigam

```bash
make setup
make run
```

Run `make help` to see all available commands.

## Images

Run `make optimize-images` after you add or replace a source image used by the site. The command creates or refreshes the adjacent `.optimized.webp` derivative only when the source image is newer. Use `scripts/optimize-images.sh --force` to rebuild every derivative.

The script requires `cwebp`, `fd`, and ImageMagick's `identify` command. Keep source images in the repository; templates and the gallery use the generated WebP files.

Uses the [Maxim Bootstrap theme](https://bootstrapmade.com/maxim-free-onepage-bootstrap-theme).
