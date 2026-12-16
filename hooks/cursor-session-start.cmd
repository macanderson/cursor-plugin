@echo off
REM Windows entry point for the Oxagen setup check, for a Cursor that honours
REM commandWindows in hooks.json. Cursor runs on Windows, where a bash script
REM invoked directly fails or waits out the hook timeout every session, which
REM costs the person ten seconds and loses the hint. Pattern taken from
REM claude-code-plugin's hooks/run-hook.cmd.
REM
REM It runs cursor-session-start, the same entry point hooks.json's `command`
REM names, and NOT session-start. Pointing it at session-start shipped Windows
REM a different hook from Unix: no 0.x stale-rule note at all, which is this
REM plugin's one Cursor-only addition, while hooks.json presented the two as
REM one hook. It also passes no argument, because cursor-session-start names
REM its own harness.
REM
REM No bash is not an error: the plugin still works, only without the hint.
REM Every branch exits 0 for that reason, which also sidesteps `exit /b
REM %ERRORLEVEL%` inside a parenthesised block — cmd expands %VAR% when it
REM parses the whole block, before anything in it runs, so that form returned
REM the errorlevel from before the block rather than bash's.
REM
REM The no-bash branch says so on stderr rather than exiting silently. The
REM check is the only thing on Windows that tells a person their machine is
REM not enrolled or that 0.x rule files still steer the project, and it was
REM skipped with nothing to read: a Windows session without Git Bash lost both
REM notices and nothing said why. stderr, not stdout, because Cursor parses
REM this hook's stdout as JSON. A native cmd or PowerShell reimplementation of
REM the check is the other answer and is not this file's: it would be a second
REM copy of hooks/session-start, which comes from claude-code-plugin and is
REM kept byte-for-byte in step with it.

set "HOOK_DIR=%~dp0"

if exist "C:\Program Files\Git\bin\bash.exe" (
    "C:\Program Files\Git\bin\bash.exe" "%HOOK_DIR%cursor-session-start"
    exit /b 0
)
if exist "C:\Program Files (x86)\Git\bin\bash.exe" (
    "C:\Program Files (x86)\Git\bin\bash.exe" "%HOOK_DIR%cursor-session-start"
    exit /b 0
)
where bash >nul 2>nul
if %ERRORLEVEL% equ 0 (
    bash "%HOOK_DIR%cursor-session-start"
    exit /b 0
)
>&2 echo [oxagen] The Oxagen setup check needs bash and found none on PATH, so this session gets no enrollment hint and no notice about 0.x rule files left in the project. Install Git for Windows, which puts bash on PATH, or run /oxagen-doctor in the agent chat instead.
exit /b 0
