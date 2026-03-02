@echo off
set DIR=%~dp0
"%DIR%chrome-win64\chrome.exe" --start-maximized --disable-infobars "file:///%DIR%plan.html"