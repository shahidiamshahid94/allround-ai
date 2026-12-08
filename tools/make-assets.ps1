# Generates the README banner and social preview for AllRound AI.
# Usage: powershell -ExecutionPolicy Bypass -File tools/make-assets.ps1

Add-Type -AssemblyName System.Drawing

$OutDir = Join-Path $PSScriptRoot "..\assets"
$OutDir = [IO.Path]::GetFullPath($OutDir)
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function New-RoundRect([float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = $r * 2
    $p.AddArc($x, $y, $d, $d, 180, 90)
    $p.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
    $p.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
    $p.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
    $p.CloseFigure()
    return $p
}

function New-Canvas([int]$w, [int]$h) {
    $bmp = New-Object System.Drawing.Bitmap $w, $h
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
    $rect = New-Object System.Drawing.Rectangle 0, 0, $w, $h
    $bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush -ArgumentList @(
        $rect,
        [System.Drawing.Color]::FromArgb(255, 8, 11, 22),
        [System.Drawing.Color]::FromArgb(255, 24, 28, 66),
        [single]35
    )
    $g.FillRectangle($bg, $rect)
    $bg.Dispose()

    $glow1 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(38, 34, 211, 238))
    $g.FillEllipse($glow1, $w * 0.58, -$h * 0.65, $w * 0.8, $w * 0.8)
    $glow1.Dispose()
    $glow2 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(34, 129, 140, 248))
    $g.FillEllipse($glow2, -$w * 0.35, $h * 0.45, $w * 0.75, $w * 0.75)
    $glow2.Dispose()
    return @{ Bitmap = $bmp; Graphics = $g }
}

function Add-Chip($g, [string]$text, [float]$x, [float]$y, [System.Drawing.Color]$color) {
    $font = New-Object System.Drawing.Font "Segoe UI Semibold", 19
    $size = $g.MeasureString($text, $font)
    $w = $size.Width + 44
    $h = $size.Height + 14
    $path = New-RoundRect $x $y $w $h ($h / 2)
    $fill = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, $color.R, $color.G, $color.B))
    $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(80, $color.R, $color.G, $color.B)), 1.5
    $g.FillPath($fill, $path)
    $g.DrawPath($pen, $path)
    $txt = New-Object System.Drawing.SolidBrush $color
    $g.DrawString($text, $font, $txt, $x + 22, $y + 7)
    $fill.Dispose(); $pen.Dispose(); $txt.Dispose(); $font.Dispose(); $path.Dispose()
    return $w
}

function Add-Bubble($g, [string]$text, [float]$x, [float]$y, [float]$w, [float]$h,
                    [System.Drawing.Color]$fillColor, [System.Drawing.Color]$borderColor,
                    [System.Drawing.Color]$textColor, [float]$fontSize) {
    $path = New-RoundRect $x $y $w $h 20
    $fill = New-Object System.Drawing.SolidBrush $fillColor
    $pen = New-Object System.Drawing.Pen $borderColor, 1.5
    $g.FillPath($fill, $path)
    $g.DrawPath($pen, $path)
    $font = New-Object System.Drawing.Font "Segoe UI Semibold", $fontSize
    $brush = New-Object System.Drawing.SolidBrush $textColor
    $size = $g.MeasureString($text, $font)
    $g.DrawString($text, $font, $brush, $x + 22, $y + ($h - $size.Height) / 2)
    $fill.Dispose(); $pen.Dispose(); $font.Dispose(); $brush.Dispose(); $path.Dispose()
}

function Add-TypingBubble($g, [float]$x, [float]$y, [float]$w, [float]$h,
                          [System.Drawing.Color]$fillColor, [System.Drawing.Color]$borderColor) {
    $path = New-RoundRect $x $y $w $h 20
    $fill = New-Object System.Drawing.SolidBrush $fillColor
    $pen = New-Object System.Drawing.Pen $borderColor, 1.5
    $g.FillPath($fill, $path)
    $g.DrawPath($pen, $path)
    $dot = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 100, 116, 139))
    $r = 5.0
    $gap = 16.0
    $startX = $x + ($w - ($r * 2 * 3 + $gap * 2)) / 2
    for ($i = 0; $i -lt 3; $i++) {
        $g.FillEllipse($dot, $startX + $i * ($r * 2 + $gap), $y + ($h / 2) - $r, $r * 2, $r * 2)
    }
    $dot.Dispose(); $fill.Dispose(); $pen.Dispose(); $path.Dispose()
}

