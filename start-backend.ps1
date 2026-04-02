# 礼账管理系统 - 启动后端
# 确保已创建数据库: CREATE DATABASE democursor;
# 注意：需要安装 JDK（非 JRE），Maven 编译需要 javac

$env:JAVA_HOME = "C:\Program Files\Java\jre1.8.0_481"
$env:MAVEN_HOME = "C:\develop\apache-maven-3.9.9"

# 如报错 "No compiler... JRE rather than JDK"，请安装 JDK 8 并设置：
# $env:JAVA_HOME = "C:\Program Files\Java\jdk1.8.0_xxx"

Set-Location "$PSScriptRoot\backend"
& "$env:MAVEN_HOME\bin\mvn.cmd" spring-boot:run
