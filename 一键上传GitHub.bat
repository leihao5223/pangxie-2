@echo off
chcp 65001 >nul
cd /d "%~dp0"

set "GH=C:\Program Files\GitHub CLI\gh.exe"
if not exist "%GH%" (
  echo [错误] 未找到 GitHub CLI：%GH%
  echo 请用 winget install GitHub.cli 安装后重试。
  pause
  exit /b 1
)

echo.
echo ========== 第一步：登录 GitHub ==========
echo 如果弹出浏览器，请用你的 GitHub 账号登录，并点击「Authorize」授权。
echo.
"%GH%" auth status >nul 2>&1
if errorlevel 1 (
  "%GH%" auth login --web --hostname github.com --git-protocol https
)

echo.
echo ========== 第二步：创建仓库并推送 ==========
git remote remove origin 2>nul
"%GH%" repo create pangxie-2 --public --source=. --remote=origin --push --description "game-lobby"
if errorlevel 1 (
  echo.
  echo [提示] 自动创建失败（可能仓库已存在）。尝试直接推送…
  git remote remove origin 2>nul
  git remote add origin https://github.com/leihao5223/pangxie-2.git
  git push -u origin main
)

echo.
echo ========== 完成 ==========
echo 仓库地址（若不是你的账号请改成自己的用户名）：
echo https://github.com/leihao5223/pangxie-2
echo.
pause
