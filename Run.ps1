#Requires -Version 7.4
# SPDX-License-Identifier: MIT
<#
.SYNOPSIS
  Run Core in the current workflow's composition. Inputs are data, never script text.
.PARAMETER Directory
  Composition directory resolved from the caller's current PowerShell location.
.PARAMETER Tasks
  Optional newline-separated names. Empty uses Core's default task discovery.
.PARAMETER Mode
  Preview enables dry submission. Update enables state writes, messaging and manifest submission.
.PARAMETER ForceCheck
  Pass Core's Force preference.
.PARAMETER Throttle
  Number of concurrent workers.
#>
[CmdletBinding()]
param(
  [string]$Directory = '.',
  [AllowEmptyString()][string]$Tasks,
  [ValidateSet('preview', 'update')][string]$Mode = 'preview',
  [bool]$ForceCheck = $false,
  [ValidateRange(1, 65535)][int]$Throttle = 2
)

$ErrorActionPreference = 'Stop'
Push-Location -LiteralPath $Directory
try {
  $names = @($Tasks -split '\r?\n' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
  $options = @{ ThrottleLimit = $Throttle }
  if ($names.Count) { $options.Name = $names }
  $options.Params = @(
    if ($Mode -eq 'preview') { '-EnableSubmit', '-Dry' } else { '-EnableWrite', '-EnableMessage', '-EnableSubmit' }
    if ($ForceCheck) { '-Force' }
  )
  & (Get-Item -LiteralPath 'Core/Index.ps1').FullName @options
} finally {
  Pop-Location
}
