# Copilot instructions

## Repository overview

This is a dependency-free static GitHub Pages personal website. There is no package manager, build step, or framework.

- `index.html` is a redirect to `src/pages/index.html`.
- `src/pages/*.html` are the actual pages (`index`, `about`, `publications`, `community`, `news`, and `cv`).
- `src/css/tokens.css` contains shared design tokens and all shared layout styles.
- `src/js/site.js` owns shared navigation, footer, social links, theme switching, mobile navigation, and reveal-on-scroll behavior.
- `src/data/publications.json` and `src/data/news.json` are fetched into the publications and news pages.
- `src/assets/` contains portraits, social preview images, and the CV PDF.
- `bump.sh` increments cache-busting versions for shared CSS/JS, portraits, and the CV.

## Working locally

There is no build or install step. Serve the repository from its root over HTTP because the publications and news pages use `fetch()`:

```sh
python3 -m http.server 8765
```

Then open `http://localhost:8765/` or `http://localhost:8765/src/pages/index.html`.

## Validation

There is no test runner or lint configuration.

- Validate one JSON feed directly:

  ```sh
  python3 -m json.tool src/data/publications.json >/dev/null
  python3 -m json.tool src/data/news.json >/dev/null
  ```

- For browser checks, serve the site locally and visit the changed page plus any pages that consume shared `site.js` or `tokens.css`.
- Run `./bump.sh` after changing `src/css/tokens.css`, `src/js/site.js`, portrait assets, or `src/assets/cv.pdf`; it updates `?v=` query parameters across the page and JS files.

## Architecture and page conventions

- Pages live under `src/pages/` and use relative URLs from that directory (`../css`, `../js`, `../assets`, `../data`).
- Every page includes a shared stylesheet and mount points:

  ```html
  <div id="site-nav"></div>
  <div id="site-footer"></div>
  <script src="../js/site.js?v=4"></script>
  ```

- Edit shared navigation or footer content in `src/js/site.js`, not separately in each HTML file.
- Shared visual primitives are in `src/css/tokens.css`. Page-specific styles may remain in `<style>` blocks in their page HTML, as they currently do on the home and some other pages.
- The root-level `index.html` redirect and each page's canonical metadata should remain aligned with the deployed URL structure.
- Maintain `lang="en"`, the viewport meta tag, Open Graph/Twitter metadata, and the theme default on page heads.

## Data and JavaScript conventions

- Keep `publications.json` objects compatible with `publications.html`: `year`, `venue`, `periodical`, `title`, `authors`, optional `url`, `links`, and `award`.
- Publication rendering is date/year-grouped and venue-filtered in `publications.html`. Preserve the `Ochieng` author match behavior and escaped output for data-derived fields.
- `news.json` entries use `date` and `text`; `text` is intentionally rendered as HTML, so only add trusted HTML from repository-maintained content.
- Shared theme state is stored in `localStorage`; account for blocked/private storage contexts and preserve the existing guarded behavior.
- Preserve accessibility attributes for navigation, theme controls, publication filters, and expandable author lists.
