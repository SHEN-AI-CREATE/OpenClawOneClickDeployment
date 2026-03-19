# OpenClaw 一键部署工具

一键安装包构建工具，自动安装 Node.js、Git、Python 并配置工作环境。

## 功能特性

- 静默安装 Node.js、Git、Python
- 自动配置环境变量 PATH
- 通过配置文件自定义 openclaw 安装命令
- 复制配置文件到用户目录
- 复制文件到 D盘根目录

## 目录结构

```
OpenClawOneClickDeployment\
├── installer\                # NSIS 安装脚本
├── resources\               # 资源文件（安装包、配置）
├── output\                  # 构建输出
├── build.bat               # 构建脚本
├── README.md               # 中文说明
├── README-en.md           # English docs
└── .gitignore             # Git 忽略规则
```

## 快速开始

### 准备工作

1. 下载安装包并放置到对应目录：
   - `resources\node\*.msi` - Node.js
   - `resources\git\*.exe` - Git
   - `resources\python\*.exe` - Python

2. （可选）自定义配置：
   - `resources\commands.txt` - openclaw 安装命令
   - `resources\config\` - 复制到用户目录的文件
   - `resources\drive_d\` - 复制到 D:\ 的文件

### 构建

1. 安装 NSIS：https://nsis.sourceforge.io/Download
2. 运行 `build.bat`
3. 安装包生成在 `output\OpenClaw-Setup.exe`

## 开源协议

MIT
