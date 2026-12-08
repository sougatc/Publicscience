<#
  Download-Primary-Sources.ps1
  Fetches the primary sources cited in "Academic Publishing Cartel" into category folders.

  Run in Windows PowerShell or PowerShell 7:
    powershell -ExecutionPolicy Bypass -File .\Download-Primary-Sources.ps1
  Optional:  -Out "D:\Research\Publishing"   (default: Documents\Academic Publishing Sources)

  Safe to re-run: files already downloaded are skipped. Results go to index.csv;
  items that need a manual step are listed in MANUAL-STEPS.txt.
#>
param(
  [string]$Out = (Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Academic Publishing Sources')
)

$ErrorActionPreference = 'Stop'
$ProgressPreference    = 'SilentlyContinue'   # makes Invoke-WebRequest much faster in PS 5.1
try   { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor [Net.SecurityProtocolType]::Tls13 }
catch { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 }

$UA = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) research-download (personal use)'

# Category | File name | URL | Note
$sources = @(
  # ---------- 1. Corporate filings ----------
  @('1 Corporate filings','RELX - 2025 Annual Report on Form 20-F.pdf',
    'https://www.relx.com/~/media/Files/R/RELX-Group/documents/reports/20f/relx-form-20f-2025.pdf',
    'STM segment = Elsevier. Filed with SEC 19 Feb 2026.'),
  @('1 Corporate filings','RELX - 2025 Results presentation.pdf',
    'https://www.relx.com/~/media/Files/R/RELX-Group/documents/results/results-presentations/2025-results-presentation.pdf',
    'Segment revenue and adjusted operating profit tables.'),
  @('1 Corporate filings','Springer Nature - Annual Report 2025.pdf',
    'https://annualreport.springernature.com/2025/files/sn-annual-report-2025-en.pdf',
    'Full report incl. consolidated financial statements.'),
  @('1 Corporate filings','Informa - Annual Report 2025 - Strategic Report.pdf',
    'https://www.informa.com/globalassets/documents/investor-relations/2026/informa-annual-report-2025-strategic-report.pdf',
    'Taylor & Francis divisional results.'),
  @('1 Corporate filings','Informa - Annual Report 2025 - Financial Statements.pdf',
    'https://www.informa.com/globalassets/documents/investor-relations/2026/informa-annual-report-2025-financial-statements.pdf',
    'Segment note has T&F revenue and profit.'),
  @('1 Corporate filings','Informa - 2025 Full Year Results statement.pdf',
    'https://www.informa.com/globalassets/documents/investor-relations/2026/informa-2025-full-year-results-statement.pdf',
    ''),
  @('1 Corporate filings','Clarivate - 2025 Form 10-K.pdf',
    'https://s25.q4cdn.com/545999524/files/doc_downloads/2026/02/Clarivate-2025-10-K-As-Filed.pdf',
    'Academia & Government segment (Web of Science, JCR, ProQuest, Ex Libris).'),

  # ---------- 2. Peer-reviewed studies ----------
  @('2 Peer-reviewed studies','Lariviere Haustein Mongeon 2015 - Oligopoly of Academic Publishers - PLOS ONE.pdf',
    'https://journals.plos.org/plosone/article/file?id=10.1371/journal.pone.0127502&type=printable',
    'Final published version. doi:10.1371/journal.pone.0127502'),
  @('2 Peer-reviewed studies','Aczel Szaszi Holcombe 2021 - A billion-dollar donation - RIPR.pdf',
    'https://researchintegrityjournal.biomedcentral.com/track/pdf/10.1186/s41073-021-00118-2',
    'Final published version. doi:10.1186/s41073-021-00118-2'),
  @('2 Peer-reviewed studies','Butler et al 2023 - Oligopolys shift to open access - QSS (accepted manuscript).pdf',
    'https://zenodo.org/records/8322555/files/OligopolyOA-accepted.pdf',
    'Author-accepted manuscript. Final: doi:10.1162/qss_a_00272 (QSS 4(4):778-799).'),
  @('2 Peer-reviewed studies','Hanson et al 2024 - The strain on scientific publishing - arXiv v2.pdf',
    'https://arxiv.org/pdf/2309.15884v2',
    'arXiv v2 (Jul 2024). Final: doi:10.1162/qss_a_00327 (QSS 5(4):823-843). 4th author is Dan Brockington.'),
  @('2 Peer-reviewed studies','Shu et al 2018 - Is It Such a Big Deal - C&RL (preprint).pdf',
    'https://summit.sfu.ca/_flysystem/fedora/sfu_migrate/17710/16829-21204-1-pb.pdf',
    'Pre-print. Final: College & Research Libraries 79(6):785-798.'),

  # ---------- 3. Institutional and policy reports ----------
  @('3 Institutional reports','SPARC 2019 - Landscape Analysis - Aspesi et al.pdf',
    'https://www.ouvrirlascience.fr/wp-content/uploads/2019/04/SPARC-2019-Landscape-Analysis.pdf',
    'CC BY copy hosted by Ouvrir la Science (French national open science committee).'),
  @('3 Institutional reports','UNESCO 2021 - Recommendation on Open Science.pdf',
    'https://zenodo.org/records/5834767/files/unesco_openScienceDeclaration_379949eng.pdf',
    'Identical to UNESDOC pf0000379949.'),
  @('3 Institutional reports','STM 2021 - Global Brief - Economics and Market Size.pdf',
    'https://stm-assoc.org/wp-content/uploads/2024/08/2022_08_24_STM_White_Report_a4_v15.pdf',
    'Source of the ~$26.5-28bn STM market figures (Outsell data).'),
  @('3 Institutional reports','STM 2018 - The STM Report 5th edition.pdf',
    'https://webarchive.library.unt.edu/web/20201218225132/https://www.stm-assoc.org/2018_10_04_STM_Report_2018.pdf',
    'Archived copy (UNT web archive). Journal economics in section 2.4.'),
  @('3 Institutional reports','GAO-26-107738 - Federal Research Publishing Costs.pdf',
    'https://www.gao.gov/assets/gao-26-107738.pdf',
    'US GAO report, May 2026. Newer than your PDF; directly relevant.'),

  # ---------- 4. Open datasets ----------
  @('4 Datasets','OpenAPC - openapc-de full repository.zip',
    'https://github.com/OpenAPC/openapc-de/archive/refs/heads/master.zip',
    'About 100 MB. APC and transformative-agreement CSVs are in the data folder.')
)

