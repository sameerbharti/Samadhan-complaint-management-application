@echo off
REM Deployment preparation batch file for Windows

echo Preparing application for deployment...

REM Clean up any existing build artifacts and node_modules
echo Cleaning existing node_modules and build directories...
if exist frontend\node_modules rmdir /s /q frontend\node_modules
if exist frontend\build rmdir /s /q frontend\build
if exist backend\node_modules rmdir /s /q backend\node_modules

REM Install only production dependencies for backend
echo Installing production dependencies for backend...
cd backend
npm ci --only=production
cd ..

REM Build the frontend for production (this creates optimized, minified assets)
echo Building frontend for production...
cd frontend
npm ci  REM Install all dependencies first to run build
npm run build
REM Now remove the heavy dev dependencies to reduce size for deployment
if exist node_modules rmdir /s /q node_modules
cd ..

echo Deployment preparation complete!
echo.
echo To deploy using Docker:
echo   1. docker-compose up --build
echo.
echo To deploy files manually:
echo   Backend: contents of ./backend (with node_modules)
echo   Frontend: contents of ./frontend/build (serve via web server)
pause