# Undo everything done to the TV: re-enables every disabled package from debloat-applied.txt
# and puts the stock Google TV home (launcherx) back as Home. Run from the repo root:
#   work\restore-my-tv.ps1 -TvHost <tv ip>
# Needs USB debugging / Network debugging switched on again on the TV.
param([Parameter(Mandatory = $true)][string]$TvHost)
$repo = Split-Path -Parent $PSScriptRoot
& "$repo\tools\restore.ps1" -TvHost $TvHost "$PSScriptRoot\debloat-applied.txt" -Stock com.google.android.apps.tv.launcherx
