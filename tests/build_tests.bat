@echo off
call "C:\Program Files (x86)\Embarcadero\Studio\37.0\bin\rsvars.bat"
msbuild templateprounittests.dproj /p:Config=Debug /p:Platform=Win64 /t:Build /v:minimal
if errorlevel 1 exit /b 1
echo.
echo === Running tests ===
cd bin
templateprounittests.exe
