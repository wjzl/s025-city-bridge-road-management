# 一键启动与环境配置

## 配置文件
- 路径 `config/environment.json`
- 字段：`JAVA_HOME`、`MAVEN_HOME`、`NODE_HOME`、`MYSQL.basedir/datadir/port`、`REDIS.exe/port`、`BACKEND.cwd/port`、`FRONTEND.cwd/port`

## 启动
- 运行 `scripts/start.ps1`
- 可选参数：`-SkipDB -SkipRedis -SkipBack -SkipFront`

## 停止
- 运行 `scripts/stop.ps1`

## 适配其他电脑
- 安装对应版本的 JDK、Maven、Node、MySQL、Redis
- 将实际安装路径与端口填入 `config/environment.json`
- 若数据库账号与密码不同，可直接在 `S025源码/back/src/main/resources/application.yml` 中修改或通过 IDE 运行参数覆盖

## 注意
- Windows PowerShell 执行策略需允许本地脚本：`Set-ExecutionPolicy RemoteSigned -Scope CurrentUser`
- 若端口占用，请调整配置文件中的端口并重启服务
