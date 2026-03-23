!include "MUI2.nsh"
!include "FileFunc.nsh"
!include "LogicLib.nsh"

Name "OpenClaw One-Click Installer"
OutFile "..\output\OpenClaw-Setup.exe"
InstallDir "$PROGRAMFILES64\OpenClaw"
RequestExecutionLevel admin

!define MUI_ICON "${NSISDIR}\Contrib\Graphics\Icons\modern-install.ico"
!define MUI_UNICON "${NSISDIR}\Contrib\Graphics\Icons\modern-uninstall.ico"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "English"

Var USER_DIR

Function ".onInit"
    ReadEnvStr $USER_DIR "USERPROFILE"
FunctionEnd

Section "main"
    SetOutPath "$INSTDIR"
    File /r "..\resources"
    File "install-openclaw.bat"

    DetailPrint "Installing Node.js..."
    ExecWait 'msiexec /i "$INSTDIR\resources\node\node-v24.13.1-x64.msi" /qn /norestart'
    DetailPrint "Node.js installed"

    DetailPrint "Installing Git..."
    ExecWait 'cmd /c "start /wait "" "$INSTDIR\resources\git\Git-2.53.0-64-bit.exe" /VERYSILENT /NORESTART"'
    DetailPrint "Git installed"

    DetailPrint "Installing Python..."
    ExecWait 'cmd /c "start /wait "" "$INSTDIR\resources\python\python-3.13.12-amd64.exe" /quiet InstallAllUsers=1 PrependPath=1 Include_test=0 SimpleInstall=1"'
    DetailPrint "Python installed"
    
    DetailPrint "Installing OpenClaw..."
    ExecWait '"$INSTDIR\install-openclaw.bat"'
    DetailPrint "OpenClaw installed"

    DetailPrint "Copying config files to user directory..."
    ExecWait 'cmd /c "xcopy /E /I /Y "$INSTDIR\resources\config\.openclaw" "$USER_DIR\.openclaw\""'
    DetailPrint "Config files copied"

    DetailPrint "Copying files to D: drive root..."
    ExecWait 'cmd /c "if exist "$INSTDIR\resources\drive_d" xcopy /E /I /Y "$INSTDIR\resources\drive_d" D:\"'
    DetailPrint "D: drive files copied"

    WriteUninstaller "$INSTDIR\uninstall.exe"
    CreateShortcut "$DESKTOP\OpenClaw.lnk" "$INSTDIR\uninstall.exe"
    DetailPrint "Installation complete!"
SectionEnd

Section "uninstall"
    Delete "$DESKTOP\OpenClaw.lnk"
    Delete "$INSTDIR\uninstall.exe"
    RMDir /r "$INSTDIR"
SectionEnd
