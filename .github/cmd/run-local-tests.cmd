@echo off
REM ============================================================================
REM NOTE: Keep the .cmd file extension (do not rename to .bat).
REM .cmd resets ERRORLEVEL cleanly on every command, which this script relies on
REM to detect syntax or test failures accurately.
REM ============================================================================

setlocal
cd /d "%~dp0..\.."

echo [1/2] Checking JavaScript syntax...
for %%F in (src\*.js src\auth\*.js options\options.js confirm\confirm.js popup\popup.js) do (
    node --check "%%F"
    if errorlevel 1 (
        echo.
        echo FAILED: Syntax error in %%F
        echo.
        pause
        exit /b 1
    )
)

echo [2/2] Running unit tests...
node --test
if errorlevel 1 (
    echo.
    echo FAILED: One or more unit tests failed.
    echo.
    pause
    exit /b 1
)

echo.
echo PASSED: All syntax checks and unit tests passed!
echo.
pause
exit /b 0
