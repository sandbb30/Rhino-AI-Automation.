@echo off
setlocal
cd /d "%~dp0"
where dotnet >nul 2>&1 || (echo This build requires the .NET 8 SDK. & pause & exit /b 1)
dotnet build "RhinoAIStudioDock\RhinoAIStudioDock.csproj" -c Release -o "out"
if errorlevel 1 (echo Build failed. & pause & exit /b 1)
if not exist "out\MAIX.rhp" (echo MAIX.rhp missing. & pause & exit /b 1)
echo Built "%CD%\out\MAIX.rhp"
explorer.exe /select,"%CD%\out\MAIX.rhp"
