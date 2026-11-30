param([switch]$SkipCV, [string]$CVRoot = 'D:/OneDrive/0_pers/1_docs/myself/1_cv/0_cv')
$ErrorActionPreference = 'Stop'
$projectRoot = $PSScriptRoot
$quartoCommand = Get-Command quarto -ErrorAction SilentlyContinue
$quartoExe = if ($quartoCommand) { $quartoCommand.Source } else { 'C:/Program Files/RStudio/resources/app/bin/quarto/bin/quarto.exe' }
if (-not (Test-Path -LiteralPath $quartoExe)) { throw 'Quarto não encontrado. Instale o Quarto ou adicione-o ao PATH.' }
if (-not $SkipCV) {
  foreach ($language in @('pt','en','fr')) {
    $cvName = "victor-alcantara-$language"
    $canonicalDirectory = Join-Path $CVRoot "cv-$language"
    $sourceDirectory = if (Test-Path -LiteralPath (Join-Path $canonicalDirectory "$cvName.qmd")) { $canonicalDirectory } else { Join-Path $projectRoot 'cv' }
    Push-Location $sourceDirectory
    try {
      & $quartoExe render "$cvName.qmd" --to pdf
      if ($LASTEXITCODE -ne 0) { throw "Erro ao renderizar o CV $language." }
    } finally { Pop-Location }
    $siteCV = Join-Path $projectRoot 'cv'
    if ([System.IO.Path]::GetFullPath($sourceDirectory) -ne [System.IO.Path]::GetFullPath($siteCV)) {
      foreach ($file in @("$cvName.qmd", "$cvName.pdf", 'cv-style.tex')) {
        Copy-Item -LiteralPath (Join-Path $sourceDirectory $file) -Destination (Join-Path $siteCV $file) -Force
      }
    }
  }
}
Push-Location $projectRoot
try {
  & $quartoExe render
  if ($LASTEXITCODE -ne 0) { throw 'Erro ao renderizar o site.' }
} finally { Pop-Location }
Write-Output "Site atualizado: $projectRoot/_site/index.html"
