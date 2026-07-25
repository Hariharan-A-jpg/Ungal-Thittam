# One Nation – One Scheme Platform (Backend)

## Architecture
```
User Input (App )
        ↓
AI Agent (Intent + Understanding) → GPT-4 / Gemini
        ↓
Rule Engine (Eligibility Filter) ✅ → Strict AND Logic
        ↓
RAG (Latest Scheme Data) → Retrieval Augmented Generation
        ↓
Vector DB (Search) → FAISS / ChromaDB
        ↓
Final Response (Clean JSON Output)
```

## Tech Stack
- **FastAPI** (Python 3.11+)
- **OpenAI / Gemini** for LLM
- **ChromaDB** for Vector Storage
- **Pydantic** for data validation
- **Uvicorn** for serving

## Setup
```bash
pip install -r requirements.txt
cp .env.example .env
# Add your OPENAI_API_KEY
python -m app.main
```

## API Endpoints
- `POST /api/check-eligibility` — Strict eligibility check
- `POST /api/ai/ask` — AI chat with RAG context
- `POST /api/user/profile` — Create/update user profile
- `GET /api/schemes` — List all schemes
- `GET /api/schemes/search?q=...` — Search schemes