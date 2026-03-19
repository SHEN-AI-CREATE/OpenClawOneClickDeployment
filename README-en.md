# OpenClaw One-Click Installer

This project builds a one-click installer for OpenClaw automation tool, integrating Node.js, Git, Python and other dependencies with automatic environment configuration.

## Directory Structure

```
OpenClawOneClickDeployment\
├── nsis-3.11-setup.exe       # NSIS installer (in root directory)
│
├── installer\                # Installation scripts
│   ├── setup.nsi             # NSIS main installer script
│   └── install-openclaw.bat  # Dynamic command reader for openclaw installation
│
├── resources\                # Resource files (packaged during build)
│   ├── node\                 # Node.js installer (.msi)
│   ├── git\                  # Git installer (.exe)
│   ├── python\               # Python installer (.exe)
│   ├── config\               # User config files (copied to user directory)
│   ├── drive_d\              # D: drive files (copied to D:\)
│   └── commands.txt          # openclaw install command config
│
├── output\                   # Output directory
│   └── OpenClaw-Setup.exe    # Generated installer
│
└── build.bat                 # One-click build script
```

## Directory Description

### installer\
Installation scripts directory, containing NSIS scripts and helper batch files.

- **setup.nsi** - NSIS installer script, defines the installation flow
- **install-openclaw.bat** - Reads and executes openclaw install command from commands.txt

### resources\
Resource files directory. These files will be packaged into the installer during build.

| Subdirectory | Description | Installation Action |
|--------------|-------------|---------------------|
| `node\` | Node.js installer | Silent install |
| `git\` | Git installer | Silent install |
| `python\` | Python installer | Silent install, auto-configure PATH |
| `config\` | Config files | Copy to user directory `%USERPROFILE%` |
| `drive_d\` | D: drive files | Copy to D:\ root |
| `commands.txt` | Install commands | Read and execute openclaw install command |

### output\
Build output directory. The installer will be generated here.

### build.bat
One-click build script. Automatically checks if NSIS is installed; prompts if not.

---

## How to Use

### Preparation

1. **Download Installers**: Ensure the following installers are placed in corresponding directories:
   - `resources\node\*.msi` - Node.js installer
   - `resources\git\*.exe` - Git installer
   - `resources\python\*.exe` - Python installer

2. **Configure Files**: Modify as needed:
   - `resources\commands.txt` - openclaw install command (default: `npm i -g openclaw@2026.3.13`)
   - `resources\config\` - Config files to copy to user directory
   - `resources\drive_d\` - Files to copy to D: drive

### Build Installer

#### Method 1: Using Build Script (Recommended)

1. Run `nsis-3.11-setup.exe` to install NSIS
2. Double-click `build.bat`
3. Wait for build to complete. Installer will be generated at `output\OpenClaw-Setup.exe`

#### Method 2: Manual Build

1. Install NSIS (https://nsis.sourceforge.io/Download)
2. Go to `installer` directory
3. Run `makensis.exe setup.nsi`
4. Installer generated at `output\OpenClaw-Setup.exe`

### Using the Installer

1. Distribute `output\OpenClaw-Setup.exe` to users
2. User double-clicks to run, follows prompts to complete installation
3. Installation will automatically:
   - Silently install Node.js
   - Silently install Git
   - Silently install Python and configure PATH
   - Install openclaw CLI
   - Copy config files to user directory
   - Copy files to D:\ root

---

## Installation Flow

```
1. Copy resource files to installation directory
2. Silent install Node.js (msiexec /quiet)
3. Silent install Git (/VERYSILENT)
4. Silent install Python (/quiet InstallAllUsers=1 PrependPath=1)
5. Read commands.txt and execute openclaw install command
6. Copy resources\config\* to user directory
7. Copy resources\drive_d\* to D:\ root
8. Create uninstall shortcut
```

---

## Notes

1. **Admin Rights**: Installer requires administrator privileges
2. **Python Version**: Recommend Python 3.9+, installs with auto PATH configuration
3. **commands.txt**: Only supports single-line commands, no extra blank lines
4. **D: Drive**: If D: doesn't exist or no permission, installation will fail
5. **Install Path**: Default is `C:\Program Files\OpenClaw`

---

## FAQ

### Q: Build failed, what to do?
A: Check error messages, ensure all resource files are in place, NSIS is properly installed.

### Q: How to modify openclaw version?
A: Edit `resources\commands.txt`, change to desired version number.

### Q: Can I skip installing a component?
A: Yes, comment out corresponding installation steps in setup.nsi.

---

## Tech Stack

- **NSIS** - Nullsoft Scriptable Install System, for creating Windows installers
- **MSI/EXE Silent Install** - Silent install parameters for various software

---

## Changelog

- 2026-03-19 - Initial version
