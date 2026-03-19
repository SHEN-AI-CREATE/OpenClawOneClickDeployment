# OpenClaw One-Click Deployment

A one-click installer builder for OpenClaw automation tool. Automatically installs Node.js, Git, Python, and configures the working environment.

## Features

- Silent installation of Node.js, Git, Python
- Automatic PATH configuration
- Custom openclaw installation command via config file
- Copy user config files to home directory
- Copy files to D: drive root

## Directory Structure

```
OpenClawOneClickDeployment\
├── installer\                # NSIS installation scripts
├── resources\               # Resource files (installers, configs)
├── output\                  # Build output
├── build.bat               # Build script
├── README.md               # Chinese documentation
├── README-en.md            # English documentation
└── .gitignore             # Git ignore rules
```

## Quick Start

### Prerequisites

1. Download installers and place them:
   - `resources\node\*.msi` - Node.js
   - `resources\git\*.exe` - Git
   - `resources\python\*.exe` - Python

2. (Optional) Customize:
   - `resources\commands.txt` - openclaw install command
   - `resources\config\` - files to copy to user directory
   - `resources\drive_d\` - files to copy to D:\

### Build

1. Install NSIS: https://nsis.sourceforge.io/Download
2. Run `build.bat`
3. Installer will be generated at `output\OpenClaw-Setup.exe`

## License

MIT
