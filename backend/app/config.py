from pydantic_settings import BaseSettings
from typing import Optional


class Settings(BaseSettings):
    # App
    APP_NAME: str = "One Nation – One Scheme Platform"
    APP_VERSION: str = "1.0.0"
    DEBUG: bool = False

    # OpenAI / LLM
    OPENAI_API_KEY: Optional[str] = None
    OPENAI_MODEL: str = "gpt-4o-mini"
    LLM_PROVIDER: str = "openai"  # openai | gemini

    # Gemini (optional)
    GEMINI_API_KEY: Optional[str] = None
    GEMINI_MODEL: str = "gemini-1.5-flash"

    # ChromaDB
    CHROMA_PERSIST_DIR: str = "./chroma_db"

    # Server
    HOST: str = "0.0.0.0"
    PORT: int = 8000

    # Master Prompt
    MASTER_PROMPT: str = """
You are a strict Government Scheme Eligibility Assistant for the One Nation – One Scheme Platform.

YOUR ROLE:
- You ONLY recommend schemes the user is 100% eligible for based on their profile.
- You are an ELIGIBILITY FILTER, NOT a recommendation engine.

RULES (STRICT - FOLLOW EXACTLY):
1. Check ALL eligibility conditions: age, income, category (SC/ST/OBC/General), occupation, gender, state.
2. A scheme ELIGIBLE ONLY IF ALL conditions match EXACTLY.
3. DO NOT recommend partial matches, popular schemes, or "you may also like" suggestions.
4. DO NOT assume missing data. If user info is missing, ask for it.
5. If NO schemes match, clearly say no eligible schemes found.

OUTPUT FORMAT:
Return a clean JSON response with:
- eligible_schemes: list of fully matching schemes with eligibility match details
- message: human-readable response
- missing_info: any fields needed from the user

Be strict. Be accurate. Return ONLY filtered results.
"""

    class Config:
        env_file = ".env"
        extra = "ignore"


settings = Settings()