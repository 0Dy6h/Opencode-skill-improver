@echo off
REM OpenCode Skill Improver Validation Script for Windows
REM This script validates the skill structure and content

setlocal enabledelayedexpansion

echo OpenCode Skill Improver Validation
echo ==========================================

REM Check if SKILL.md exists
if not exist "SKILL.md" (
    echo Error: SKILL.md not found. Please run this script from the skill directory.
    pause
    exit /b 1
)

REM Validate SKILL.md structure
echo 1. Validating SKILL.md structure...

REM Check YAML frontmatter (basic check)
findstr /B /C:"---" SKILL.md >nul
if %errorlevel% equ 0 (
    echo   ✓ YAML frontmatter found
) else (
    echo   ✗ Missing YAML frontmatter
    pause
    exit /b 1
)

REM Check file structure
echo.
echo 2. Checking file structure...

REM Required directories
set required_dirs=examples references
for %%d in (%required_dirs%) do (
    if exist "%%d" (
        echo   ✓ %%d\ directory exists
    ) else (
        echo   ✗ %%d\ directory missing
        pause
        exit /b 1
    )
)

REM Required files
set required_files=README.md LICENSE CHANGELOG.md
for %%f in (%required_files%) do (
    if exist "%%f" (
        echo   ✓ %%f exists
    ) else (
        echo   ✗ %%f missing
        pause
        exit /b 1
    )
)

REM Check reference files
echo.
echo 3. Checking reference files...

set reference_files=references\error-handling.md references\improvement-patterns.md references\merge-strategies.md references\plan-format.md references\safety-guidelines.md references\scoring-rubric.md references\supported-updates.md
for %%f in (%reference_files%) do (
    if exist "%%f" (
        echo   ✓ %%f exists
    ) else (
        echo   ⚠ %%f missing (optional)
    )
)

REM Check example files
echo.
echo 4. Checking example files...

set example_files=examples\improvement-log-example.md examples\improvement-plan-example.md examples\update-report-example.md
for %%f in (%example_files%) do (
    if exist "%%f" (
        echo   ✓ %%f exists
    ) else (
        echo   ⚠ %%f missing (optional)
    )
)

REM Check scripts
echo.
echo 5. Checking scripts...

if exist "scripts" (
    echo   ✓ scripts\ directory exists
) else (
    echo   ⚠ scripts\ directory missing (optional)
)

REM Final summary
echo.
echo ==========================================
echo ✓ Validation completed successfully!
echo.
echo The skill structure is valid and ready for use.
echo.
echo To install the skill locally:
echo   install.bat
echo.
echo To test the skill:
echo   opencode run 'Improve my skills'
pause