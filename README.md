# ATS Resume Scorer

A web application that evaluates how well a resume matches a job description and provides actionable improvement suggestions. Built using FastAPI, Streamlit, NLP models, Supabase, and the Groq API.

## Features

- Upload resumes in PDF, DOC, and DOCX formats.
- Extract resume information, skills, and experience.
- Compare resumes against job descriptions using semantic similarity.
- Generate ATS scores with category-wise breakdowns:
  - Formatting
  - Keywords
  - Content
  - Skill Validation
  - ATS Compatibility
- Generate AI-powered improvement suggestions.
- Authenticate users through Supabase.
- Save, view, and delete previous analyses.
- Export analysis reports as PDF.

## Tech Stack

- **Frontend:** Streamlit
- **Backend:** FastAPI, Python
- **NLP:** spaCy (`en_core_web_md`), Sentence Transformers (`all-MiniLM-L6-v2`)
- **LLM:** Groq API (`openai/gpt-oss-120b`)
- **Authentication and Database:** Supabase
- **PDF Reports:** WeasyPrint, Jinja2
- **Data Processing:** Pandas, Jupyter Notebook

## Project Structure

```text
ATS_Scorer/
├── backend/
│   ├── api/
│   ├── core/
│   ├── database/
│   ├── models/
│   ├── services/
│   ├── templates/
│   └── utils/
├── frontend/
│   ├── components/
│   ├── services/
│   ├── views/
│   └── assets/
├── data/
│   └── resume_jd_dataset_cleaned.csv
├── jupyter notebooks/
├── requirements.txt
├── .env.example
├── .gitignore
└── README.md

## Setup

### 1. Clone the repository

    git clone <your-repository-url>
    cd ATS_Scorer

### 2. Create a virtual environment

    python -m venv .venv
    source .venv/bin/activate

On Windows, activate using:

    .venv\Scripts\activate

### 3. Install dependencies

    python -m pip install -r requirements.txt
    python -m spacy download en_core_web_md

### 4. Configure environment variables

Copy `.env.example` to `.env`:

    cp .env.example .env

Fill in your own credentials:

- SUPABASE_URL
- SUPABASE_KEY
- SUPABASE_ANON_KEY
- SUPABASE_JWT_SECRET
- GROQ_API_KEY

Keep all secret keys private. Never commit `.env` to GitHub.

### 5. Run the backend

    python -m uvicorn backend.main:app --host 127.0.0.1 --port 8000

Backend: http://localhost:8000

### 6. Run the frontend

Open another terminal, activate the virtual environment, and run:

    python -m streamlit run frontend/streamlit_app.py

Frontend: http://localhost:8501

## Notes

- The first run downloads the Sentence Transformer model.
- The cleaned dataset and Jupyter notebooks support data exploration.
- Never commit `.env` or Streamlit secrets files.
- WeasyPrint may require additional system libraries depending on your operating system.

## License

Add an appropriate license before redistributing this project.
