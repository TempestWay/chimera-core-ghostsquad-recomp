$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
$cmake="${env:ProgramFiles(x86)}/Microsoft Visual Studio/2022/BuildTools/Common7/IDE/CommonExtensions/Microsoft/CMake/CMake/bin/cmake.exe"
$xbe=$env:GSQ_XBE
if ((Get-FileHash $xbe).Hash -ne 'E2F1B3D43ECA6661880D81618519FF44F77A8CDAFFF825177041C8F0D699038E') {throw 'Unexpected XBE version'}
& $cmake -S . -B build/tools -G 'Visual Studio 17 2022' -A x64
if ($LASTEXITCODE) {throw 'CMake failed'}
& $cmake --build build/tools --config Release --parallel 4 --target gsqrecomp
if ($LASTEXITCODE) {throw 'Build failed'}
& ./build/tools/Release/gsqrecomp.exe $xbe generated --entries-file ../GhostSquad-source/games/ghostsquad/config/entries.txt --hooks-file ../GhostSquad-source/games/ghostsquad/config/hooks.txt
if ($LASTEXITCODE) {throw 'Recompiler failed'}
} finally {Pop-Location}
