@echo off
REM Get current git commit hash
for /f "tokens=*" %%i in ('git rev-parse HEAD') do set version=%%i

echo Building version: %version%

REM Run docker build command
docker build -t %1 -t %1:%version% %DOCKER_EXTRA% .
