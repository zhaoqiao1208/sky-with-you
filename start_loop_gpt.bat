@echo off
cd /d "%~dp0"
title Sky Loop - GPT 号池
rem 用自建 GPT 号池（OpenAI 兼容）。key.txt 里放号池密钥（只一行）。
set SKY_LLM_PROVIDER=openrouter
set SKY_LLM_BASE_URL=https://panel.jiangdata.xyz:8443/v1
set SKY_LLM_MODEL=gpt-6.3-astra
set SKY_VISION_ENABLED=1
set SKY_VISION_PROVIDER=openai
set SKY_VISION_BASE_URL=https://panel.jiangdata.xyz:8443/v1
set SKY_VISION_MODEL=gpt-6.3-astra
set SKY_INPUT_BACKEND=pydirectinput
set SKY_SEARCH_ENABLED=1
set SKY_WHITELIST_ENABLED=1
rem 改成你在光遇里的昵称（多个用英文逗号）
set SKY_WHITELIST=你的昵称

if not exist key.txt (
    echo [警告] 未找到 key.txt，请在项目目录创建并写入号池密钥
    pause
    exit /b 1
)
set /p SKY_VISION_API_KEY=<key.txt

echo LLM: %SKY_LLM_MODEL% @ %SKY_LLM_BASE_URL%
echo 白名单: %SKY_WHITELIST%
echo 按键: %SKY_INPUT_BACKEND%（有 Arduino 板后改 arduino，用 start_loop.bat 的设置）
echo.
py sky-loop-v7.py 2>&1
echo.
echo [Loop exited with code %ERRORLEVEL%]
pause
