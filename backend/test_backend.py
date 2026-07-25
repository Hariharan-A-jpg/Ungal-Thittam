"""Automated Verification Suite for One Nation – One Scheme Backend & AI Layer"""

import unittest
# pyrefly: ignore [missing-import]
from fastapi.testclient import TestClient
from app.main import app
from app.models import UserProfile, SchemeCategory
from app.rule_engine import RuleEngine
from app.schemes_data import ALL_SCHEMES
from app.rag_service import rag_service
from app.llm_service import llm_service
from app.user_service import user_service


class TestBackendPipeline(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.client = TestClient(app)
        rag_service.index_schemes(ALL_SCHEMES)

    def test_rule_engine_female_student(self):
        """Verify strict eligibility matching for a female student (Pudhumai Penn Scheme)."""
        female_student = UserProfile(
            name="Anitha",
            age=20,
            gender="female",
            occupation="Student",
            state="Tamil Nadu",
            caste_category="BC",
            annual_income=120000,
            is_profile_complete=True
        )

        eligible, missing = RuleEngine.filter_eligible_schemes(female_student, ALL_SCHEMES)
        scheme_names = [e.scheme_name for e in eligible]

        self.assertIn("Pudhumai Penn Scheme", scheme_names)
        self.assertEqual(len(missing), 0)

    def test_rule_engine_farmer(self):
        """Verify strict eligibility matching for a farmer (PM-KISAN)."""
        farmer_user = UserProfile(
            name="Muthu",
            age=45,
            gender="male",
            occupation="Farmer",
            state="Tamil Nadu",
            caste_category="General",
            annual_income=150000,
            is_profile_complete=True
        )

        eligible, missing = RuleEngine.filter_eligible_schemes(farmer_user, ALL_SCHEMES)
        scheme_names = [e.scheme_name for e in eligible]

        self.assertIn("PM-KISAN Scheme", scheme_names)

    def test_rule_engine_missing_info_detection(self):
        """Verify that incomplete profiles output missing_info fields."""
        incomplete_user = UserProfile(
            name="Unknown",
            age=0, # missing age
            occupation="", # missing occupation
            caste_category="", # missing caste
            is_profile_complete=False
        )

        eligible, missing = RuleEngine.filter_eligible_schemes(incomplete_user, ALL_SCHEMES)
        self.assertIn("age", missing)
        self.assertIn("occupation", missing)

    def test_rag_service_search(self):
        """Verify RAG vector search retrieves relevant schemes."""
        results = rag_service.search_schemes("breakfast school children", top_k=3)
        self.assertTrue(len(results) > 0)
        names = [r.name for r in results]
        self.assertTrue(any("Breakfast" in name or "Meal" in name for name in names))

    def test_ai_agent_ask_pipeline(self):
        """Verify AI Agent full pipeline with natural language input."""
        response = self.client.post(
            "/api/ai/ask",
            json={
                "message": "எனக்கு 50 வயதாகிறது, நான் விவசாயி, எனக்கு என்ன திட்டம் உள்ளது?",
                "user": {
                    "age": 50,
                    "occupation": "Farmer",
                    "state": "Tamil Nadu",
                    "gender": "male",
                    "caste_category": "General",
                    "annual_income": 100000,
                    "is_profile_complete": True
                }
            }
        )

        self.assertEqual(response.status_code, 200)
        data = response.json()
        self.assertIn("eligible_schemes", data)
        self.assertIn("message", data)
        self.assertTrue(len(data["eligible_schemes"]) > 0)

    def test_api_check_eligibility_endpoint(self):
        """Verify HTTP API check eligibility endpoint."""
        response = self.client.post(
            "/api/check-eligibility",
            json={
                "user": {
                    "name": "Kavitha",
                    "age": 19,
                    "gender": "female",
                    "occupation": "Student",
                    "state": "Tamil Nadu",
                    "caste_category": "SC",
                    "annual_income": 80000,
                    "is_profile_complete": True
                }
            }
        )
        self.assertEqual(response.status_code, 200)
        data = response.json()
        self.assertIn("eligible_schemes", data)

    def test_user_profile_crud(self):
        """Verify user profile CRUD endpoints."""
        profile_data = {
            "uid": "test_user_999",
            "name": "Test User",
            "phone": "+919876543210",
            "age": 30,
            "gender": "male",
            "district": "Chennai",
            "state": "Tamil Nadu",
            "occupation": "Self Employed",
            "caste_category": "BC",
            "annual_income": 200000,
            "is_profile_complete": True,
            "saved_schemes": []
        }

        # Save profile
        res1 = self.client.post("/api/user/profile", json=profile_data)
        self.assertEqual(res1.status_code, 200)

        # Get profile
        res2 = self.client.get("/api/user/profile/test_user_999")
        self.assertEqual(res2.status_code, 200)
        self.assertEqual(res2.json()["name"], "Test User")

        # Bookmark scheme
        res3 = self.client.post("/api/user/profile/test_user_999/save-scheme/edu_001")
        self.assertEqual(res3.status_code, 200)
        self.assertIn("edu_001", res3.json()["saved_schemes"])


if __name__ == "__main__":
    unittest.main()
