@echo off

set BASE_DIR=%cd%

echo Starting H2 Database...

java -cp "%BASE_DIR%\h2\h2.jar" org.h2.tools.Server -web -tcp

pause