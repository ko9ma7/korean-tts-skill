$ErrorActionPreference = "Stop"
foreach ($d in ".claude\skills", ".agents\skills", ".gemini\config\skills") {
  $root = Join-Path $HOME $d
  New-Item -ItemType Directory -Force $root | Out-Null
  $target = Join-Path $root "korean-tts-script"
  if (Test-Path $target) { Remove-Item -Recurse -Force $target }
  Copy-Item -Recurse (Join-Path $PSScriptRoot "skills\korean-tts-script") $target
  Write-Host "OK: $target"
}
