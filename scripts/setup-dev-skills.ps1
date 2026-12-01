#Requires -Version 5.1
<#
.SYNOPSIS
  Install project AI skills from skills.packages.json into .agents/skills/ (gitignored).

.DESCRIPTION
  Portable bootstrap for a fresh machine/checkout. Does not commit skill copies.
  Safe to re-run; uses `npx skills add` per package.
#>
[CmdletBinding()]
param(
  [string]$RepoRoot = '',
  [switch]$SkipOptional,
  [switch]$ValidateOnly
)

$ErrorActionPreference = 'Stop'
if (-not $RepoRoot) {
  $scriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
  $RepoRoot = (Resolve-Path (Join-Path $scriptDir '..')).Path
}
$manifestPath = Join-Path $RepoRoot 'skills.packages.json'
if (-not (Test-Path $manifestPath)) {
  throw "Missing manifest: $manifestPath"
}

$manifest = Get-Content $manifestPath -Raw | ConvertFrom-Json
if (-not $manifest.packages -or @($manifest.packages).Count -lt 1) {
  throw 'skills.packages.json must list at least one package'
}
foreach ($pkg in @($manifest.packages)) {
  if (-not $pkg.source) { throw 'each package needs a source' }
}
if ($ValidateOnly) {
  Write-Host "OK $($manifest.packages.Count) packages in $manifestPath"
  return
}

function Assert-Command([string]$Name) {
  if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
    throw "Required command not found: $Name"
  }
}

Assert-Command npx

$agents = @($manifest.agents)
if (-not $agents -or $agents.Count -eq 0) { $agents = @('cursor') }
$agentArgs = @()
foreach ($a in $agents) { $agentArgs += @('-a', $a) }

Push-Location $RepoRoot
try {
  foreach ($pkg in $manifest.packages) {
    if ($pkg.optional -and $SkipOptional) {
      Write-Host "SKIP optional $($pkg.source)"
      continue
    }

    $cmd = @('skills', 'add', $pkg.source) + $agentArgs + @('-y')
    if ($pkg.fullDepth) { $cmd += '--full-depth' }
    if ($pkg.skills) {
      foreach ($s in @($pkg.skills)) { $cmd += @('--skill', $s) }
    } else {
      $cmd += @('--skill', '*')
    }

    Write-Host "INSTALL $($pkg.source)"
    & npx @cmd
    if ($LASTEXITCODE -ne 0) {
      if ($pkg.optional) {
        Write-Warning "Optional package failed ($($pkg.source)); continuing."
        continue
      }
      throw "npx skills add failed for $($pkg.source) (exit $LASTEXITCODE)"
    }
  }

  Write-Host ''
  Write-Host 'Skills install finished. Next:'
  foreach ($step in @($manifest.postInstall)) { Write-Host " - $step" }
  Write-Host 'Or ask your AI IDE: read docs/dev-environment.md and finish BMad setup.'
}
finally {
  Pop-Location
}
