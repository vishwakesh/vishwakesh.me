# Vishwakesh — website source

This is the cleaned site root. Deploy the contents of this folder as the site root (for example, upload this folder to Netlify).

## What changed

- Fixed anime poster URLs. The old `kommodo.ai/i/...` URLs returned share-page HTML, not image bytes. The site now points to the direct public image assets and can fall back to a local cached poster.
- Reworked the Works gallery into a compact responsive grid: one column on narrow phones, two columns on tablets, and three on wider screens. Project details remain available in the existing project modal.
- Added AOS-style scroll reveals with `IntersectionObserver`, smooth scrolling, navigation underline motion, a smoothly expanding mobile menu, and subtle project-image movement.
- Added a reusable skill-bar fill animation utility. The current About content uses skill tags rather than measured skill percentages, so no proficiency values were invented.
- Added reduced-motion handling and updated `site-data.json` to use direct anime image URLs.

## Optional local anime image cache

The site loads anime covers from the direct image CDN by default. To also cache the posters inside `images/anime/` for fallback use, run:

```bash
bash download-images.sh
```

The script checks each response's content type before saving it, preventing HTML error/share pages from being stored as `.jpg` files.

## Files

- `index.html` — website
- `site-data.json` — structured site data
- `idols.json` — Idols page content
- `admin.html` — admin interface
- `download-images.sh` — optional anime poster cache script

## Opening animation

On each fresh page load, the site displays a short “Vishwakesh is here” intro. The top and bottom panels slide in opposite directions to reveal the homepage. It respects the visitor’s reduced-motion preference and does not replay during in-page navigation.


Fix in this revision: moved the opening-sequence CSS inside a valid style block. This prevents the browser from displaying the CSS source as text above the homepage.
