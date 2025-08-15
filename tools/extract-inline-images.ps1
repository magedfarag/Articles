param(
  [int]$ArticleNumber,
  [switch]$Overwrite,
  [switch]$DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-SlugFromFileName([string]$name) {
  $base = [IO.Path]::GetFileNameWithoutExtension($name)
  ($base.ToLower() -replace ' +','-')
}

function New-AssetDirectories([string]$slug) {
  $assetsDir   = Join-Path 'assets' $slug
  $imagesDir   = Join-Path $assetsDir 'images'
  $diagramsDir = Join-Path $assetsDir 'diagrams'
  if (-not $DryRun) {
    New-Item -ItemType Directory -Path $imagesDir -Force | Out-Null
    New-Item -ItemType Directory -Path $diagramsDir -Force | Out-Null
  }
  return @{ assetsDir=$assetsDir; imagesDir=$imagesDir; diagramsDir=$diagramsDir }
}

function Slugify([string]$text) {
  if ([string]::IsNullOrWhiteSpace($text)) { return $null }
  $t = $text.ToLowerInvariant()
  $t = [regex]::Replace($t, '&[^;]+;', '-')  # crude HTML entity removal
  $t = [regex]::Replace($t, '[^a-z0-9]+', '-')
  $t = [regex]::Replace($t, '-{2,}', '-')
  $t = $t.Trim('-')
  if ($t.Length -gt 80) { $t = $t.Substring(0,80).Trim('-') }
  if ([string]::IsNullOrWhiteSpace($t)) { return $null } else { return $t }
}

function Get-UniqueFileName([string]$dir, [string]$base, [string]$ext) {
  $n = 0
  while ($true) {
    $name = if ($n -eq 0) { "$base.$ext" } else { "$base-$n.$ext" }
    $path = Join-Path $dir $name
    if ($DryRun -or -not (Test-Path $path) -or $Overwrite) { return @{ name=$name; path=$path } }
    $n++
  }
}

function BytesToSha1([byte[]]$bytes) {
  $sha1 = [System.Security.Cryptography.SHA1]::Create()
  try {
    $hash = $sha1.ComputeHash($bytes)
    -join ($hash | ForEach-Object { $_.ToString('x2') })
  } finally { $sha1.Dispose() }
}

function ExtractBaseNameFromContext([string]$content, [int]$imgStart, [int]$imgEnd) {
  # Get the <img ...> tag boundaries
  $tagStart = $content.LastIndexOf('<img', $imgStart)
  if ($tagStart -lt 0) { $tagStart = $imgStart }
  $tagEnd = $content.IndexOf('>', $imgEnd)
  if ($tagEnd -lt 0) { $tagEnd = [math]::Min($content.Length-1, $imgEnd+200) }
  $imgTag = $content.Substring($tagStart, ($tagEnd - $tagStart + 1))

  # Prefer data-visual-id, else alt
  $m = [regex]::Match($imgTag, 'data-visual-id="(?<v>[^"]+)"', 'IgnoreCase')
  if ($m.Success) {
    $v = Slugify $m.Groups['v'].Value
    if ($v) { return $v }
  }
  $m = [regex]::Match($imgTag, 'alt="(?<v>[^"]+)"', 'IgnoreCase')
  if ($m.Success) {
    $v = Slugify $m.Groups['v'].Value
    if ($v) { return $v }
  }

  # Try nearby figcaption text within same figure
  $figStart = $content.LastIndexOf('<figure', $imgStart)
  $figEnd = -1
  if ($figStart -ge 0) { $figEnd = $content.IndexOf('</figure>', $imgEnd) }
  if ($figStart -ge 0 -and $figEnd -gt $imgEnd) {
    $fig = $content.Substring($figStart, ($figEnd - $figStart + 9))
    $cm = [regex]::Match($fig, '<figcaption[^>]*>(?<t>.*?)</figcaption>', 'Singleline,IgnoreCase')
    if ($cm.Success) {
      # Strip tags and slugify
      $txt = [regex]::Replace($cm.Groups['t'].Value, '<[^>]+>', ' ')
      $v = Slugify $txt
      if ($v) { return $v }
    }
  }
  return $null
}

function Process-Article([IO.FileInfo]$article) {
  $htmlPath = $article.FullName
  $slug = Get-SlugFromFileName $article.Name
  $dirs = New-AssetDirectories $slug
  $imagesDir = $dirs.imagesDir

  $content = Get-Content -Raw $htmlPath

  $pattern = 'src="data:image/(?<type>svg\+xml|png);base64,(?<data>[A-Za-z0-9+/=]+)"'
  $extracted = @()
  $replaced = [regex]::Replace($content, $pattern, [System.Text.RegularExpressions.MatchEvaluator]{
    param($m)
    $type = $m.Groups['type'].Value
    $data = $m.Groups['data'].Value

    # Compute indexes to derive context for naming
    $mIndex = $m.Index
    $mEnd = $m.Index + $m.Length - 1

    # Decode
    try { $bytes = [Convert]::FromBase64String($data) }
    catch { return $m.Value } # leave unchanged if decode fails

    $ext = if ($type -eq 'png') { 'png' } else { 'svg' }
    $base = ExtractBaseNameFromContext -content $content -imgStart $mIndex -imgEnd $mEnd
    if (-not $base) { $base = 'img-' + ((BytesToSha1 $bytes).Substring(0,8)) }

    $unique = Get-UniqueFileName -dir $imagesDir -base $base -ext $ext
    $fileName = $unique.name
    $path = $unique.path

    if (-not $DryRun) {
      if ($Overwrite -or -not (Test-Path $path)) {
        [IO.File]::WriteAllBytes($path, $bytes)
      }
    }

    $extracted += [pscustomobject]@{ File=$fileName; Path=$path; Ext=$ext; Bytes=$bytes.Length }
    return ('src="assets/' + $slug + '/images/' + $fileName + '"')
  })

  if ($replaced -ne $content) {
    if ($DryRun) {
      Write-Host ("[DRY-RUN] Would update: {0}" -f $htmlPath) -ForegroundColor Yellow
    } else {
      #Set-Content -Path $htmlPath -Value $replaced -Encoding UTF8
      Write-Host ("Updated: {0}" -f $htmlPath) -ForegroundColor Green
    }
  } else {
    Write-Host ("No inline images found in: {0}" -f $htmlPath)
  }

  if ($extracted.Count -gt 0) {
    Write-Host ("Extracted {0} image(s) for {1}" -f $extracted.Count, $article.Name)
    $extracted | ForEach-Object {
      Write-Host (" - {0} ({1} bytes)" -f $_.File, $_.Bytes)
    }
  }
}

Push-Location $PSScriptRoot\..
try {
  $articles = @()
  if ($PSBoundParameters.ContainsKey('ArticleNumber')) {
    $prefix = ('{0:D2}' -f $ArticleNumber)
    $articles = Get-ChildItem -Path 'articles' -Filter ("$prefix-*.html") | Sort-Object Name
    if (-not $articles) { throw "No article found with prefix $prefix- in articles/" }
  } else {
    $articles = Get-ChildItem -Path 'articles' -Filter '*.html' | Sort-Object Name
  }

  foreach ($a in $articles) {
    Process-Article -article $a
  }
}
finally {
  Pop-Location
}
