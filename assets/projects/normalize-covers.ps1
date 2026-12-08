<#
  normalize-covers.ps1 — export the profile project covers at 1120px wide or less.

  WHAT IT DOES
    For each source: crop (only where a rectangle is declared), scale down to at
    most 1120px wide, draw a 1px hairline on the image's own outer edge, save PNG.

  INPUTS (absolute paths to the originals; nothing is fetched)
    ai-code-mentor  D:\College\Me\Projects\Portfolio\public\images\projects\ai-code-mentor.png
    roasttube       D:\College\Me\Projects\yt_roast\docs\landing.png
    specwise        D:\College\Me\Projects\Portfolio\public\images\projects\specwise.png

  RULES
    - 1120px wide is the ceiling, because the README declares width="560" (2x).
    - Never upscale past the source's native pixels: target width is min(1120, crop width).
    - Never pad, never mat, never fill behind a screenshot, never distort. Height falls
      where the source's aspect puts it.
    - One 1px hairline on the outer edge, in the `rule` token that actually separates the
      image from both #ffffff and #0d1117. All three captures today are near-white pages
      or a near-black app, so all three take the light token #C9C0AF: it measures about
      1.8:1 against a white page, which is a visible keyline, and about 10.6:1 against
      #0d1117, which is what stops the dark capture dissolving into a dark profile. The
      dark token #38342C is kept below for a future capture whose interior is mid-tone;
      no current job uses it, because on a near-black app it is invisible in dark mode.
    - The right edge is cropped on roasttube and specwise to remove the captured page
      scrollbar: 15px on roasttube (track #FCFCFC, thumb #8B8B8B) and 12px on specwise
      (custom thin bar, thumb #D7D0BE). Both strips are empty page margin, so no
      interface is lost, and DESIGN.md §6 forbids browser chrome on covers.
    - PNG only. Each file must stay under 400 KB.

  MANUAL STEP
    The CropRect for ai-code-mentor is chosen by eye, not computed: the source splits
    its content into an editor at the top and two panels at the bottom, so a rectangle
    is the only honest way to select it. 0..850 keeps the header, the code, both panel
    titles and both placeholder lines; the last real ink in the source is at y=822, and
    the 172px of empty panel below it is dropped. The much larger empty band inside the
    editor cannot be removed without dropping either the code or the panels, which is
    why this cover is a compromise (see docs/DESIGN.md §9). Every other number is fixed.

  intentional: portable-ai has NO cover. Its only asset is a promotional 3D render
  with a terminal line and a glow baked in, which docs/DESIGN.md §7 prohibits. It is
  carried as a text-only entry until someone captures the real launcher.

  REQUIRES PowerShell 7 with System.Drawing on Windows.

  RUN
    pwsh -NoProfile -ExecutionPolicy Bypass -File assets\projects\normalize-covers.ps1
#>

Add-Type -AssemblyName System.Drawing

$MaxW  = 1120
$Rule  = @{ light = '#C9C0AF'; dark = '#38342C' }
$OutDir = 'D:\College\Me\Projects\Goku-py\assets\projects'

# x, y, w, h in source pixels. $null = whole image.
$Jobs = @(
  @{ src = 'D:\College\Me\Projects\Portfolio\public\images\projects\ai-code-mentor.png'
     out = 'ai-code-mentor.png'; rule = 'light'
     crop = @{ x = 0; y = 0; w = 1919; h = 850 } }
  @{ src = 'D:\College\Me\Projects\yt_roast\docs\landing.png'
     out = 'roasttube.png'; rule = 'light'
     crop = @{ x = 0; y = 0; w = 1265; h = 800 } }
  @{ src = 'D:\College\Me\Projects\Portfolio\public\images\projects\specwise.png'
     out = 'specwise.png'; rule = 'light'
     crop = @{ x = 0; y = 0; w = 1428; h = 1000 } }
)

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

foreach ($j in $Jobs) {
  if (-not (Test-Path $j.src)) { "MISSING  $($j.src)"; continue }

  $src = [System.Drawing.Image]::FromFile($j.src)
  if ($j.crop) {
    $rect = New-Object System.Drawing.Rectangle($j.crop.x, $j.crop.y, $j.crop.w, $j.crop.h)
  } else {
    $rect = New-Object System.Drawing.Rectangle(0, 0, $src.Width, $src.Height)
  }

  $outW = [Math]::Min($MaxW, $rect.Width)
  $outH = [int][Math]::Round($rect.Height * ($outW / $rect.Width))

  $bmp = New-Object System.Drawing.Bitmap($outW, $outH, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.PixelOffsetMode   = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
  $g.DrawImage($src, (New-Object System.Drawing.Rectangle(0, 0, $outW, $outH)), $rect, [System.Drawing.GraphicsUnit]::Pixel)
  $g.Dispose()
  $src.Dispose()

  # 1px hairline on the outer edge as exact integer fills, so it is one pixel and not antialiased
  $brush = New-Object System.Drawing.SolidBrush([System.Drawing.ColorTranslator]::FromHtml($Rule[$j.rule]))
  $g2 = [System.Drawing.Graphics]::FromImage($bmp)
  $g2.SmoothingMode  = [System.Drawing.Drawing2D.SmoothingMode]::None
  $g2.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::Half
  $g2.FillRectangle($brush, 0, 0, $outW, 1)
  $g2.FillRectangle($brush, 0, ($outH - 1), $outW, 1)
  $g2.FillRectangle($brush, 0, 0, 1, $outH)
  $g2.FillRectangle($brush, ($outW - 1), 0, 1, $outH)
  $brush.Dispose(); $g2.Dispose()

  $bmp.Save((Join-Path $OutDir $j.out), [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}

Get-ChildItem (Join-Path $OutDir '*.png') | ForEach-Object {
  $b = [System.Drawing.Image]::FromFile($_.FullName)
  "{0,-22} {1}x{2}  {3} bytes  {4}" -f $_.Name, $b.Width, $b.Height, $_.Length, $(if ($_.Length -lt 409600) { 'OK' } else { 'OVER 400KB' })
  $b.Dispose()
}
