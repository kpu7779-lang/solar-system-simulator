@echo off
chcp 65001 >nul
title 宇宙太阳系模拟器
cd /d "%~dp0"

echo.
echo  正在启动宇宙太阳系模拟器...
echo.

if not exist "%~dp0three.min.js" (
    echo  [警告] 缺少 three.min.js，正在尝试下载...
    curl -L "https://cdn.jsdelivr.net/npm/three@0.134.0/build/three.min.js" -o "%~dp0three.min.js"
    if not exist "%~dp0three.min.js" (
        echo  [错误] 下载失败，请检查网络后重试。
        pause
        exit /b 1
    )
)

if not exist "%~dp0sky_milkyway.jpg" (
    echo  [提示] 正在下载 ESO 360度银河全景图...
    curl -L "https://cdn.eso.org/images/publicationjpg/eso0932a.jpg" -o "%~dp0sky_milkyway.jpg"
)

if not exist "%~dp0sun_surface.jpg" (
    echo  [提示] 正在下载太阳表面高清纹理...
    curl -L "https://cdn.jsdelivr.net/gh/rajpatel5/Solar-System@master/8k_sun.jpg" -o "%~dp0sun_surface.jpg"
)

where python >nul 2>&1
if %errorlevel%==0 goto :server

where py >nul 2>&1
if %errorlevel%==0 goto :server_py

goto :direct

:server
echo  [方式] 本地服务器
echo  地址: http://localhost:8765
echo  关闭本窗口可停止服务器
echo.
start "" "http://localhost:8765/index.html"
python -m http.server 8765
goto :eof

:server_py
echo  [方式] 本地服务器
start "" "http://localhost:8765/index.html"
py -m http.server 8765
goto :eof

:direct
echo  [方式] 直接打开浏览器
start "" "%~dp0index.html"
timeout /t 2 >nul