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
    File /r "..\resources\*.*"
    File "install-openclaw.bat"

    DetailPrint "Installing Node.js..."
    ExecWait 'msiexec /i "$INSTDIR\resources\node\*.msi" /quiet /norestart'
    DetailPrint "Node.js installed"

    DetailPrint "Installing Git..."
    ExecWait '"$INSTDIR\resources\git\*.exe" /VERYSILENT /NORESTART'
    DetailPrint "Git installed"

    DetailPrint "Installing Python..."
    ExecWait '"$INSTDIR\resources\python\*.exe" /quiet InstallAllUsers=1 PrependPath=1'
    DetailPrint "Python installed"

    DetailPrint "Installing OpenClaw (reading from commands.txt)..."
    ExecWait '"$INSTDIR\installer\install-openclaw.bat"'
    DetailPrint "OpenClaw installed"

    DetailPrint "Copying config files to user directory..."
    ExecWait 'cmd /c "xcopy /E /I /Y "$INSTDIR\resources\config" "$USER_DIR"'
    DetailPrint "Config files copied"

    DetailPrint "Copying files to D: drive root..."
    ExecWait 'cmd /c "xcopy /E /I /Y "$INSTDIR\resources\drive_d" D:\"'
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
