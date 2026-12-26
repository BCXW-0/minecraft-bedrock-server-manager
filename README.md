# Minecraft Bedrock Server Manager

用 Windows PowerShell 管理基岩版专用服务器。更新脚本将服务端、FRP 和依赖装在单独的运行目录。源码与世界存档分离，更新前可以预览将要复制的文件。

## 第一次使用

在同一父目录下创建相邻的两个目录。默认根据仓库目录末尾的 `-Dev` 推导运行目录，后者必须事先存在。建议先在全新的空目录试用。

```powershell
git clone https://github.com/BCXW-0/minecraft-bedrock-server-manager.git Minecraft-Starter-Dev
New-Item -ItemType Directory -Path Minecraft-Starter
Set-Location Minecraft-Starter-Dev
.\Admin.cmd -Action Validate
.\Admin.cmd -Action Sync -Mode Preview
.\Update.cmd -DryRun -Version 1.26.51.1
```

上面的版本号仅用于离线预览。预览不安装 Docker、不下载服务端，也不写入运行目录。正式运行前查看 [操作手册](MANUAL.md)，确认 Docker Desktop、Node.js、磁盘空间及现有存档备份情况。

- `.\Update.cmd` 会同步文件并安装依赖。若未发现 Docker，脚本会尝试通过 winget 安装并接受相应协议。想自行管理 Docker 时先自行安装，并使用 `-SkipDocker`。
- `.\Start.cmd` 启动 Docker 与服务端。`.\Admin.cmd -Action Status` 查看状态。
- 若已按 GitHub 默认目录名克隆，给 Admin 和 Update 明确传入 `-UserRoot`，启动时使用 `.\Start.cmd -UserRoot '运行目录的完整路径'`。不要将运行区和源码目录指向同一位置。

## 更新旧世界

先停服并另行备份世界目录与配置。新版本使用自己的目录，脚本不会自动迁移旧世界。第一次启动新版本前确认存档位置与配置，避免把空白新世界当成迁移结果。运行区的 `.staging` 和 `.minecraft-manager` 均应保留在本机。
