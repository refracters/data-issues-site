$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$outputDirectory = Join-Path (Split-Path $PSScriptRoot -Parent) 'assets\bugs'
New-Item -ItemType Directory -Force -Path $outputDirectory | Out-Null

$assets = @(
  @{ Name = 'progress-reconnect.png'; Title = 'Season 2 air dates'; Accent = '#6C5CE7'; Lines = @('Episode 4', 'Shown: 3 August', 'Expected: 10 August') },
  @{ Name = 'subtitle-overlap.png'; Title = 'Search results'; Accent = '#00B894'; Lines = @('Movie (2024)', 'Movie (2024)', 'Same title, two entries') },
  @{ Name = 'subtitle-overlap-large-text.png'; Title = 'Second entry'; Accent = '#FDCB6E'; Lines = @('No poster', 'No cast', 'Not on the source') },
  @{ Name = 'search-clear.png'; Title = 'Game stores'; Accent = '#6C5CE7'; Lines = @('Two stores listed', 'Steam is missing', 'Sold there since 2024') },
  @{ Name = 'poster-grid.png'; Title = 'TV show poster'; Accent = '#00B894'; Lines = @('Same name', 'Another show', 'Wrong poster') },
  @{ Name = 'watched-toggle.png'; Title = 'New movie'; Accent = '#6C5CE7'; Lines = @('Search result', 'Poster missing', 'Fixed: poster displayed') },
  @{ Name = 'import-progress.png'; Title = 'Season episodes'; Accent = '#00B894'; Lines = @('11 episodes aired', '1 episode listed', 'Fixed: 11 episodes') }
)

foreach ($asset in $assets) {
  $bitmap = [System.Drawing.Bitmap]::new(1280, 800)
  $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
  try {
    $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $graphics.Clear([System.Drawing.ColorTranslator]::FromHtml('#1E2225'))
    $accent = [System.Drawing.ColorTranslator]::FromHtml($asset.Accent)
    $cardBrush = [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#353B48'))
    $textBrush = [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#F4F4F6'))
    $mutedBrush = [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#B2BEC3'))
    $accentBrush = [System.Drawing.SolidBrush]::new($accent)
    $borderPen = [System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml('#444C56'), 3)
    $accentPen = [System.Drawing.Pen]::new($accent, 14)
    $titleFont = [System.Drawing.Font]::new('Segoe UI', 42, [System.Drawing.FontStyle]::Bold)
    $bodyFont = [System.Drawing.Font]::new('Segoe UI', 28, [System.Drawing.FontStyle]::Regular)
    $smallFont = [System.Drawing.Font]::new('Segoe UI', 20, [System.Drawing.FontStyle]::Regular)

    $graphics.FillRectangle($cardBrush, 100, 90, 1080, 620)
    $graphics.DrawRectangle($borderPen, 100, 90, 1080, 620)
    $graphics.DrawLine($accentPen, 100, 90, 100, 710)
    $graphics.FillEllipse($accentBrush, 155, 150, 54, 54)
    $graphics.DrawString($asset.Title, $titleFont, $textBrush, 245, 140)
    $y = 270
    foreach ($line in $asset.Lines) {
      $graphics.FillRectangle($mutedBrush, 165, $y + 12, 16, 16)
      $graphics.DrawString($line, $bodyFont, $textBrush, 215, $y)
      $y += 92
    }
    $graphics.FillRectangle($accentBrush, 165, 590, 320, 12)
    $graphics.FillRectangle($mutedBrush, 165, 620, 720, 8)
    $graphics.DrawString('Public fixture · no author data', $smallFont, $mutedBrush, 165, 655)

    $path = Join-Path $outputDirectory $asset.Name
    $bitmap.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
  }
  finally {
    foreach ($resource in @($graphics, $bitmap, $cardBrush, $textBrush, $mutedBrush, $accentBrush, $borderPen, $accentPen, $titleFont, $bodyFont, $smallFont)) {
      if ($null -ne $resource) { $resource.Dispose() }
    }
  }
}
