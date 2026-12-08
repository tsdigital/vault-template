@echo off
setlocal EnableExtensions
title Create your knowledge vault
set "TEMPLATE=tsdigital/vault-template"

echo ============================================================
echo   Create your knowledge vault
echo ============================================================
echo.
echo This makes your own private copy of the vault template on
echo GitHub and downloads it to a folder on this computer.
echo.

rem ---- Check the tools are installed ----
where git >nul 2>&1
if errorlevel 1 goto nogit
where gh >nul 2>&1
if errorlevel 1 goto nogh

rem ---- Make sure you're signed in to GitHub ----
gh auth status >nul 2>&1
if not errorlevel 1 goto signedin
echo You need to sign in to GitHub first. A browser window will open.
echo When asked, answer Yes to "Authenticate Git with your GitHub credentials".
echo.
gh auth login --hostname github.com --git-protocol https --web
gh auth status >nul 2>&1
if errorlevel 1 goto noauth
:signedin
set "GHUSER="
for /f "delims=" %%u in ('gh api user --jq .login') do set "GHUSER=%%u"
if not defined GHUSER goto noauth
echo Signed in to GitHub as %GHUSER%.
echo.

rem ---- Ask where to put the vault ----
:askpath
set "VAULTDIR="
set /p "VAULTDIR=Folder to keep your vault in [C:\Vaults]: "
if not defined VAULTDIR set "VAULTDIR=C:\Vaults"
set "VAULTDIR=%VAULTDIR:"=%"
if "%VAULTDIR:~-1%"=="\" set "VAULTDIR=%VAULTDIR:~0,-1%"

echo "%VAULTDIR%" | findstr /i "OneDrive Dropbox iCloud" >nul
if errorlevel 1 goto pathok
echo.
echo That folder is inside a cloud-sync service. Cloud sync and Git
echo fight over the same files, so please choose a different folder.
echo.
goto askpath
:pathok
if exist "%VAULTDIR%\" goto askname
mkdir "%VAULTDIR%"
if errorlevel 1 (
    echo Could not create that folder. Try another location.
    goto askpath
)

rem ---- Ask for the repo name ----
:askname
echo.
set "REPO="
set /p "REPO=Name for your new vault [my-vault]: "
if not defined REPO set "REPO=my-vault"
set "REPO=%REPO:"=%"
set "REPO=%REPO: =-%"

if exist "%VAULTDIR%\%REPO%\" (
    echo A folder called %REPO% already exists in %VAULTDIR%. Pick another name.
    goto askname
)
gh repo view "%GHUSER%/%REPO%" >nul 2>&1
if not errorlevel 1 (
    echo You already have a GitHub repo called %REPO%. Pick another name.
    goto askname
)

rem ---- Create and download ----
echo.
echo Creating github.com/%GHUSER%/%REPO% from the template...
pushd "%VAULTDIR%"
gh repo create "%REPO%" --template %TEMPLATE% --private --clone
if errorlevel 1 (
    popd
    goto createfail
)

rem GitHub can take a few seconds to copy the template; fetch again if needed
if not exist "%REPO%\00-Start Here.md" (
    echo Waiting for GitHub to finish copying the template...
    timeout /t 8 /nobreak >nul
    git -C "%REPO%" pull origin main
)
popd

if not exist "%VAULTDIR%\%REPO%\00-Start Here.md" goto emptyclone

echo.
echo ============================================================
echo   Done! Your vault is ready.
echo ============================================================
echo.
echo   On this computer:  %VAULTDIR%\%REPO%
echo   On GitHub:         https://github.com/%GHUSER%/%REPO%
echo.
echo Next: open Obsidian, choose "Open folder as vault", and pick
echo %VAULTDIR%\%REPO%. Then continue with Step 2 of the handout.
echo.
choice /c YN /m "Open the vault folder now"
if errorlevel 2 goto end
start "" explorer "%VAULTDIR%\%REPO%"
goto end

:nogit
echo Git isn't installed yet. Install it from https://git-scm.com/download/win
echo with the default options, then run this again.
goto end

:nogh
echo The GitHub CLI isn't installed yet. In Command Prompt run:
echo     winget install GitHub.cli
echo then close Command Prompt, open a new one, and run this again.
goto end

:noauth
echo Couldn't sign in to GitHub. Run "gh auth login" yourself, then run this again.
goto end

:createfail
echo.
echo GitHub couldn't create the vault. Check your internet connection and
echo that the template https://github.com/%TEMPLATE% opens in your browser,
echo then run this again.
goto end

:emptyclone
echo.
echo Your vault was created on GitHub but the download looks empty.
echo Wait a minute, then run:
echo     cd /d "%VAULTDIR%\%REPO%"
echo     git pull origin main
goto end

:end
echo.
pause
endlocal
