@echo off
rem Run from an "x64 Native Tools Command Prompt for VS" (C++20 toolset).
cd /d "%~dp0"
cl /nologo /std:c++20 /O2 /MT /EHsc /utf-8 /DUNICODE /D_UNICODE /I vise /LD en_vivo_web.cpp /Fe:en-vivo-web.asi /link user32.lib advapi32.lib userenv.lib shell32.lib ole32.lib dwmapi.lib
