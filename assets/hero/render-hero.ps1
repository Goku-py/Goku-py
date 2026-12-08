<#
  render-hero.ps1 — deterministic renderer for the Goku-py profile hero plates.

  WHAT IT DRAWS
    A section through a core sample: a stack of horizontal strata, cut on the left
    at one plane, with two beds ending short in mid-air, one solid verdigris
    lamina, and a heavy measuring staff. No text, no glyphs, no images, no random
    values: every coordinate below is fixed, so re-running this script always
    produces identical bytes.

    Two plates are produced from the same geometry — light and dark differ only in
    ink values, so the theme swap in the README keeps position and shape.

  PALETTE (see docs/DESIGN.md §2; do not change without updating the doc)
    paper       light #F1ECE2   dark #171512
    ink         light #1B1917   dark #E9E2D4
    ink-muted   light #4C473F   dark #A8A196
    rule        light #C9C0AF   dark #38342C
    accent      light #3C6357   dark #8FB3A6   (verdigris)

  REQUIREMENTS
    Windows with PowerShell 7 and System.Drawing (Add-Type -AssemblyName
    System.Drawing). No other dependency, no network access.

  OUTPUT
    hero-light.png and hero-dark.png, 1600x520, next to this script.

  RUN
    pwsh -NoProfile -ExecutionPolicy Bypass -File assets\hero\render-hero.ps1
#>

Add-Type -AssemblyName System.Drawing

$Palette = @{
  light = @{ paper = '#F1ECE2'; ink = '#1B1917'; muted = '#4C473F'; rule = '#C9C0AF'; accent = '#3C6357' }
  dark  = @{ paper = '#171512'; ink = '#E9E2D4'; muted = '#A8A196'; rule = '#38342C'; accent = '#8FB3A6' }
}

# Stratigraphy. h = left-side thickness, ts/bs = slope of top/bottom edge,
# xl/xr = extent, gap/w = hatch spacing and stroke, kind = solid | hatch | open | accent.
# Each bed's top slope equals the previous bed's bottom slope, so the right-hand
# edges stay continuous while the beds wedge, swell and pinch out across the width.
$Plan = @(
  @{ kind = 'open';   h = 34; ts = 0;   bs = 8;   xl = 340; xr = 1600; gap = 0;   w = 0   }
  @{ kind = 'solid';  h = 56; ts = 8;   bs = -14; xl = 372; xr = 1600; gap = 0;   w = 0   }
  @{ kind = 'open';   h = 24; ts = -14; bs = 18;  xl = 316; xr = 1600; gap = 0;   w = 0   }
  @{ kind = 'hatch';  h = 70; ts = 18;  bs = -10; xl = 340; xr = 1310; gap = 5.0; w = 2.4 }
  @{ kind = 'accent'; h = 24; ts = -10; bs = 20;  xl = 300; xr = 1600; gap = 0;   w = 0   }
  @{ kind = 'open';   h = 42; ts = 20;  bs = -12; xl = 364; xr = 1600; gap = 0;   w = 0   }
  @{ kind = 'solid';  h = 50; ts = -12; bs = 14;  xl = 340; xr = 1450; gap = 0;   w = 0   }
  @{ kind = 'hatch';  h = 48; ts = 14;  bs = -8;  xl = 388; xr = 1600; gap = 8.0; w = 2.6 }
  @{ kind = 'open';   h = 38; ts = -8;  bs = 0;   xl = 340; xr = 1600; gap = 0;   w = 0   }
)

