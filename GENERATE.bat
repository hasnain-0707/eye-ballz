@echo off
cd /d %~dp0
if not exist .env (
  echo .env file nahi mili. Pehle .env banao aur us mein REPLICATE_API_TOKEN likho.
  pause
  exit /b
)
if not exist photos\hasnain.jpg (
  echo photos\hasnain.jpg nahi mili. Apni pic photos folder mein hasnain.jpg naam se rakho.
  pause
  exit /b
)
if not exist node_modules (
  echo Packages install ho rahe hain...
  call npm install
)
echo 360 pics banein gi, takreeban $0.35 kharcha aayega.
pause
npm run generate
echo Ho gaya. Ab START.bat chalao aur preview dekho.
pause
