# Jotham Hernandez — Portfolio

Personal research portfolio built with Nuxt 4, Vue 3 and Tailwind CSS v4.
Live at <https://www.jothamhernandez.com>.

## Structure

- `app/data/*.json` — all site content (experience, projects, publications, …)
- `app/pages/` — `index.vue` (main page), `cv.vue`, `privacy.vue`
- `app/components/`, `app/plugins/`, `app/assets/css/main.css` — UI and styling
- `public/` — static assets (portrait, project covers, OG image, robots.txt)

## Development

Requires Node.js 24.

```bash
npm ci          # install exact locked versions
npm run dev     # http://localhost:3000
npm run build   # production build in .output/
npm run preview # serve the production build
```

## Docker

```bash
docker build -t portfolio .
docker run -p 3000:3000 portfolio
```

The image runs the Nitro server as the unprivileged `node` user.

To build the arm64 image, push it to GHCR and restart the Kubernetes
deployment, run `scripts/deploy.sh` (needs `docker login ghcr.io` and a
configured `kubectl` context).

## Maintenance

Run `npm audit` after dependency updates. `package.json` pins patched versions
of transitive packages (`glob`, `minimatch`, `tar`) via `overrides`; drop an
override once upstream ships the fix.
