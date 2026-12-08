# Who Profits from Public Science?

A data brief on the economics of academic journal publishing: public funding, unpaid academic labour, concentration, profit margins, open-access fees and corporate ownership. December 2026.

## Deploy on Vercel

This is a **static site**. It has no framework, no build step and no server code, so choose **"Other"** as the framework preset when you import it.

### Option A: Vercel CLI (no Git needed)

1. Install the Vercel CLI: `npm i -g vercel`
2. In this folder, run: `vercel --prod`
3. Accept the defaults. When asked about settings, leave the build command and install command empty and keep the output directory as the project root (`.`).

### Option B: from GitHub

1. Push this folder to a new GitHub repository.
2. In Vercel, choose **Add New → Project** and import the repository.
3. Use these settings:
   - **Framework Preset:** Other
   - **Root Directory:** `./` (or this folder, if it sits inside a larger repo)
   - **Build Command:** leave empty
   - **Output Directory:** leave empty (the project root is served)
   - **Install Command:** leave empty
4. Click **Deploy**.

`vercel.json` is already included. It turns on clean URLs, adds basic security headers, and caches the `figures/`, `svg/` and `data/` folders for a day.

## What's in the project

| Path | Contents |
|---|---|
| `index.html` | The complete interactive brief (the site's home page) |
| `vercel.json` | Vercel configuration |
| `figures/` | All nine figures as 4K PNG (3,840 px wide) |
| `svg/` | All nine figures as vector SVG |
| `data/` | CSV data behind each figure, plus the full data annex |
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
