#!/bin/bash

# 🚀 溫馨問候網頁部署腳本
# 這個腳本會幫助你快速部署網頁到 GitHub Pages

echo "💕 歡迎使用溫馨問候網頁部署腳本！"
echo "=================================="

# 檢查是否在正確的目錄
if [ ! -f "index.html" ]; then
    echo "❌ 錯誤：請在包含 index.html 的目錄中運行此腳本"
    exit 1
fi

echo "✅ 檢測到網頁文件"
echo ""

# 詢問用戶信息
read -p "請輸入你的 GitHub 用戶名: " GITHUB_USERNAME
read -p "請輸入倉庫名稱: " REPO_NAME
read -p "請輸入倉庫描述 (可選): " REPO_DESCRIPTION

if [ -z "$REPO_DESCRIPTION" ]; then
    REPO_DESCRIPTION="💕 溫馨問候網頁"
fi

echo ""
echo "📋 部署信息："
echo "用戶名: $GITHUB_USERNAME"
echo "倉庫名: $REPO_NAME"
echo "描述: $REPO_DESCRIPTION"
echo ""

read -p "確認部署？(y/n): " CONFIRM

if [ "$CONFIRM" != "y" ] && [ "$CONFIRM" != "Y" ]; then
    echo "❌ 部署已取消"
    exit 0
fi

echo ""
echo "🚀 開始部署..."

# 創建臨時目錄
TEMP_DIR="/tmp/greeting-page-deploy"
rm -rf "$TEMP_DIR"
mkdir -p "$TEMP_DIR"

# 複製文件到臨時目錄
cp -r . "$TEMP_DIR/"
cd "$TEMP_DIR"

# 初始化 Git 倉庫
git init
git add .
git commit -m "Initial commit: Add greeting page"

# 添加遠程倉庫
git remote add origin "https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"

# 推送到 GitHub
echo "📤 推送到 GitHub..."
git branch -M main
git push -u origin main

echo ""
echo "✅ 部署完成！"
echo ""
echo "🌐 接下來請按照以下步驟啟用 GitHub Pages："
echo "1. 前往 https://github.com/$GITHUB_USERNAME/$REPO_NAME"
echo "2. 點擊 Settings 標籤"
echo "3. 在左側選單中找到 Pages"
echo "4. 在 Source 選擇 'Deploy from a branch'"
echo "5. 選擇 main 分支和 / (root) 資料夾"
echo "6. 點擊 Save"
echo ""
echo "🎉 完成後，你的網頁將可以通過以下網址訪問："
echo "https://$GITHUB_USERNAME.github.io/$REPO_NAME"
echo ""
echo "💝 祝你和女友幸福美滿！"

# 清理臨時目錄
cd -
rm -rf "$TEMP_DIR"
