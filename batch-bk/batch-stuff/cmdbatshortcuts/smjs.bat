rem 2026-12-01-00-24-37-AM
rem updating to use source destination and file variables
rem so i can change them easily later if i want different settings
setlocal enabledelayedexpansion
rem @echo off
rem 2026-11-30-03-56-25-AM
rem scrap mechanic
rem just copy settings
rem from back up
rem over top of game files

rem cd C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay\
rem robocopy "C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay" "C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273" "keybinds.json"
rem robocopy "C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay" "C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273" "settings.json"

rem pause

rem !variable:search=replace!

rem sources
rem C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay
rem destination
rem C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273
rem files
rem keybinds.json
rem settings.json

rem note:
rem no trailing \ for paths for robocopy

rem custom-runs-fast-looks-okay
rem set sourcepath=C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay

rem custom-runs-fast-looks-okay-ssao-high
set sourcepath=C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay-ssao-high

echo !sourcepath!

cd !sourcepath!

set destpath=C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273
echo !destpath!

set zfilename=keybinds.json
echo !zfilename!

robocopy "!sourcepath!" "!destpath!" "!zfilename!"

set zfilename=settings.json
echo !zfilename!

robocopy "!sourcepath!" "!destpath!" "!zfilename!"

rem pause
