"""LLM Integration Service (OpenAI / Gemini / AI Agent Pipeline) with Master Prompt"""

import json
import re
from typing import Optional, Tuple, Dict, Any, List
from .config import settings
from .models import UserProfile, AIChatResponse, EligibleScheme
from .schemes_data import ALL_SCHEMES
from .rule_engine import RuleEngine
from .rag_service import rag_service

try:
    # pyrefly: ignore [missing-import]
    import openai
    HAS_OPENAI = True
except ImportError:
    HAS_OPENAI = False

try:
    import google.generativeai as genai
    HAS_GEMINI = True
except ImportError:
    HAS_GEMINI = False


class LLMService:
    """
    Orchestrates the AI Agent pipeline:
    User Input -> Intent Extraction -> Rule Engine Filter -> RAG Context -> Master Prompt LLM -> Clean Output
    """

    def __init__(self):
        self.provider = settings.LLM_PROVIDER.lower()
        self.master_prompt = settings.MASTER_PROMPT

        if self.provider == "openai" and HAS_OPENAI and settings.OPENAI_API_KEY:
            openai.api_key = settings.OPENAI_API_KEY
        elif self.provider == "gemini" and HAS_GEMINI and settings.GEMINI_API_KEY:
            genai.configure(api_key=settings.GEMINI_API_KEY)

    def extract_demographics_from_text(self, text: str, profile: UserProfile) -> UserProfile:
        """
        Parses text query to extract demographic attributes (age, occupation, gender, income, caste)
        if not already set in profile.
        """
        updated_profile = profile.model_copy(deep=True) if profile else UserProfile()
        lower_text = text.lower()

        # Age detection (e.g. "50 வயது", "age 25", "20 years old")
        age_match = re.search(r'(\d{1,2})\s*(?:வயது|years|yrs|age|years old)', lower_text)
        if not age_match:
            age_match = re.search(r'(?:age|வயது)\s*(\d{1,2})', lower_text)
        if age_match:
            try:
                updated_profile.age = int(age_match.group(1))
            except ValueError:
                pass

        # Occupation detection
        if "விவசாயி" in lower_text or "farmer" in lower_text or "agriculture" in lower_text:
            updated_profile.occupation = "Farmer"
        elif "மாணவர்" in lower_text or "மாணவி" in lower_text or "student" in lower_text or "school" in lower_text or "college" in lower_text:
            updated_profile.occupation = "Student"

        # Gender detection
        if "பெண்" in lower_text or "female" in lower_text or "woman" in lower_text or "girl" in lower_text:
            updated_profile.gender = "female"
        elif "ஆண்" in lower_text or "male" in lower_text or "man" in lower_text or "boy" in lower_text:
            updated_profile.gender = "male"

        # Caste/Category detection
        if "sc" in lower_text or "ஆதிதிராவிடர்" in lower_text:
            updated_profile.caste_category = "SC"
        elif "st" in lower_text or "பழங்குடியினர்" in lower_text:
            updated_profile.caste_category = "ST"
        elif "mbc" in lower_text:
            updated_profile.caste_category = "MBC"
        elif "bc" in lower_text or "obc" in lower_text:
            updated_profile.caste_category = "BC"

        # Income detection
        income_match = re.search(r'(?:income|வருமானம்|rs|₹)\s*(\d+[\d,]*)', lower_text)
        if income_match:
            try:
                clean_num = income_match.group(1).replace(',', '')
                updated_profile.annual_income = int(clean_num)
            except ValueError:
                pass

        return updated_profile

    def process_ai_query(self, user_input: str, user_profile: Optional[UserProfile] = None) -> AIChatResponse:
        """
        Main AI Agent pipeline execution.
        """
        # Step 1: Extract intent & demographics
        base_profile = user_profile or UserProfile()
        active_profile = self.extract_demographics_from_text(user_input, base_profile)

        # Step 2: Rule Engine Eligibility Filter (Strict AND Logic)
        eligible_schemes, missing_info = RuleEngine.filter_eligible_schemes(active_profile, ALL_SCHEMES)

        # Step 3: RAG Context Building
        rag_context = rag_service.build_rag_context(user_input, eligible_schemes)

        # Step 4: Call LLM with Master Prompt (or local fallback generator)
        llm_response_text = self._generate_llm_response(user_input, active_profile, eligible_schemes, rag_context)

        # Step 5: Format final response
        return AIChatResponse(
            message=llm_response_text,
            eligible_schemes=eligible_schemes,
            disclaimer="Disclaimer: Eligibility is strictly verified using TN Government & Central guidelines. Please visit official portals to submit applications.",
            missing_info=missing_info
        )

    def _generate_llm_response(
        self,
        user_input: str,
        profile: UserProfile,
        eligible_schemes: List[EligibleScheme],
        rag_context: str
    ) -> str:
        """Invokes OpenAI/Gemini API or intelligent rule fallback."""

        # Try OpenAI
        if self.provider == "openai" and HAS_OPENAI and settings.OPENAI_API_KEY:
            try:
                client = openai.OpenAI(api_key=settings.OPENAI_API_KEY)
                completion = client.chat.completions.create(
                    model=settings.OPENAI_MODEL,
                    messages=[
                        {"role": "system", "content": self.master_prompt},
                        {"role": "user", "content": f"User Query: {user_input}\n\nProfile: {profile.model_dump()}\n\nRAG Context:\n{rag_context}"}
                    ],
                    temperature=0.2
                )
                return completion.choices[0].message.content.strip()
            except Exception as e:
                print(f"[LLMService] OpenAI API error: {e}. Switching to intelligent local generator.")

        # Try Gemini
        if self.provider == "gemini" and HAS_GEMINI and settings.GEMINI_API_KEY:
            try:
                model = genai.GenerativeModel(settings.GEMINI_MODEL)
                prompt_full = f"{self.master_prompt}\n\nUser Query: {user_input}\nProfile: {profile.model_dump()}\n\nRAG Context:\n{rag_context}"
                response = model.generate_content(prompt_full)
                return response.text.strip()
            except Exception as e:
                print(f"[LLMService] Gemini API error: {e}. Switching to intelligent local generator.")

        # Fallback local generator
        return self._local_intelligent_response_generator(user_input, profile, eligible_schemes)

    def _local_intelligent_response_generator(
        self,
        user_input: str,
        profile: UserProfile,
        eligible_schemes: List[EligibleScheme]
    ) -> str:
        """Generates natural language response in English & Tamil based on strict Rule Engine results."""
        is_tamil = any("\u0b80" <= c <= "\u0bff" for c in user_input)

        if not eligible_schemes:
            if is_tamil:
                return (
                    "மன்னிக்கவும், உங்கள் சுயவிவரத்தின்படி (Profile) 100% தகுதியுடைய அரசு திட்டங்கள் எதுவும் கிடைக்கவில்லை. "
                    "தயவுசெய்து உங்கள் வயது, வருமானம் அல்லது பிரிவை சரிபார்க்கவும்."
                )
            return (
                "No 100% strictly eligible government schemes were found matching your current profile parameters. "
                "Please update your age, annual income, or caste category to re-verify eligibility."
            )

        if is_tamil:
            lines = [
                f"வணக்கம்! உங்கள் கேள்வியின் அடிப்படையில் 100% தகுதியுடைய {len(eligible_schemes)} திட்டங்கள் கண்டறியப்பட்டுள்ளன:\n"
            ]
            for s in eligible_schemes:
                lines.append(f"• **{s.scheme_name}**")
                lines.append(f"  - சலுகைகள் (Benefits): {s.benefits.splitlines()[0]}")
                lines.append(f"  - விண்ணப்பிக்க (Apply): {s.apply_link}\n")
            return "\n".join(lines)

        lines = [
            f"Hello! Based on strict eligibility evaluation, you qualify 100% for the following {len(eligible_schemes)} scheme(s):\n"
        ]
        for s in eligible_schemes:
            lines.append(f"• **{s.scheme_name}**")
            lines.append(f"  - Benefits: {s.benefits.splitlines()[0]}")
            lines.append(f"  - Apply Link: {s.apply_link}\n")

        return "\n".join(lines)


llm_service = LLMService()
