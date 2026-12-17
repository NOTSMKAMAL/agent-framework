<#
.SYNOPSIS
  Windows wrapper for install.sh. Runs the same installer through Git Bash, so Windows, macOS and
  Linux behave identically.
.EXAMPLE
  .\install\install.ps1 C:\Users\smkam\Projects\FRIDGY-APP --packs expo-firebase,github-mcp,promptfoo
  .\install\install.ps1 C:\Users\smkam\Projects\FRIDGY-APP --update
#>
$ErrorActionPreference = "Stop"
$candidates = @(
  "$env:ProgramFiles\Git\bin\bash.exe",
  "${env:ProgramFiles(x86)}\Git\bin\bash.exe",
  "$env:LocalAppData\Programs\Git\bin\bash.exe"
)
$bash = $candidates | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1
if (-not $bash) {
  Write-Host "Git Bash not found. Install Git for Windows (https://git-scm.com), or run install/install.sh from WSL." -ForegroundColor Yellow
  exit 1
}
function ConvertTo-BashPath([string]$p) {
  if ($p -match '^[A-Za-z]:\\') { return "/" + $p.Substring(0,1).ToLower() + ($p.Substring(2) -replace '\\','/') }
  return $p
}
$script = ConvertTo-BashPath (Join-Path $PSScriptRoot "install.sh")
$argsOut = @()
foreach ($a in $args) { $argsOut += (ConvertTo-BashPath $a) }
& $bash $script @argsOut
exit $LASTEXITCODE
