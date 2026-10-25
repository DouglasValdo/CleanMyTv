# Rebuild the launcher with the settings in launcher\app\src\main\res\values\config.xml and install it.
# Run from the repo root:  work\build-and-install-my-launcher.ps1 -TvHost <tv ip>
# Needs JDK 17+ and the Android SDK that this setup put in work\android-sdk.
param([Parameter(Mandatory = $true)][string]$TvHost)
$repo = Split-Path -Parent $PSScriptRoot
$env:JAVA_HOME = 'C:\Program Files\Eclipse Adoptium\jdk-21.0.12.101-hotspot'
$env:ANDROID_HOME = "$PSScriptRoot\android-sdk"
& "$repo\launcher\build-and-install.ps1" -TvHost $TvHost -HomeKeyService
