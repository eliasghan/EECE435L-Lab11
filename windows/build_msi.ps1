param(
    [string]$WixDir = "$env:WIX\bin"
)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

g++ -O2 -static -o helloworld.exe ..\src\helloworld.cpp

& "$WixDir\candle.exe" -nologo -arch x64 helloworld.wxs -out helloworld.wixobj
& "$WixDir\light.exe" -nologo helloworld.wixobj -out ..\helloworld_elias_ghanem.msi -sice:ICE91

Remove-Item helloworld.wixobj, ..\helloworld_elias_ghanem.wixpdb -ErrorAction SilentlyContinue
Get-Item ..\helloworld_elias_ghanem.msi
