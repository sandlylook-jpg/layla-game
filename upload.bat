@echo off
chcp 65001 > nul
cls

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║           🚀 LAYLA 游戏 GitHub Pages 上传工具              ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM 获取用户信息
set /p GITHUB_USER=请输入你的 GitHub 用户名: 
set /p GITHUB_EMAIL=请输入你的邮箱地址: 

echo.
echo ⏳ 正在初始化 Git 仓库...
git init
git config user.name "%GITHUB_USER%"
git config user.email "%GITHUB_EMAIL%"

echo.
echo ⏳ 正在添加所有文件...
git add .

echo.
echo ⏳ 正在创建首次提交...
git commit -m "Initial commit: LAYLA game website with multilingual support"

echo.
echo ⏳ 正在连接到 GitHub 仓库...
git remote add origin https://github.com/%GITHUB_USER%/layla-game.git
git branch -M main

echo.
echo ⏳ 正在推送到 GitHub...
git push -u origin main

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                    ✅ 上传完成！                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo 📝 后续步骤：
echo   1. 访问: https://github.com/%GITHUB_USER%/layla-game
echo   2. 点击 Settings （仓库设置）
echo   3. 左侧选择 Pages
echo   4. Source 选择 "Deploy from a branch"
echo   5. 选择 main 分支和 /(root) 文件夹
echo   6. 点击 Save
echo.
echo 🎉 完成后你的网站将在以下地址：
echo   https://%GITHUB_USER%.github.io/layla-game/
echo.
pause
