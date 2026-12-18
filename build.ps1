$ProjectName = "deadlock-minigames"
$CSDK_Version = 13
$CSDK_Path

# So it doesn't error if it doesn't exist yet
function RemoveIfExists {
    param ( [string]$Path )
    if (Test-Path -Path $Path) { Remove-Item $Path -Recurse -Force }
}

if (Test-Path Env:CSDK_PATH) {
    $CSDK_Path = Env:CSDK_PATH
} elseif (Test-Path "C:\Reduced_CSDK_${CSDK_Version}") { # Somewhat sane default path
    $CSDK_Path = "C:\Reduced_CSDK_${CSDK_Version}"
} else {
    Write-Error "Couldn't find CSDK, please define its location in the CSDK_PATH environment variable."
    exit 1
}

# Find csdkcfg.exe in CSDK path to make sure it's actually CSDK
# Search recursively in case it's a folder deeper
$MainExecutable = Get-ChildItem -Path $CSDK_Path -Filter "csdkcfg.exe" -File -Recurse -Depth 2 -ErrorAction SilentlyContinue | Select-Object -First 1
if ($MainExecutable) {
    $CSDK_Path = $MainExecutable.DirectoryName
} else {
    Write-Error "CSDK is installed but csdkcfg.exe couldn't be found."
    exit 1
}

if (-not (Get-Command "Source2Viewer-CLI" -ErrorAction SilentlyContinue)) {
    Write-Error "Source2Viewer-CLI is not on your PATH."
    exit 1
}

$GameDir = "${CSDK_Path}\game\citadel_addons\${ProjectName}"
$ContentDir = "${CSDK_Path}\content\citadel_addons\${ProjectName}"

# Clean slate
RemoveIfExists -Path $GameDir
RemoveIfExists -Path $ContentDir

Copy-Item ./src $ContentDir -Recurse 

# Replace with our transpiled scripts .ts -> .js (maybe there's a better way)
Remove-Item "${ContentDir}\panorama\scripts" -Recurse -Force
robocopy ".\build\panorama\scripts\" "${ContentDir}\panorama\scripts\" *.js /S /NJH /NDL /NJS /NP


& "${CSDK_Path}\game\bin\win64\resourcecompiler.exe" -game "${CSDK_Path}\game\citadel" -i "${ContentDir}\panorama\*" -r 
& Source2Viewer-CLI -i $GameDir --vpk_create "pak01_dir.vpk"