$manual = @'
ITEMS THAT NEED A MANUAL STEP
=============================

Corporate filings
- Wiley Form 10-K, fiscal year ended 30 April 2026 (Research segment):
  SEC EDGAR -> https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=0000107140&type=10-K
  (or https://investors.wiley.com -> Financials -> SEC Filings). Save the 10-K as PDF/HTML.
- RELX glossy Annual Report 2025 (same numbers as the 20-F): https://www.relx.com/investors/annual-reports
- Springer Nature FY2025 results press release (17 Mar 2026): https://group.springernature.com -> Investor Relations

Reports
- UNESCO Open Science Outlook 1 (2023): https://doi.org/10.54677/GIIC6829  (download PDF from UNESDOC)
- SPARC 2026 Financial Landscape Analysis (Aspesi; RELX, Springer Nature, Wiley, Clarivate):
  https://sparcopen.org/our-work/landscape-analysis/   (also has the 2020 and 2021 updates)

Datasets
- ESAC Registry of transformative agreements: https://esac-initiative.org/about/transformative-agreements/agreement-registry/
  The table loads by JavaScript; use its export/download option in a browser.
- cOAlition S / Journal Checker Tool transformative-agreement CSVs (based on ESAC):
  https://journalcheckertool.org/transformative-agreements/
- OpenAlex: not a file - query the API (https://api.openalex.org) or the snapshot (https://docs.openalex.org).
- cOAlition S Journal Comparison Service (JCS): DISCONTINUED 30 April 2025. Only aggregate analyses remain, e.g.
  https://www.coalition-s.org/blog/journal-comparison-service-analysis-of-the-2022-data/

Not primary sources (left out on purpose)
- Buranyi (2017), The Guardian - journalism; read online.
- Schmitt (2018), Paywall: The Business of Scholarship - documentary film.
'@

New-Item -ItemType Directory -Force -Path $Out | Out-Null
Set-Content -Path (Join-Path $Out 'MANUAL-STEPS.txt') -Value $manual -Encoding UTF8

$results = @()
$i = 0
foreach ($s in $sources) {
  $i++
  $cat, $name, $url, $note = $s
  $dir  = Join-Path $Out $cat
  $dest = Join-Path $dir $name
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  Write-Host ("[{0}/{1}] {2}" -f $i, $sources.Count, $name)

  $status = ''
  if ((Test-Path $dest) -and ((Get-Item $dest).Length -gt 10KB)) {
    $status = 'already downloaded'
  } else {
    try {
      Invoke-WebRequest -Uri $url -OutFile $dest -UserAgent $UA -MaximumRedirection 10 -TimeoutSec 300 -UseBasicParsing
      # catch HTML error/login pages saved under a .pdf name
      $head = [IO.File]::ReadAllBytes($dest)[0..4]
      $magic = [Text.Encoding]::ASCII.GetString($head)
      if ($name -like '*.pdf' -and $magic -ne '%PDF-') {
        Rename-Item $dest ($dest + '.NOT-A-PDF.html') -Force
        $status = 'failed: got a web page, not a PDF (open the URL in a browser)'
      } else {
        $status = 'ok'
      }
    } catch {
      if (Test-Path $dest) { Remove-Item $dest -Force }
      $status = 'failed: ' + $_.Exception.Message
    }
    Start-Sleep -Milliseconds 800   # be polite to the servers
  }
  if ($status -like 'failed*') { Write-Host "   $status" -ForegroundColor Yellow }

  $bytes = if (Test-Path $dest) { (Get-Item $dest).Length } else { 0 }
  $results += [pscustomobject]@{
    category = $cat; file = $name; status = $status
    MB = [math]::Round($bytes / 1MB, 2); url = $url; note = $note
  }
}

$results | Export-Csv -Path (Join-Path $Out 'index.csv') -NoTypeInformation -Encoding UTF8

$ok   = ($results | Where-Object { $_.status -ne '' -and $_.status -notlike 'failed*' }).Count
$fail = ($results | Where-Object { $_.status -like 'failed*' }).Count
Write-Host ''
Write-Host "Done: $ok downloaded, $fail failed  ->  $Out" -ForegroundColor Green
Write-Host 'See index.csv for details and MANUAL-STEPS.txt for the items that need a browser.'
if ($fail -gt 0) { Write-Host 'Failed items: open the URL from index.csv in a browser and save it into the same folder.' -ForegroundColor Yellow }
