rem 2026-11-20-05-07-53-AM
rem computer load up celery man
rem start /max cmd /k "timeout /t 2 /nobreak & powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('stasis{ENTER}')" & timeout /t 2 /nobreak & start chrome "https://www.youtube.com/watch?v=maAFcEU6atk""
rem start /max cmd
rem timeout /t 2 /nobreak
rem this works to type using command prompt
rem powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('stasis{ENTER}')"
rem powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('stasis')"
timeout /t 2 /nobreak
powershell -Command "Start-Process cmd -WindowStyle Maximized -Verb RunAs"
timeout /t 2 /nobreak
powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('poot')"
timeout /t 2 /nobreak
powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('{ENTER}')"
timeout /t 2 /nobreak
powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('start chrome "https://www.youtube.com/watch?v=maAFcEU6atk" & exit')"
timeout /t 2 /nobreak
powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('{ENTER}')"
timeout /t 2 /nobreak
exit
rem start chrome "https://www.youtube.com/watch?v=maAFcEU6atk"
rem powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('%{TAB}')"
rem powershell -Command "Start-Process cmd -ArgumentList '/k your_command_here' -Verb RunAs"
rem powershell -Command "Start-Process cmd -ArgumentList '/k powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('%{TAB}')"' -Verb RunAs"

rem pause