function Add-Brand($g, [int]$w, [int]$h, [string]$text) {
    $font = New-Object System.Drawing.Font "Segoe UI Semibold", 17
    $brush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 148, 163, 184))
    $size = $g.MeasureString($text, $font)
    $g.DrawString($text, $font, $brush, ($w - $size.Width) / 2, $h - 52)
    $brush.Dispose(); $font.Dispose()
}

$panel = [System.Drawing.Color]::FromArgb(255, 18, 24, 41)
$line = [System.Drawing.Color]::FromArgb(255, 43, 54, 80)
$indigo = [System.Drawing.Color]::FromArgb(255, 79, 70, 229)
$indigoLine = [System.Drawing.Color]::FromArgb(150, 129, 140, 248)
$white = [System.Drawing.Color]::FromArgb(255, 248, 250, 252)
$soft = [System.Drawing.Color]::FromArgb(255, 226, 232, 240)

# ---------- social preview: 1280 x 640 ----------
$s = New-Canvas 1280 640
$g = $s.Graphics

$labelFont = New-Object System.Drawing.Font "Segoe UI Semibold", 15
$labelBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 34, 211, 238))
$g.DrawString("A L L - R O U N D   A I   C H A T", $labelFont, $labelBrush, 84, 92)
$labelFont.Dispose(); $labelBrush.Dispose()

$titleFont = New-Object System.Drawing.Font "Segoe UI", 82, ([System.Drawing.FontStyle]::Bold)
$titleBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 248, 250, 252))
$g.DrawString("AllRound", $titleFont, $titleBrush, 78, 132)
$g.DrawString("AI", $titleFont, $titleBrush, 78, 242)
$titleFont.Dispose(); $titleBrush.Dispose()

$subFont = New-Object System.Drawing.Font "Segoe UI", 25
$subBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 203, 213, 225))
$g.DrawString("Any language. Any question.", $subFont, $subBrush, 84, 362)
$subFont.Dispose(); $subBrush.Dispose()

$x = 84.0
foreach ($chip in @(
    @{ T = "Languages"; C = [System.Drawing.Color]::FromArgb(255, 34, 211, 238) },
    @{ T = "Tasks"; C = [System.Drawing.Color]::FromArgb(255, 129, 140, 248) },
    @{ T = "Free"; C = [System.Drawing.Color]::FromArgb(255, 251, 191, 36) }
)) {
    $x += (Add-Chip $g $chip.T $x 440 $chip.C) + 16
}

Add-Bubble $g "What can you do?" 790 176 410 66 $indigo $indigoLine $white 20
Add-Bubble $g "Explain, translate, write, code…" 700 262 500 78 $panel $line $soft 20
Add-TypingBubble $g 700 360 150 58 $panel $line

Add-Brand $g 1280 640 "github.com/shahidiamshahid94/allround-ai"
$s.Bitmap.Save((Join-Path $OutDir "social-preview.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $s.Bitmap.Dispose()

# ---------- README banner: 1600 x 420 ----------
$b = New-Canvas 1600 420
$g = $b.Graphics

$titleFont = New-Object System.Drawing.Font "Segoe UI", 70, ([System.Drawing.FontStyle]::Bold)
$titleBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 248, 250, 252))
$g.DrawString("AllRound AI", $titleFont, $titleBrush, 84, 92)
$titleFont.Dispose(); $titleBrush.Dispose()

$subFont = New-Object System.Drawing.Font "Segoe UI", 26
$subBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 203, 213, 225))
$g.DrawString("Any language. Any question.", $subFont, $subBrush, 88, 200)
$subFont.Dispose(); $subBrush.Dispose()

$x = 88.0
foreach ($chip in @(
    @{ T = "Languages"; C = [System.Drawing.Color]::FromArgb(255, 34, 211, 238) },
    @{ T = "Tasks"; C = [System.Drawing.Color]::FromArgb(255, 129, 140, 248) },
    @{ T = "Free"; C = [System.Drawing.Color]::FromArgb(255, 251, 191, 36) }
)) {
    $x += (Add-Chip $g $chip.T $x 272 $chip.C) + 16
}

Add-Bubble $g "What can you do?" 1130 96 370 60 $indigo $indigoLine $white 18
Add-Bubble $g "Explain, translate, write, code…" 1040 174 460 66 $panel $line $soft 18
Add-TypingBubble $g 1040 258 130 50 $panel $line

$b.Bitmap.Save((Join-Path $OutDir "banner.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $b.Bitmap.Dispose()

"Saved assets to $OutDir"
