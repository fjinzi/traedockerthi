@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

echo Starting Spring Boot Backend...
echo Project Directory: %CD%

java -Dmaven.multiModuleProjectDirectory="%CD%" -cp ".mvn/wrapper/maven-wrapper.jar" org.apache.maven.wrapper.MavenWrapperMain spring-boot:run -DskipTests

pause
