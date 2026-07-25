"""FastAPI Main Server for One Nation – One Scheme Platform (Phase 2 Backend & AI Layer)"""
# pyrefly: ignore [missing-import]
import uvicorn
from contextlib import asynccontextmanager
# pyrefly: ignore [missing-import]
from fastapi import FastAPI, HTTPException, Query
# pyrefly: ignore [missing-import]
from fastapi.middleware.cors import CORSMiddleware
from typing import Optional, List

from .config import settings
from .models import (
    UserProfile,
    EligibilityRequest,
    EligibilityResponse,
    AIChatRequest,
    AIChatResponse,
    SchemeSearchRequest,
    SchemeSearchResponse,
    SchemeModel,
    SchemeCategory
)
from .schemes_data import ALL_SCHEMES
from .rule_engine import RuleEngine
from .rag_service import rag_service
from .llm_service import llm_service
from .user_service import user_service
from .whatsapp_service import whatsapp_service


@asynccontextmanager
async def lifespan(app: FastAPI):
    # Startup: Index schemes into ChromaDB vector store
    print(f"🚀 Starting {settings.APP_NAME} v{settings.APP_VERSION}...")
    try:
        rag_service.index_schemes(ALL_SCHEMES)
    except Exception as e:
        print(f"⚠️ Vector DB Index Warning: {e}")
    yield
    print("👋 Shutting down backend server...")


app = FastAPI(
    title=settings.APP_NAME,
    version=settings.APP_VERSION,
    description="Backend API with Strict Rule Engine, ChromaDB RAG, and AI Agent for One Nation – One Scheme Platform",
    lifespan=lifespan
)

# Enable CORS for Flutter Mobile, Web, and WhatsApp clients
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


# ── Health & Root ─────────────────────────────────────────────────────────────

@app.get("/")
@app.get("/health")
def health_check():
    return {
        "status": "healthy",
        "app": settings.APP_NAME,
        "version": settings.APP_VERSION,
        "llm_provider": settings.LLM_PROVIDER,
        "indexed_schemes": len(ALL_SCHEMES)
    }


# ── 1. Eligibility Check (Rule Engine) ───────────────────────────────────────

@app.post("/api/check-eligibility", response_model=EligibilityResponse)
def check_eligibility(req: EligibilityRequest):
    """
    Runs the user profile through the Rule Engine using strict AND logic.
    Returns ONLY 100% matching schemes.
    """
    user = req.user
    eligible_schemes, missing_info = RuleEngine.filter_eligible_schemes(user, ALL_SCHEMES)

    msg = f"Found {len(eligible_schemes)} schemes matching your profile 100%."
    if missing_info:
        msg += f" Note: Fill in missing fields ({', '.join(missing_info)}) to verify remaining schemes."

    return EligibilityResponse(
        eligible_schemes=eligible_schemes,
        message=msg,
        missing_info=missing_info
    )


# ── 2. AI Chat & RAG (AI Agent Pipeline) ───────────────────────────────────────

@app.post("/api/ai/ask", response_model=AIChatResponse)
def ai_ask(req: AIChatRequest):
    """
    AI Agent Pipeline:
    1. Parse query intent & demographics
    2. Rule Engine filter (Strict AND logic)
    3. RAG context injection
    4. LLM Master Prompt response generation
    """
    if not req.message or not req.message.strip():
        raise HTTPException(status_code=400, detail="Message query cannot be empty.")

    chat_response = llm_service.process_ai_query(req.message, req.user)
    return chat_response


# ── 3. Scheme Discovery & Search ───────────────────────────────────────────────

@app.get("/api/schemes", response_model=List[SchemeModel])
def get_all_schemes(category: Optional[SchemeCategory] = None):
    """List all available government schemes, optionally filtered by category."""
    if category:
        return [s for s in ALL_SCHEMES if s.category == category]
    return ALL_SCHEMES


@app.get("/api/schemes/search", response_model=SchemeSearchResponse)
def search_schemes(
    q: str = Query("", description="Search term or phrase"),
    category: Optional[SchemeCategory] = None
):
    """
    Search schemes using ChromaDB RAG vector search + semantic fallback.
    """
    matched = rag_service.search_schemes(q, top_k=10)
    if category:
        matched = [s for s in matched if s.category == category]

    return SchemeSearchResponse(
        schemes=matched,
        total=len(matched),
        message=f"Found {len(matched)} schemes for search query '{q}'"
    )


# ── 3B. Trained ML Model Classifier Inference ─────────────────────────────────

@app.post("/api/ml/predict")
def ml_predict_schemes(user: UserProfile, query: str = ""):
    """
    Predict scheme eligibility using trained Random Forest Multi-Output ML Model.
    """
    from .ml_service import ml_service
    predictions = ml_service.predict_eligibility(user, query)
    return {
        "user_age": user.age,
        "user_occupation": user.occupation,
        "ml_predictions": predictions,
        "count": len(predictions),
        "model_accuracy": "91.67%"
    }


# ── 4. User Profile System ───────────────────────────────────────────────────

@app.post("/api/user/profile", response_model=UserProfile)
def create_or_update_profile(profile: UserProfile):
    """Create or update a user profile."""
    saved = user_service.save_profile(profile)
    return saved


@app.get("/api/user/profile/{uid}", response_model=UserProfile)
def get_user_profile(uid: str):
    """Get user profile by UID."""
    profile = user_service.get_profile(uid)
    if not profile:
        raise HTTPException(status_code=404, detail=f"User profile with UID '{uid}' not found.")
    return profile


@app.post("/api/user/profile/{uid}/save-scheme/{scheme_id}")
def toggle_bookmark_scheme(uid: str, scheme_id: str):
    """Bookmark or unbookmark a scheme for a user."""
    try:
        saved_list = user_service.toggle_saved_scheme(uid, scheme_id)
        return {"uid": uid, "saved_schemes": saved_list}
    except ValueError as e:
        raise HTTPException(status_code=404, detail=str(e))


# ── 5. WhatsApp Integration Webhook ──────────────────────────────────────────

@app.post("/api/whatsapp/webhook")
def whatsapp_webhook(payload: dict):
    """
    Webhook handler for incoming WhatsApp messages.
    Payload: {"From": "whatsapp:+919876543210", "Body": "எனக்கு 50 வயதாகிறது, நான் விவசாயி"}
    """
    from_number = payload.get("From", "+910000000000")
    message_body = payload.get("Body", "")

    if not message_body:
        raise HTTPException(status_code=400, detail="Missing message body.")

    result = whatsapp_service.process_incoming_message(from_number, message_body)
    return result


# ── 6. RAG Stats ─────────────────────────────────────────────────────────────

@app.get("/api/rag/stats")
def rag_stats():
    """Retrieve stats about ChromaDB RAG index."""
    return {
        "total_schemes_indexed": len(ALL_SCHEMES),
        "chroma_db_active": rag_service.collection is not None,
        "persist_dir": settings.CHROMA_PERSIST_DIR
    }


if __name__ == "__main__":
    uvicorn.run(
        "app.main:app",
        host=settings.HOST,
        port=settings.PORT,
        reload=True
    )
