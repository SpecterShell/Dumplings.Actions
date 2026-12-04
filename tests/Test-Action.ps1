#Requires -Version 7.4
$ErrorActionPreference = 'Stop'
$invoke = Join-Path $PSScriptRoot '../Run.ps1'
$fixture = Join-Path $PSScriptRoot 'composition'
$before = $PWD.Path
$preview = & $invoke -Directory $fixture
if ($preview.Workers -ne 2 -or $preview.Names -or ($preview.Options -join ' ') -cne '-EnableSubmit -Dry' -or $preview.Directory -cne 'composition') { throw 'Unexpected default invocation.' }
$literal = 'Example.$(throw "unexpected evaluation")'
$live = & $invoke -Directory $fixture -Tasks ("One`r`n" + $literal) -Mode update -ForceCheck $true -Throttle 3
if ($live.Names.Count -ne 2 -or $live.Names[1] -cne $literal -or $live.Workers -ne 3 -or ($live.Options -join ' ') -cne '-EnableWrite -EnableMessage -EnableSubmit -Force') { throw 'Unexpected update invocation.' }
try { & $invoke -Directory $PSScriptRoot; throw 'Missing entry point accepted.' } catch [System.Management.Automation.ItemNotFoundException] { }
if ($PWD.Path -cne $before) { throw 'Caller location changed.' }
