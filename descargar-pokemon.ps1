$ErrorActionPreference = "Stop"
$dest = Join-Path $PSScriptRoot "assets/pokemon"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
foreach ($id in @(25,700,196,143,94,448)) {
  $url = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png"
  Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile (Join-Path $dest "$id.png")
  Write-Host "PNG $id descargado"
}
