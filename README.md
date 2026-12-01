# World Cup Match Predictor

Flask web app that predicts the outcome of a FIFA World Cup match between two national teams. Team project at ESPRIT, following the CRISP-DM methodology.

## How it works

- **Data**: about 1,250 World Cup matches (date, teams, score) in `matches_history.csv`
- **Features**: Elo rating of each team, recent form, head-to-head history
- **Model**: scikit-learn pipeline with a Random Forest classifier (compared with other models such as XGBoost during the study)
- **App**: pick two teams and get the predicted result with probabilities, the last head-to-head matches and each team's recent results

## Files

| File | Role |
|---|---|
| `app.py` | Flask app: loads the trained model, computes head-to-head and recent matches, renders the page |
| `wc_model.py` | `WorldCupPredictor` class wrapping the model, Elo ratings and form |
| `matches_history.csv` | Match history used for head-to-head and recent results |
| `teams_list.json` | List of teams for the selection form |
| `templates/`, `static/` | HTML page and styles |

## Run locally

```bash
pip install flask pandas numpy scikit-learn
python app.py
```

The trained model file (pickle) is not versioned in this repository. It is produced by the training step of the project and must be placed next to `app.py` before starting the app.

## Stack

Python, pandas, scikit-learn, Flask
