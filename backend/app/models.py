from pydantic import BaseModel, Field
from typing import Optional, List
from enum import Enum
from datetime import datetime


# ── Enums ────────────────────────────────────────────────────────────────────

class SchemeCategory(str, Enum):
    education = "education"
    farmer = "farmer"
    women = "women"
    scholarship = "scholarship"
    health = "health"
    employment = "employment"


class Gender(str, Enum):
    male = "male"
    female = "female"
    other = "other"
    any = "any"


class VerificationStatus(str, Enum):
    verified = "verified"
    pending_review = "pending_review"
    synced_api = "synced_api"
    scraped = "scraped"


class DataOrigin(str, Enum):
    static_seed = "static_seed"
    tn_gov_api = "tn_gov_api"
    web_scraper = "web_scraper"
    admin_panel = "admin_panel"


# ── User Models ──────────────────────────────────────────────────────────────

class UserProfile(BaseModel):
    uid: str = ""
    name: str = ""
    phone: str = ""
    email: str = ""
    age: int = 0
    gender: Optional[str] = None
    district: str = ""
    state: str = "Tamil Nadu"
    occupation: str = ""
    caste_category: str = ""
    annual_income: int = 0
    is_profile_complete: bool = False
    saved_schemes: List[str] = []

    @property
    def is_student(self) -> bool:
        return "student" in self.occupation.lower()

    @property
    def is_farmer(self) -> bool:
        return "farmer" in self.occupation.lower() or "agriculture" in self.occupation.lower()

    @property
    def is_female(self) -> bool:
        return self.gender and "female" in self.gender.lower()

    @property
    def is_male(self) -> bool:
        return self.gender and "male" in self.gender.lower()

    @property
    def caste_code(self) -> str:
        c = self.caste_category.upper()
        if "SC" in c: return "SC"
        if "ST" in c: return "ST"
        if "MBC" in c: return "MBC"
        if "BC" in c: return "BC"
        if "OBC" in c: return "OBC"
        if "MINORITY" in c: return "Minority"
        return "General"


# ── Scheme Models ────────────────────────────────────────────────────────────

class SchemeModel(BaseModel):
    id: str
    name: str
    name_tamil: str = ""
    description: str
    description_tamil: str = ""
    category: SchemeCategory
    eligibility: str
    eligibility_tamil: str = ""
    benefits: str
    benefits_tamil: str = ""
    apply_link: str = "https://www.tn.gov.in"
    is_central: bool = False
    tags: List[str] = []
    target_gender: Optional[str] = None
    min_age: Optional[int] = None
    max_age: Optional[int] = None
    max_income: Optional[int] = None
    target_occupations: Optional[List[str]] = None
    target_castes: Optional[List[str]] = None
    for_student: Optional[bool] = None
    for_farmer: Optional[bool] = None
    last_updated: Optional[str] = None
    expiry_date: Optional[str] = None
    source_url: str = ""
    verification_status: str = "verified"
    data_origin: str = "static_seed"


# ── Eligibility Models ───────────────────────────────────────────────────────

class EligibilityMatch(BaseModel):
    age: str = ""
    income: str = ""
    category: str = ""
    occupation: str = ""
    state: str = ""


class EligibleScheme(BaseModel):
    scheme_name: str
    eligibility_match: EligibilityMatch
    benefits: str
    apply_link: str
    confidence: str = "high"


class EligibilityRequest(BaseModel):
    user: UserProfile


class EligibilityResponse(BaseModel):
    eligible_schemes: List[EligibleScheme] = []
    message: str = ""
    missing_info: List[str] = []


# ── AI Chat Models ───────────────────────────────────────────────────────────

class AIChatRequest(BaseModel):
    message: str
    user: Optional[UserProfile] = None


class AIChatResponse(BaseModel):
    message: str
    eligible_schemes: List[EligibleScheme] = []
    disclaimer: str = ""
    missing_info: List[str] = []


# ── Scheme Search Models ─────────────────────────────────────────────────────

class SchemeSearchRequest(BaseModel):
    query: str = ""
    category: Optional[SchemeCategory] = None
    min_age: Optional[int] = None
    max_age: Optional[int] = None
    max_income: Optional[int] = None
    gender: Optional[str] = None
    caste: Optional[str] = None
    for_student: Optional[bool] = None
    for_farmer: Optional[bool] = None
    state: str = "Tamil Nadu"


class SchemeSearchResponse(BaseModel):
    schemes: List[SchemeModel] = []
    total: int = 0
    message: str = ""