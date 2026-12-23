@echo on
rem 2026-12-21-01-00-23-AM
rem start 7days
rem this is the interior for the container bat

rem registry file directory
rem C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\fwbk

rem reg-fw-rules-2026-12-19-17-09-33-PM-7days-blocked-in-unblocked-out-only-7days.reg

rem cd C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\bat

rem call bk-7days-noexplorer.bat

cd C:\zonide\zip\CODE\vabbajacksandvich-code-non-repo-bk\junk\fwbk

start reg-fw-rules-2026-12-19-17-09-33-PM-7days-blocked-in-unblocked-out-only-7days.reg
timeout /t 4 /nobreak

powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('ENTER')"
timeout /t 2 /nobreak

powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('{ENTER}')"
timeout /t 2 /nobreak

powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('{ENTER}')"
timeout /t 2 /nobreak

rem pause

rem start 7 days to die
rem https://steamcommunity.com/app/251570/
start steam://rungameid/251570

exit
