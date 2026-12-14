@echo off
setlocal
pushd "%~dp0" || exit /b 1
where dotnet >nul 2>&1 || goto sdk
dotnet --list-sdks | findstr /r "^[89]\. ^[1-9][0-9]\." >nul || goto sdk
dotnet build "RhinoAIStudioDock\RhinoAIStudioDock.csproj" -c Release -o "%CD%\out"
if errorlevel 1 goto fail
if not exist "out\MAIX.rhp" goto fail
echo Built "%CD%\out\MAIX.rhp"
start "" explorer.exe "%CD%\out"
popd
exit /b 0
:sdk
echo A .NET 8 SDK or later is required. Ask IT for the .NET 8 SDK.
:fail
echo Build did not complete. Review the messages above.
popd
pause
exit /b 1
