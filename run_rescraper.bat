@echo off
cd /d "C:\Users\gvantsa.khubulia\tender-history"
call venv\Scripts\activate.bat
rem Clear the log on the first run of each new month.
powershell -NoProfile -Command "$f='logs\rescraper.log'; if ((Test-Path $f) -and (Get-Item $f).LastWriteTime.ToString('yyyyMM') -ne (Get-Date).ToString('yyyyMM')) { Clear-Content $f }"
python -u rescraper.py >> logs\rescraper.log 2>&1
