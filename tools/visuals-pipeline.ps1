Param(
  [Parameter(Mandatory = $true)]
  [ValidatePattern('^\d{2}$')]
  [string]$ArticleNumber,

  # Optional toggles; by default the script renders and inlines.
  [switch]$RenderOnly,
  [switch]$InlineOnly,

  # Optional size budget used only to decide SVG vs PNG if both exist.
  [int]$MaxSvgKB = 150
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Log([string]$m) { Write-Host "[visuals] $m" }

function Get-ArticlePath([string]$num) {
  $prefix = ('{0:00}-' -f [int]$num)
  $candidates = Get-ChildItem -Path "articles" -File -Filter "$prefix*.html" | Sort-Object LastWriteTime -Descending
  if (!$candidates) { throw "No article found with prefix $prefix under 'articles/'." }
  return $candidates[0].FullName
}

function SlugFromFilename([string]$path) {
  $name = [IO.Path]::GetFileNameWithoutExtension($path)
  return ($name -replace '\s+', '-').ToLower()
}

function Get-MermaidCLI {
  $m = Get-Command mmdc -ErrorAction SilentlyContinue
  if ($m) { return "mmdc" }
  $npx = Get-Command npx -ErrorAction SilentlyContinue
  if ($npx) { return "npx @mermaid-js/mermaid-cli" }
  throw "Mermaid CLI not found. Install 'mmdc' or ensure 'npx @mermaid-js/mermaid-cli' is available."
}

function Render-Mermaid {
  Param([string]$In, [string]$SvgOut, [switch]$AlsoPng)
  if (-not (Test-Path $In)) { throw "Missing .mmd: $In" }
  $cli = Get-MermaidCLI
  & $cli -i $In -o $SvgOut -b transparent | Out-Null
  if (-not (Test-Path $SvgOut)) { throw "SVG not created: $SvgOut" }
  if ($AlsoPng) {
    $pngOut = [IO.Path]::ChangeExtension($SvgOut, ".png")
    & $cli -i $In -o $pngOut -b transparent | Out-Null
    if (-not (Test-Path $pngOut)) { throw "PNG not created: $pngOut" }
  }
}

function Choose-Image([string]$Svg, [string]$Png, [int]$MaxKb) {
  if ((Test-Path $Svg) -and -not (Test-Path $Png)) { return $Svg }
  if ((Test-Path $Svg) -and (Test-Path $Png)) {
    $svgKb = [math]::Round((Get-Item $Svg).Length / 1KB, 2)
    $pngKb = [math]::Round((Get-Item $Png).Length / 1KB, 2)
    if ($svgKb -le $MaxKb -or $svgKb -le $pngKb) { return $Svg } else { return $Png }
  }
  if (Test-Path $Png) { return $Png }
  throw "No rendered image found (SVG/PNG)."
}

function Get-DataUri([string]$File) {
  if (-not (Test-Path $File)) { throw "Image not found: $File" }
  $ext = ([IO.Path]::GetExtension($File)).ToLower()
  switch ($ext) {
    ".svg" { $mime = "image/svg+xml" }
    ".png" { $mime = "image/png" }
    default { throw "Unsupported image extension: $ext" }
  }
  $b64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes($File))
  return "data:$mime;base64,$b64"
}

function Inline-ByFigureId([string]$HtmlPath, [string]$FigureId, [string]$ImagePath) {
  if (-not (Test-Path $HtmlPath)) { throw "HTML not found: $HtmlPath" }
  $dataUri = Get-DataUri -File $ImagePath
  $html = Get-Content $HtmlPath -Raw

  $fid = [regex]::Escape($FigureId)
  $figPat = "<figure[^>]*data-visual-id\s*=\s*""$fid""[^>]*>.*?</figure>"

  if (-not [regex]::IsMatch($html, $figPat, 'Singleline,IgnoreCase')) {
    throw "Figure data-visual-id=""$FigureId"" not found in $HtmlPath"
  }

  $newHtml = [regex]::Replace(
    $html, $figPat,
    {
      param($m)
      $block = $m.Value
      if ($block -notmatch "<img\b[^>]*\bsrc\s*=\s*""[^""]*""") {
        throw "No <img> inside figure '$FigureId'. The HTML authoring step must create it before inlining."
      }
      # Replace only the src attribute value; do not touch width/height here.
      return [regex]::Replace($block, "(<img\b[^>]*\bsrc\s*=\s*"")([^""]*)(""[^>]*>)", "`$1$dataUri`$3", 'IgnoreCase')
    },
    'Singleline,IgnoreCase'
  )

  Set-Content -Path $HtmlPath -NoNewline -Encoding UTF8 -Value $newHtml
}

# --- Robust property access helpers (strict-mode safe) ---
function Get-Prop($obj, [string]$name, $default = $null) {
  if ($null -eq $obj) { return $default }
  if ($obj -is [hashtable]) { return $(if ($obj.ContainsKey($name)) { $obj[$name] } else { $default }) }
  if ($obj.PSObject -and $obj.PSObject.Properties.Match($name).Count) { return $obj.$name }
  return $default
}

function Get-VisualFormat($v) {
  return (Get-Prop $v 'format' $null)
}

# ----------------- MAIN -----------------
$article = Get-ArticlePath $ArticleNumber
$slug    = SlugFromFilename $article
$assets  = Join-Path "assets" $slug
$diags   = Join-Path $assets "diagrams"
$imgs    = Join-Path $assets "images"
$manifestPath = Join-Path $assets "visuals.manifest.json"

if (-not (Test-Path $manifestPath)) {
  throw "Manifest not found: $manifestPath"
}

$manifest = (Get-Content $manifestPath -Raw | ConvertFrom-Json)
if (-not $manifest.visuals -or $manifest.visuals.Count -eq 0) {
  throw "Manifest has no visuals: $manifestPath"
}

$doRender = $true; $doInline = $true
if ($RenderOnly) { $doInline = $false }
if ($InlineOnly) { $doRender = $false }

foreach ($v in $manifest.visuals) {
  $id = [string](Get-Prop $v 'id' $null)
  if (-not $id) { Write-Warning "Skipping visual with missing 'id'"; continue }

  # Paths
  $mmdRel = [string](Get-Prop $v 'source' ("diagrams/$id.mmd"))
  $mmd = Join-Path $assets $mmdRel
  $svg = Join-Path $imgs   ($id + ".svg")
  $png = Join-Path $imgs   ($id + ".png")

  if ($doRender) {
    if (-not (Test-Path $diags)) { New-Item -ItemType Directory -Force -Path $diags | Out-Null }
    if (-not (Test-Path $imgs))  { New-Item -ItemType Directory -Force -Path $imgs  | Out-Null }
    Log "Rendering $id"
    Render-Mermaid -In $mmd -SvgOut $svg -AlsoPng
  }

  if ($doInline) {
    $fmt = Get-VisualFormat $v
    $chosenPath = if ($fmt -and ($fmt -eq 'png')) { $png } else { Choose-Image $svg $png $MaxSvgKB }
    Log "Inlining $id -> $([IO.Path]::GetFileName($chosenPath))"
    Inline-ByFigureId -HtmlPath $article -FigureId $id -ImagePath $chosenPath
  }
}

Log "DONE for article $ArticleNumber ($slug)"
