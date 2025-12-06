# 项目运行环境说明文档

## 1. 环境要求

### 1.1 基础环境

* **操作系统**: Windows 10/11

* **Java版本**: JDK 17 (推荐使用Oracle JDK或OpenJDK)

* **Maven版本**: 3.9.11

* **Node.js版本**: 22.x

* **npm版本**: 11.x

* **数据库**: MySQL 8.4.7

* **缓存**: Redis (最新稳定版)

### 1.2 端口配置

* **后端服务端口**: 8081

* **前端开发服务器端口**: 8080 (代理配置)

## 2. 环境安装与配置

### 2.1 Java环境配置

```powershell
# 检查Java版本
java -version
javac -version

# 设置JAVA_HOME环境变量
[Environment]::SetEnvironmentVariable("JAVA_HOME", "C:\Program Files\Java\jdk-17", "Machine")
[Environment]::SetEnvironmentVariable("PATH", $env:PATH + ";%JAVA_HOME%\bin", "Machine")
```

### 2.2 Maven环境配置

```powershell
# 检查Maven版本
mvn -version

# 设置MAVEN_HOME环境变量
[Environment]::SetEnvironmentVariable("MAVEN_HOME", "C:\apache-maven-3.9.11", "Machine")
[Environment]::SetEnvironmentVariable("PATH", $env:PATH + ";%MAVEN_HOME%\bin", "Machine")
```

### 2.3 Node.js环境配置

```powershell
# 检查Node.js和npm版本
node -version
npm -version
```

### 2.4 MySQL配置

```powershell
# 登录MySQL
mysql -u root -p

# 创建数据库
create database s025;
use s025;

# 导入SQL文件
source d:/Projects/TreaProj/20251205_ql/s025.sql
```

### 2.5 Redis配置

* 下载并安装Redis for Windows

* 启动Redis服务

```powershell
redis-server.exe redis.windows.conf
```

## 3. 项目配置

### 3.1 数据库配置

编辑 `application.yml` 文件：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/s025?useSSL=false&serverTimezone=UTC&characterEncoding=utf8
    username: root
    password: your_password
    driver-class-name: com.mysql.cj.jdbc.Driver
  
  redis:
    host: localhost
    port: 6379
    password: 
    timeout: 6000ms
    database: 0
```

### 3.2 前端代理配置

在前端项目的 `vite.config.js` 或 `vue.config.js` 中配置代理：

```javascript
server: {
  proxy: {
    '/api': {
      target: 'http://localhost:8081',
      changeOrigin: true,
      rewrite: (path) => path.replace(/^\/api/, '')
    }
  }
}
```

## 4. 项目启动步骤

### 4.1 后端启动

```powershell
# 进入后端项目目录
cd d:\Projects\TreaProj\20251205_ql\backend

# 清理并编译项目
mvn clean install

# 启动后端服务
mvn spring-boot:run
```

### 4.2 前端启动

```powershell
# 进入前端项目目录
cd d:\Projects\TreaProj\20251205_ql\frontend

# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

## 5. 验证步骤

### 5.1 服务验证

1. **后端服务验证**: 访问 `http://localhost:8081/actuator/health`
2. **前端服务验证**: 访问 `http://localhost:8080`
3. **数据库连接验证**: 检查控制台日志中的数据库连接状态
4. **Redis连接验证**: 使用Redis客户端连接测试

### 5.2 功能验证

1. 检查用户登录功能
2. 验证数据查询功能
3. 测试缓存功能
4. 验证前后端接口调用

## 6. 常见问题解决

### 6.1 端口冲突

```powershell
# 查看端口占用
netstat -ano | findstr :8080
netstat -ano | findstr :8081

# 终止占用进程
taskkill /PID 进程号 /F
```

### 6.2 编码问题

确保所有配置文件使用UTF-8编码，在PowerShell中设置：

```powershell
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
```

## 7. 参考文档

* [Spring Boot + Vue项目部署教程](https://blog.csdn.net/qq_41464123/article/details/133543291)

* [Windows环境Java开发配置](https://docs.oracle.com/en/java/javase/17/)

* [Maven官方文档](https://maven.apache.org/guides/)

* [Node.js官方文档](https://nodejs.org/en/docs/)

## 8. 技术支持

如遇到环境问题，请检查：

1. 所有环境变量是否正确配置
2. 端口是否被占用
3. 数据库连接信息是否正确
4. 依赖包是否完整安装
5. 日志

