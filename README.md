# ATS Resume Scorer

A web app that scores a resume, compares it with a job description and suggests improvements.

## Features

- Upload PDF, DOC or DOCX resumes (up to 5 MB)
- LLM-based extraction of skills, experience, education and projects
- ATS score across formatting, keywords, content, skill validation and ATS compatibility
- Job description match with matched and missing keywords
- Sign-in through Supabase, saved history and PDF report export

## Tech Stack

- **Frontend:** Streamlit
- **Backend:** FastAPI
- **NLP:** spaCy (`en_core_web_sm`), RapidFuzz, TF-IDF with cosine similarity (scikit-learn)
- **LLM:** Groq API (`openai/gpt-oss-120b`)
- **Auth and database:** Supabase
- **Reports:** Jinja2, WeasyPrint

## How Job Matching Works

Match % = 60% fuzzy keyword overlap + 40% TF-IDF cosine similarity.

## Project Structure

```text
backend/     # API routes, services, database, templates
frontend/    # Streamlit app, views, components
```

## Setup

```bash
git clone https://github.com/sravanbudde/<repository-name>.git
cd <repository-name>
python -m venv .venv
source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -r requirements.txt
python -m spacy download en_core_web_sm
cp .env.example .env
```

Fill in `.env`: `SUPABASE_URL`, `SUPABASE_KEY`, `SUPABASE_ANON_KEY`, `SUPABASE_JWT_SECRET`, `GROQ_API_KEY`. Never commit this file.

History is stored in a Supabase table named `analyses` with columns `id`, `user_id`, `filename`, `ats_score`, `keyword_match`, `missing_keywords`, `created_at`, `analysis_result`.

WeasyPrint needs extra system libraries; see the `Dockerfile`.

### Run

```bash
uvicorn backend.main:app --port 8000
streamlit run frontend/streamlit_app.py     # in a second terminal
```

API docs: http://localhost:8000/docs

## Main API Endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/api/v1/analyze-resume` | Analyze a resume |
| GET | `/api/v1/history` | List past analyses |
| DELETE | `/api/v1/history/{id}` | Delete an analysis |
| POST | `/api/v1/generate-pdf` | Create a PDF report |
| GET | `/api/v1/health` | Health check |

## Note

Scores are heuristic guidance, not the result of any real employer's ATS. Resume text is sent to the Groq API for parsing.

## Author

**Sravan Kumar Budde** – [@sravanbudde](https://github.com/sravanbudde)
