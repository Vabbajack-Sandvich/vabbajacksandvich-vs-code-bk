@echo off
rem 2026-11-30-03-33-18-AM
rem start scrap mechanic
rem this is the bat
rem that is ran in the admin window

cd c:\
cls
call cbool.bat
timeout /t 3 /nobreak

rem copy the settings file
rem before or after starting?
rem after probably?
rem steam or scrap mechanic seem
rem to keep overwriting the file
rem from somewhere, some.... how....
rem depite the game steam sync being off
rem theres some
rem thing
rem some... thiiiing...
rem .......
rem on the wing....

rem doing before and after

cd C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay\

rem robocopy "C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay" "C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273" "keybinds.json"

rem robocopy "C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay" "C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273" "settings.json"

rem copy batch
call smjs.bat

timeout /t 2 /nobreak

rem scrap mechanic
rem steam page url
rem https://steamcommunity.com/app/387990/
rem steam id
rem 387990

start steam://rungameid/387990

rem timeout /t 14 /nobreak

rem scrap mechanic directory
rem C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273

rem non repo scrap mechanic settings folder path
rem C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay
rem files
rem keybinds.json
rem settings.json

rem cd C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay\

rem doing it after might cause issues
rem going to put the copy part in its own batch file
rem that way i can just copy the settings
rem with the run window

rem robocopy "C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay" "C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273" "keybinds.json"

rem robocopy "C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\gaming-stuff\scrapmechanic\smbatbk\just-settings-bk\custom-runs-fast-looks-okay" "C:\Users\zonid\AppData\Roaming\Axolot Games\Scrap Mechanic\User\User_76561198017392273" "settings.json"

rem replacing these with calling
rem copy batch
rem call smjs.bat

rem pause

exit
