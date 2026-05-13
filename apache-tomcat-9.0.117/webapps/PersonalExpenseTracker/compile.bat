@echo off
setlocal EnableDelayedExpansion

if "%CATALINA_HOME%"=="" (
  echo [ERROR] CATALINA_HOME is not set.
  echo Example: set "CATALINA_HOME=C:\Program Files\Apache Software Foundation\Tomcat 8.0"
  exit /b 1
)

set "APP_DIR=%~dp0"
set "SRC_DIR=%APP_DIR%src"
set "WEB_INF_DIR=%APP_DIR%WEB-INF"
set "CLASSES_DIR=%WEB_INF_DIR%\classes"
set "TOMCAT_LIB=%CATALINA_HOME%\lib"

if not exist "%SRC_DIR%" (
  echo [ERROR] Source directory not found: %SRC_DIR%
  exit /b 1
)

if not exist "%TOMCAT_LIB%\servlet-api.jar" (
  echo [ERROR] servlet-api.jar not found under "%TOMCAT_LIB%".
  echo Check CATALINA_HOME value.
  exit /b 1
)

if not exist "%WEB_INF_DIR%\lib" (
  mkdir "%WEB_INF_DIR%\lib"
)

rem Always clean and recreate WEB-INF/classes
if exist "%CLASSES_DIR%" (
  echo [INFO] Deleting old WEB-INF\classes folder...
  rmdir /s /q "%CLASSES_DIR%"
  if exist "%CLASSES_DIR%" (
    echo [WARN] Could not clean WEB-INF\classes - locked or permission issue. Continuing...
  )
)
if not exist "%CLASSES_DIR%" mkdir "%CLASSES_DIR%"

set "CP=%TOMCAT_LIB%\*;%WEB_INF_DIR%\lib\*"

set "TMP_SOURCES=%TEMP%\pet_sources_%RANDOM%.txt"
dir /s /b "%SRC_DIR%\*.java" > "%TMP_SOURCES%"

if %ERRORLEVEL% neq 0 (
  echo [ERROR] Could not list Java source files.
  del "%TMP_SOURCES%" 2>nul
  exit /b 1
)

rem Use javac without --release for compatibility with older JDKs
javac -encoding UTF-8 -cp "%CP%" -d "%CLASSES_DIR%" @"%TMP_SOURCES%"
set "JAVAC_EXIT=!ERRORLEVEL!"

del "%TMP_SOURCES%" 2>nul

if not "%JAVAC_EXIT%"=="0" (
  echo [ERROR] Compilation failed.
  exit /b %JAVAC_EXIT%
)

echo [OK] Compilation complete.
echo Classes output: %CLASSES_DIR%
echo.
echo Deploy this folder under Tomcat webapps:
echo   %APP_DIR%

endlocal
exit /b 0
