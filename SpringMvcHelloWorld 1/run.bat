@echo off
REM ============================================================
REM run.bat - Build, Deploy, and Start Tomcat for Spring MVC app
REM ============================================================
REM Usage:
REM   run.bat              Build + Start Tomcat
REM   run.bat stop         Stop Tomcat
REM   run.bat restart      Rebuild + Restart Tomcat
REM ============================================================

set "PROJECT_DIR=%~dp0"
set "TOMCAT_DIR=C:\Users\Arika\Downloads\apache-tomcat-10.1.52\apache-tomcat-10.1.52"
set "CATALINA_HOME=%TOMCAT_DIR%"
set "WAR_NAME=SpringMvcHelloWorld"

REM Check JAVA_HOME
if "%JAVA_HOME%"=="" (
    echo WARNING: JAVA_HOME is not set. Attempting to detect...
    for /f "tokens=*" %%i in ('where java 2^>nul') do (
        for %%j in ("%%~dpi..") do set "JAVA_HOME=%%~fj"
    )
    if "%JAVA_HOME%"=="" (
        echo ERROR: Could not detect JAVA_HOME. Please set it manually.
        exit /b 1
    )
    echo Detected JAVA_HOME: %JAVA_HOME%
)

REM Handle 'stop' command
if "%1"=="stop" (
    if exist "%TOMCAT_DIR%\bin\catalina.bat" (
        echo Stopping Tomcat...
        call "%TOMCAT_DIR%\bin\catalina.bat" stop
        timeout /t 3 /nobreak >nul
    )
    echo Tomcat stopped.
    exit /b 0
)

REM Handle 'restart' command
if "%1"=="restart" (
    if exist "%TOMCAT_DIR%\bin\catalina.bat" (
        echo Stopping Tomcat...
        call "%TOMCAT_DIR%\bin\catalina.bat" stop
        timeout /t 3 /nobreak >nul
    )
)

REM =========================================
REM  Step 1: Check Java
REM =========================================
echo =========================================
echo  Step 1: Checking Java installation
echo =========================================
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java is not installed or not in PATH.
    echo Please install Java 17+ and add it to your PATH.
    echo Download from: https://adoptium.net/
    exit /b 1
)
echo Java found.

REM =========================================
REM  Step 2: Check Maven
REM =========================================
echo.
echo =========================================
echo  Step 2: Checking Maven installation
echo =========================================
mvn -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Maven is not installed or not in PATH.
    echo Please install Maven and add it to your PATH.
    echo Download from: https://maven.apache.org/download.cgi
    exit /b 1
)
echo Maven found.

REM =========================================
REM  Step 3: Build the project
REM =========================================
echo.
echo =========================================
echo  Step 3: Building the project with Maven
echo =========================================
cd /d "%PROJECT_DIR%"
call mvn clean package -q
if errorlevel 1 (
    echo BUILD FAILED. Fix the errors and try again.
    exit /b 1
)
echo Build successful: "target\%WAR_NAME%.war"

REM =========================================
REM  Step 4: Verify Tomcat installation
REM =========================================
echo.
echo =========================================
echo  Step 4: Checking Tomcat installation
echo =========================================
if not exist "%TOMCAT_DIR%\bin\catalina.bat" (
    echo ERROR: Tomcat not found at "%TOMCAT_DIR%"
    echo Please update TOMCAT_DIR in this script to your Tomcat installation path.
    exit /b 1
)
echo Tomcat found at: "%TOMCAT_DIR%"

REM =========================================
REM  Step 5: Stop any running Tomcat
REM =========================================
call "%TOMCAT_DIR%\bin\catalina.bat" stop >nul 2>&1
timeout /t 2 /nobreak >nul

REM =========================================
REM  Step 6: Deploy the WAR file
REM =========================================
echo.
echo =========================================
echo  Step 5: Deploying WAR to Tomcat
echo =========================================
if exist "%TOMCAT_DIR%\webapps\%WAR_NAME%" rmdir /s /q "%TOMCAT_DIR%\webapps\%WAR_NAME%"
if exist "%TOMCAT_DIR%\webapps\%WAR_NAME%.war" del /f "%TOMCAT_DIR%\webapps\%WAR_NAME%.war"
copy /y "%PROJECT_DIR%target\%WAR_NAME%.war" "%TOMCAT_DIR%\webapps\" >nul 2>&1
if errorlevel 1 (
    echo ERROR: Failed to copy WAR file to Tomcat webapps.
    echo This is likely a permissions issue. Try one of these:
    echo   1. Right-click Command Prompt -^> "Run as administrator" -^> then run .\run.bat
    echo   2. Or copy the WAR manually:
    echo      copy "%PROJECT_DIR%target\%WAR_NAME%.war" "%TOMCAT_DIR%\webapps\"
    exit /b 1
)
echo Deployed %WAR_NAME%.war to Tomcat webapps

REM =========================================
REM  Step 7: Start Tomcat
REM =========================================
echo.
echo =========================================
echo  Step 6: Starting Tomcat
echo =========================================
call "%TOMCAT_DIR%\bin\catalina.bat" start
if errorlevel 1 (
    echo ERROR: Failed to start Tomcat. Check the logs at:
    echo   "%TOMCAT_DIR%\logs\catalina.out"
    exit /b 1
)

echo.
echo =========================================
echo  Tomcat is starting...
echo  Wait a few seconds, then open:
echo.
echo  App URL: http://localhost:8080/%WAR_NAME%/hello
echo  Try:     http://localhost:8080/%WAR_NAME%/hello?name=Abiral
echo.
echo  Stop:    .\run.bat stop
echo =========================================
echo.

REM Wait and try to open the browser automatically
timeout /t 5 /nobreak >nul
start "" "http://localhost:8080/%WAR_NAME%/hello"
