@echo off
REM Windows entry point for the Oxagen setup check, for a Cursor that honours
REM commandWindows in hooks.json. Cursor runs on Windows, where a bash script
REM invoked directly fails or waits out the hook timeout every session, which
REM costs the person ten seconds and loses the hint. Pattern taken from
REM claude-code-plugin's hooks/run-hook.cmd.
REM
REM No bash is not an error: the plugin still works, only without the hint.

set "HOOK_DIR=%~dp0"

if exist "C:\Program Files\Git\bin\bash.exe" (
    "C:\Program Files\Git\bin\bash.exe" "%HOOK_DIR%session-start" cursor
    exit /b %ERRORLEVEL%
)
if exist "C:\Program Files (x86)\Git\bin\bash.exe" (
    "C:\Program Files (x86)\Git\bin\bash.exe" "%HOOK_DIR%session-start" cursor
    exit /b %ERRORLEVEL%
)
where bash >nul 2>nul
if %ERRORLEVEL% equ 0 (
    bash "%HOOK_DIR%session-start" cursor
    exit /b %ERRORLEVEL%
)
exit /b 0