function New-HeroPlate {
  param([string]$Path, [hashtable]$Ink)

  $W = 1600; $H = 520
  $y0 = 44.0
  $edge = 2.5   # structural stroke; nothing thinner carries meaning at 343px wide

  $cPaper  = [System.Drawing.ColorTranslator]::FromHtml($Ink.paper)
  $cInk    = [System.Drawing.ColorTranslator]::FromHtml($Ink.ink)
  $cMuted  = [System.Drawing.ColorTranslator]::FromHtml($Ink.muted)
  $cAccent = [System.Drawing.ColorTranslator]::FromHtml($Ink.accent)

  $bmp = New-Object System.Drawing.Bitmap($W, $H, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $g.Clear($cPaper)

  $bInk = New-Object System.Drawing.SolidBrush($cInk)
  $bAcc = New-Object System.Drawing.SolidBrush($cAccent)

  $y = $y0
  foreach ($s in $Plan) {
    $topL = $y
    $botL = $y + $s.h
    $topR = $topL + $s.ts
    $botR = $botL + $s.bs
    $xl = [float]$s.xl
    $xr = [float]$s.xr

    switch ($s.kind) {
      'solid' {
        $g.FillPolygon($bInk, @(
          (New-Object System.Drawing.PointF($xl, [float]$topL)),
          (New-Object System.Drawing.PointF($xr, [float]$topR)),
          (New-Object System.Drawing.PointF($xr, [float]$botR)),
          (New-Object System.Drawing.PointF($xl, [float]$botL))))
      }
      'accent' {
        $g.FillPolygon($bAcc, @(
          (New-Object System.Drawing.PointF($xl, [float]$topL)),
          (New-Object System.Drawing.PointF($xr, [float]$topR)),
          (New-Object System.Drawing.PointF($xr, [float]$botR)),
          (New-Object System.Drawing.PointF($xl, [float]$botL))))
        $g.DrawLine((New-Object System.Drawing.Pen($cInk, 2.0)), $xl, [float]$topL, $xr, [float]$topR)
        $g.DrawLine((New-Object System.Drawing.Pen($cInk, 2.0)), $xl, [float]$botL, $xr, [float]$botR)
      }
      'hatch' {
        $n = [Math]::Max(1, [int][Math]::Round($s.h / $s.gap))
        $pen = New-Object System.Drawing.Pen($cInk, [float]$s.w)
        for ($j = 1; $j -lt $n; $j++) {
          $f = $j / $n
          $g.DrawLine($pen,
            $xl, [float]($topL + $f * ($botL - $topL)),
            $xr, [float]($topR + $f * ($botR - $topR)))
        }
        $pen.Dispose()
        $g.DrawLine((New-Object System.Drawing.Pen($cInk, $edge)),       $xl, [float]$topL, $xr, [float]$topR)
        $g.DrawLine((New-Object System.Drawing.Pen($cInk, ($edge - 0.7))), $xl, [float]$botL, $xr, [float]$botR)
      }
      default {
        # open channel: two heavy rules and nothing between them
        $g.DrawLine((New-Object System.Drawing.Pen($cInk, 3.0)),       $xl, [float]$topL, $xr, [float]$topR)
        $g.DrawLine((New-Object System.Drawing.Pen($cInk, ($edge - 0.5))), $xl, [float]$botL, $xr, [float]$botR)
      }
    }

    # left cut edge of this bed, and its end cap where it stops short
    $g.DrawLine((New-Object System.Drawing.Pen($cInk, $edge)), $xl, [float]$topL, $xl, [float]$botL)
    if ($xr -lt 1600) {
      $g.DrawLine((New-Object System.Drawing.Pen($cInk, 3.0)), $xr, [float]$topR, $xr, [float]$botR)
    }
    $y = $botL
  }

  # measuring staff, heavy enough to survive a 4.6x downscale
  $pM = New-Object System.Drawing.Pen($cMuted, 3.0)
  $g.DrawLine($pM, 272.0, ($y0 - 10.0), 272.0, ($y + 10.0))
  for ($i = 0; $i -le 4; $i++) {
    $ty = $y0 + ($i * 96.0)
    $g.DrawLine($pM, 246.0, [float]$ty, 272.0, [float]$ty)
  }
  $pM.Dispose()

  $bInk.Dispose(); $bAcc.Dispose()
  $g.Dispose()
  $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
New-HeroPlate -Path (Join-Path $here 'hero-light.png') -Ink $Palette.light
New-HeroPlate -Path (Join-Path $here 'hero-dark.png')  -Ink $Palette.dark

Get-ChildItem (Join-Path $here 'hero-*.png') | ForEach-Object {
  $b = [System.Drawing.Image]::FromFile($_.FullName)
  "{0}  {1}x{2}  {3:N0} bytes" -f $_.Name, $b.Width, $b.Height, $_.Length
  $b.Dispose()
}
