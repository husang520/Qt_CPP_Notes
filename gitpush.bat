@echo off
cd D:\unicomp\Qt_CPP_Notes
set commit_message=Auto commit %DATE% %TIME%
git add .
git commit -m "%commit_message%"
git push
pause
