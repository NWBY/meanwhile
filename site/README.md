# Meanwhile website

The landing page is a static Astro site. Use Node 22.23.4 or later and npm from this directory.

```sh
npm ci
npm run dev
npm run check
npm run build
npm run preview
```

Deploy the contents of `dist/`. Keep the whole checkout available at build time. Astro reads the planet mark from `../brand` and optimises the app tour from `../docs`. The three globe images are WebP exports of the native renderer on seed 3751 at each starting era. They do not read a live save. Fonts are served locally with their licences.

The default page includes local build instructions. Configure these optional variables at build time.

| Variable | Purpose |
| --- | --- |
| `MEANWHILE_REPOSITORY` | GitHub owner/repo for source and release links. Defaults to `GITHUB_REPOSITORY` in Actions. |
| `MEANWHILE_DOWNLOAD_URL` | URL of the published Mac ZIP. Enables both download buttons. |
| `MEANWHILE_TAG` | Version tag for release notes and checksum. Defaults to the latest release. |
| `MEANWHILE_SIGNING` | Set to `developer-id` only for a Developer ID signed and notarised download. |
| `SITE_BASE` | Deployment path, such as `/meanwhile/` for a project subdirectory. Defaults to `/`. |

The lockfile overrides SVGO’s selector dependencies to use the corrected CSS and DOM parsers. Revisit these overrides when updating Astro.
