@echo off
REM OpenCode Skill Improver Installation Script for Windows
REM This script installs the skill-improver skill to your OpenCode installation

setlocal enabledelayedexpansion

echo OpenCode Skill Improver Installation
echo ==========================================

REM Check if OpenCode directory exists
if not exist "%USERPROFILE%\.config\opencode" (
    echo Error: OpenCode directory not found at %USERPROFILE%\.config\opencode
    echo Please make sure OpenCode is installed and configured.
    pause
    exit /b 1
)

REM Create skills directory if it doesn't exist
if not exist "%USERPROFILE%\.config\opencode\skills" (
    mkdir "%USERPROFILE%\.config\opencode\skills"
)

REM Backup existing skill if it exists
if exist "%USERPROFILE%\.config\opencode\skills\skill-improver" (
    echo Existing skill found. Creating backup...
    set backup_dir=%USERPROFILE%\.config\opencode\skills\backup_%date:~0,4%%date:~5,2%%date:~8,2%_%time:~0,2%%time:~3,2%%time:~6,2%
    mkdir "!backup_dir!"
    xcopy "%USERPROFILE%\.config\opencode\skills\skill-improver" "!backup_dir!\skill-improver\" /E /I /H
    echo Backup created at: !backup_dir!\skill-improver
)

REM Copy skill files
echo Installing skill-improver...
xcopy "%~dp0" "%USERPROFILE%\.config\opencode\skills\skill-improver\" /E /I /H

REM Verify installation
if exist "%USERPROFILE%\.config\opencode\skills\skill-improver\SKILL.md" (
    echo.
    echo ✓ Installation successful!
    echo.
    echo The skill has been installed to: %USERPROFILE%\.config\opencode\skills\skill-improver
    echo.
    echo To use the skill, start OpenCode and say:
    echo   'Improve my skills'
    echo   'Evaluate all skills'
    echo   'Fix skill issues'
    echo.
    echo For more information, see the README.md file.
) else (
    echo.
    echo ✗ Installation failed!
    echo Please check the permissions and try again.
    pause
    exit /b 1
)

echo.
echo Installation complete!
pause