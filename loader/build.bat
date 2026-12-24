@echo off
rem Builds hid.dll. Needs Visual Studio 2022 with the C++ tools.
for /f "usebackq delims=" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -property installationPath`) do set "VS=%%i"
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
cd /d "%~dp0"
cl /nologo /O2 /MT /W4 /WX /I. hid.c /LD /Fe:hid.dll || exit /b 1
cl /nologo /O2 /MT test.c /Fe:test.exe || exit /b 1
.\test.exe "%~dp0hid.dll"
