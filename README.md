# Keto Recipe Generator — Web App

A simple Flask app that converts your PDFs + mix panels + images + master template into Netlify-ready recipe folders.

## Run locally
```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
python app.py
# Open http://localhost:7860
```

- Upload: template.html, recipe PDFs, images (matching stems), mix panels (PDF/PNG/JPG).
- Optional: USDA API key.
- Optional: YAML overrides.
- Output: a `dist.zip` download containing `recipes/<slug>/index.html` + `image.webp` for each recipe.


## Deploy to Render (One‑Click)
1. Push this `webapp/` folder to a new GitHub repo (or connect your repo on Render).
2. Render detects `render.yaml` and builds with the provided Dockerfile.
3. Set **Environment Variable** `USDA_API_KEY` if you want USDA fallback online.
4. Click **Create Web Service**. Once live, open the URL, upload your files, and click **Generate**.
