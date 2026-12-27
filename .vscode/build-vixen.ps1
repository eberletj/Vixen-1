$ErrorActionPreference = 'Stop'

$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
if (-not (Test-Path -LiteralPath $vswhere)) {
	throw 'Install Visual Studio Build Tools with the MSBuild and C++ build components.'
}

$msbuild = & $vswhere -latest -products '*' -requires Microsoft.Component.MSBuild Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find 'MSBuild\Current\Bin\amd64\MSBuild.exe' |
	Select-Object -First 1
if (-not $msbuild) {
	throw 'No x64 MSBuild installation with the MSVC x64/x86 toolset was found.'
}

$solution = Join-Path $PSScriptRoot '..\Vixen.sln'
& $msbuild $solution -restore -m -nr:false -v:minimal -p:Configuration=Debug -p:Platform=x64 -p:PlatformTarget=x64
exit $LASTEXITCODE
