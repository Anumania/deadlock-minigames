#clean slate
rm "${Env:CSDK_PATH}\game\citadel_addons\deadlock-minigames" -Recurse -Force
rm "${Env:CSDK_PATH}\content\citadel_addons\deadlock-minigames" -Recurse -Force

cp ./src "${Env:CSDK_PATH}\content\citadel_addons\deadlock-minigames" -Recurse 


resourcecompiler -game "${Env:CSDK_PATH}\game\citadel" -i "${Env:CSDK_PATH}\content\citadel_addons\deadlock-minigames\panorama\*" -r 
Source2Viewer-CLI.exe -i "${Env:CSDK_PATH}\game\citadel_addons\deadlock-minigames" --vpk_create "out.vpk"

