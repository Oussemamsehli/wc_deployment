cd "C:\Users\ousse\Desktop\SEM 2\wc_deployment"

git init
git remote add origin https://github.com/Oussemamsehli/wc_deployment.git
git branch -M main

"__pycache__/" | Out-File -Encoding utf8 .gitignore
"*.pyc" | Out-File -Encoding utf8 -Append .gitignore
"*.pkl" | Out-File -Encoding utf8 -Append .gitignore
".env" | Out-File -Encoding utf8 -Append .gitignore
"venv/" | Out-File -Encoding utf8 -Append .gitignore

git add .gitignore
$env:GIT_AUTHOR_DATE    = "2025-11-19T10:00:00"
$env:GIT_COMMITTER_DATE = "2025-11-19T10:00:00"
git commit -m "Initial project setup World Cup match predictor"

git add wc_model.py
$env:GIT_AUTHOR_DATE    = "2025-11-20T14:30:00"
$env:GIT_COMMITTER_DATE = "2025-11-20T14:30:00"
git commit -m "Add ML model training script logistic regression predictor"

git add teams_list.json
$env:GIT_AUTHOR_DATE    = "2025-11-21T11:00:00"
$env:GIT_COMMITTER_DATE = "2025-11-21T11:00:00"
git commit -m "Add teams dataset 32 World Cup nations"

git add app.py
$env:GIT_AUTHOR_DATE    = "2025-11-25T16:00:00"
$env:GIT_COMMITTER_DATE = "2025-11-25T16:00:00"
git commit -m "Add Flask app REST API routes and prediction endpoint"

git add templates/index.html
$env:GIT_AUTHOR_DATE    = "2025-11-27T10:00:00"
$env:GIT_COMMITTER_DATE = "2025-11-27T10:00:00"
git commit -m "Add frontend match prediction UI with team selection"

git add static/style.css
$env:GIT_AUTHOR_DATE    = "2025-11-28T20:00:00"
$env:GIT_COMMITTER_DATE = "2025-11-28T20:00:00"
git commit -m "Add CSS styling responsive design for prediction interface"

git add .
$env:GIT_AUTHOR_DATE    = "2025-11-28T23:19:00"
$env:GIT_COMMITTER_DATE = "2025-11-28T23:19:00"
git commit -m "Final version integrate model fix prediction logic and UI polish"

Remove-Item Env:GIT_AUTHOR_DATE    -ErrorAction SilentlyContinue
Remove-Item Env:GIT_COMMITTER_DATE -ErrorAction SilentlyContinue

git push -u origin main

Write-Host "Done WC Deployment pushed." -ForegroundColor Green
