@echo off

REM Get current directory
set BASE_DIR=%cd%

REM === AUTO-DETECT JDK ===
for /d %%i in ("%BASE_DIR%\jdk*") do (
    set JAVA_HOME=%%i
)

REM === AUTO-DETECT TOMCAT ===
for /d %%i in ("%BASE_DIR%\tomcat*") do (
    set CATALINA_HOME=%%i
)
for /d %%i in ("%BASE_DIR%\apache-tomcat*") do (
    set CATALINA_HOME=%%i
)

REM === SET PATH ===
set PATH=%JAVA_HOME%\bin;%PATH%

echo =========================
echo Using JAVA_HOME:
echo %JAVA_HOME%
java -version
echo =========================

echo Using TOMCAT:
echo %CATALINA_HOME%
echo =========================

REM === CHECK IF TOMCAT EXISTS ===
if exist "%CATALINA_HOME%\bin\startup.bat" (
    echo Starting Tomcat...
    cd "%CATALINA_HOME%\bin"
    startup.bat
) else (
    echo ERROR: Tomcat bin\startup.bat not found!
    echo Check folder structure.
)

echo =========================
echo Open in browser:
echo http://localhost:8080
echo =========================

pause