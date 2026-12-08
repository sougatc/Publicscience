# Who Profits from Public Science?

A data brief on the economics of academic journal publishing: public funding, unpaid academic labour, concentration, profit margins, open-access fees and corporate ownership. December 2026.

## Deploy on Vercel

This is a **static site** (no framework, no build step, no server code). `vercel.json` already tells Vercel everything: framework "Other", no install or build command, and serve the `public/` folder. You don't need to change any settings.

**Important:** the folder you deploy must be the one that contains `vercel.json` directly (not a folder above it).

### Option A: Vercel CLI (no Git needed)

1. Install the CLI: `npm i -g vercel`
2. Open a terminal **in the folder that contains `vercel.json`** and run: `vercel --prod`
3. Accept the defaults.

### Option B: from GitHub

1. Put the contents of this ZIP at the **top level** of a new repository, so `vercel.json` and `public/` sit at the repository root.
2. In Vercel: **Add New → Project**, import the repository and click **Deploy**. Leave **Root Directory** as `./`.

If the repository already has these files inside a subfolder, set **Root Directory** to that subfolder in Project Settings → Build and Deployment, then redeploy.

## What's in the project

| Path | Contents |
|---|---|
| `vercel.json` | Vercel configuration (serves `public/`) |
| `public/index.html` | The complete interactive brief (the site's home page) |
| `public/figures/` | All nine figures as 4K PNG (3,840 px wide) |
| `public/svg/` | All nine figures as vector SVG |
| `public/data/` | CSV data behind each figure, plus the full data annex |
| `sources/` | Not published; reference only |
| `sources/Download-Primary-Sources.ps1` | Script that fetches the primary sources |

Once deployed, the files are also reachable directly, for example `/figures/Figure-4-margins-4K.png` or `/data/annex.csv`.

## Downloads

On your Vercel site, every "Download 4K PNG", "SVG", "Data (CSV)" and "Download all figures (ZIP)" button saves the file straight to the visitor's computer.

## External services

The page loads two things from CDNs: Google Fonts (Source Serif 4, Source Sans 3) and JSZip 3.10.1 from cdnjs for the ZIP button. Everything else is in `index.html`.

## Note on the bundled PNGs

The PNGs in `figures/` were rendered without the web fonts, so they use fallback typefaces. Figures downloaded from the live site use the same layout.

## Main sources

RELX, Informa, Springer Nature, Wiley and Clarivate filings (2025/FY2026); US GAO report GAO-26-107738 (2026); STM Association Global Brief (2021); Larivière et al. (2015); Aczel et al. (2021); Butler et al. (2023); Hanson et al. (2024); Shu et al. (2018). The full reference list and methodology are at the end of `index.html`.
