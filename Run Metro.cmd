@echo off
setlocal
title Metro Management System
pushd "%~dp0" || exit /b 1

if exist "runtime\bin\java.exe" goto portable
if not exist "mvnw.cmd" goto incomplete
if defined JAVA_HOME goto source
where java >nul 2>nul || goto nojava

:source
call mvnw.cmd javafx:run
set "status=%errorlevel%"
goto finished

:portable
if not exist "metro.jar" goto incomplete
if not exist "lib\*.jar" goto incomplete
if not exist "fx\*.jar" goto incomplete
"runtime\bin\java.exe" --module-path "fx" --add-modules javafx.controls --enable-native-access=javafx.graphics -cp "metro.jar;lib\*" metro.Main
set "status=%errorlevel%"
goto finished

:nojava
echo Java was not found. The source checkout needs JDK 25.
echo Use the Windows x64 portable download from the GitHub Releases page for a bundled runtime.
goto failed

:incomplete
echo Some project files are missing. Extract the entire ZIP before opening this launcher.
goto failed

:finished
if "%status%"=="0" (
    popd
    exit /b 0
)
echo Metro stopped with exit code %status%. The error is shown above.

:failed
if not defined status set "status=1"
pause
popd
exit /b %status%
