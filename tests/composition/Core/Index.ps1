# Minimal caller contract used by the offline and hosted smoke tests.
param([string[]]$Name, [int]$ThrottleLimit, [string[]]$Params)
[pscustomobject]@{ Names = $Name; Workers = $ThrottleLimit; Options = $Params; Directory = (Get-Item .).Name }
