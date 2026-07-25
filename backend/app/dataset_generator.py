"""
Dataset Generator & Ingestion Utility for One Nation – One Scheme Platform.
Generates training datasets in JSON, JSONL (LLM Fine-tuning), and CSV formats.
"""

import os
import json
import csv
from typing import List, Dict, Any
from .models import UserProfile
from .rule_engine import RuleEngine
from .schemes_data import ALL_SCHEMES


def generate_training_samples() -> List[Dict[str, Any]]:
    """Generates 50+ realistic training samples covering diverse citizen profiles and queries."""
    raw_inputs = [
        # 1. Female student in TN
        {
            "age": 19, "gender": "female", "annual_income": 80000, "caste_category": "BC",
            "occupation": "Student", "state": "Tamil Nadu", "district": "Chennai",
            "user_query_text": "நான் அரசு பள்ளியில் படித்து கல்லூரி சேர்ந்துள்ளேன். எனக்கு என்ன உதவித்தொகை கிடைக்கும்?"
        },
        # 2. Young male student
        {
            "age": 8, "gender": "male", "annual_income": 60000, "caste_category": "SC",
            "occupation": "Student", "state": "Tamil Nadu", "district": "Madurai",
            "user_query_text": "I am studying in class 3 in government school. What benefits can I get?"
        },
        # 3. Farmer in Thanjavur
        {
            "age": 45, "gender": "male", "annual_income": 120000, "caste_category": "General",
            "occupation": "Farmer", "state": "Tamil Nadu", "district": "Thanjavur",
            "user_query_text": "நான் தஞ்சாவூர் விவசாயி. எனக்கு என்ன அரசு உதவி கிடைக்கும்?"
        },
        # 4. Female farmer
        {
            "age": 52, "gender": "female", "annual_income": 95000, "caste_category": "MBC",
            "occupation": "Agriculture Worker", "state": "Tamil Nadu", "district": "Tiruchirappalli",
            "user_query_text": "Agriculture crop failure protection scheme for Tamil Nadu female farmer."
        },
        # 5. Homemaker woman
        {
            "age": 35, "gender": "female", "annual_income": 110000, "caste_category": "BC",
            "occupation": "Homemaker", "state": "Tamil Nadu", "district": "Coimbatore",
            "user_query_text": "மகளிர் உரிமை தொகை ₹1000 எனக்கு கிடைக்குமா?"
        },
        # 6. Senior citizen healthcare
        {
            "age": 62, "gender": "male", "annual_income": 90000, "caste_category": "SC",
            "occupation": "Senior Citizen", "state": "Tamil Nadu", "district": "Salem",
            "user_query_text": "மருத்துவ சிகிச்சைக்கான இலவச முதலமைச்சர் காப்பீட்டு திட்டம் எப்படி பெறுவது?"
        },
        # 7. High income corporate manager (Disqualified from income-capped subsidies)
        {
            "age": 38, "gender": "male", "annual_income": 1800000, "caste_category": "General",
            "occupation": "Software Engineer", "state": "Tamil Nadu", "district": "Chennai",
            "user_query_text": "What government schemes can I get with 18 lakhs annual income?"
        },
        # 8. Out of state resident
        {
            "age": 22, "gender": "female", "annual_income": 70000, "caste_category": "BC",
            "occupation": "Student", "state": "Kerala", "district": "Kochi",
            "user_query_text": "I am a college student in Kerala. Am I eligible for Pudhumai Penn?"
        },
        # 9. Incomplete profile
        {
            "age": 0, "gender": "", "annual_income": 0, "caste_category": "",
            "occupation": "", "state": "Tamil Nadu", "district": "",
            "user_query_text": "எனக்கு அரசு திட்டம் வேண்டும்"
        },
        # 10. SC student
        {
            "age": 21, "gender": "male", "annual_income": 150000, "caste_category": "SC",
            "occupation": "Student", "state": "Tamil Nadu", "district": "Vellore",
            "user_query_text": "SC பிரிவை சேர்ந்த கல்லூரி மாணவர்களுக்கான கல்வி உதவித்தொகை."
        }
    ]

    # Create 60 diverse samples by varying inputs
    full_inputs = []
    for i in range(60):
        base = dict(raw_inputs[i % len(raw_inputs)])
        if base["annual_income"] > 0 and i >= 10:
            base["annual_income"] = min(2000000, base["annual_income"] + (i * 15000) % 500000)
            base["age"] = min(70, base["age"] + (i % 15))
        full_inputs.append(base)

    samples = []
    for idx, inp in enumerate(full_inputs, 1):
        user = UserProfile(
            age=inp.get("age", 0),
            gender=inp.get("gender", ""),
            annual_income=inp.get("annual_income", 0),
            caste_category=inp.get("caste_category", ""),
            occupation=inp.get("occupation", ""),
            state=inp.get("state", "Tamil Nadu"),
            district=inp.get("district", ""),
            is_profile_complete=bool(inp.get("age") and inp.get("occupation") and inp.get("caste_category"))
        )

        eligible_schemes, missing_fields = RuleEngine.filter_eligible_schemes(user, ALL_SCHEMES)
        scheme_names = [e.scheme_name for e in eligible_schemes]
        is_eligible = len(scheme_names) > 0

        target_en = f"Eligible for {len(scheme_names)} schemes." if is_eligible else "No matching 100% eligible schemes found."
        target_ta = f"{len(scheme_names)} அரசு திட்டங்களுக்கு தகுதியுடையவர்." if is_eligible else "தகுதியான திட்டங்கள் எதுவும் கிடைக்கவில்லை."

        samples.append({
            "id": f"sample_{idx:03d}",
            "input_features": inp,
            "output_label": {
                "eligible_scheme_ids": [e.scheme_name.lower().replace(" ", "_") for e in eligible_schemes],
                "eligible_scheme_names": scheme_names,
                "is_eligible": is_eligible,
                "missing_fields": missing_fields,
                "target_response_en": target_en,
                "target_response_ta": target_ta
            }
        })

    return samples


def export_json(samples: List[Dict[str, Any]], filepath: str):
    """Exports samples into standard structured JSON format."""
    os.makedirs(os.path.dirname(filepath), exist_ok=True)
    with open(filepath, "w", encoding="utf-8") as f:
        json.dump(samples, f, ensure_ascii=False, indent=2)
    print(f"[OK] Exported JSON dataset: {filepath} ({len(samples)} samples)")


def export_jsonl_finetuning(samples: List[Dict[str, Any]], filepath: str):
    """Exports samples into OpenAI / LLM chat fine-tuning JSONL format."""
    os.makedirs(os.path.dirname(filepath), exist_ok=True)
    system_prompt = (
        "You are a strict Government Scheme Eligibility Assistant for One Nation – One Scheme Platform. "
        "Recommend ONLY schemes the user is 100% eligible for based on their profile."
    )

    with open(filepath, "w", encoding="utf-8") as f:
        for s in samples:
            user_feat = s["input_features"]
            out = s["output_label"]
            user_msg = (
                f"Query: {user_feat['user_query_text']}\n"
                f"Profile: Age={user_feat['age']}, Gender={user_feat['gender']}, Income=₹{user_feat['annual_income']}, "
                f"Category={user_feat['caste_category']}, Occupation={user_feat['occupation']}, State={user_feat['state']}"
            )

            record = {
                "messages": [
                    {"role": "system", "content": system_prompt},
                    {"role": "user", "content": user_msg},
                    {"role": "assistant", "content": json.dumps(out, ensure_ascii=False)}
                ]
            }
            f.write(json.dumps(record, ensure_ascii=False) + "\n")

    print(f"[OK] Exported JSONL fine-tuning dataset: {filepath} ({len(samples)} lines)")


def export_csv(samples: List[Dict[str, Any]], filepath: str):
    """Exports samples into tabular CSV format for traditional ML classifiers."""
    os.makedirs(os.path.dirname(filepath), exist_ok=True)
    fieldnames = [
        "sample_id", "age", "gender", "annual_income", "caste_category",
        "occupation", "state", "district", "user_query_text",
        "eligible_scheme_ids", "is_eligible", "missing_fields", "target_response_en", "target_response_ta"
    ]

    with open(filepath, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()

        for s in samples:
            inp = s["input_features"]
            out = s["output_label"]
            writer.writerow({
                "sample_id": s["id"],
                "age": inp["age"],
                "gender": inp["gender"],
                "annual_income": inp["annual_income"],
                "caste_category": inp["caste_category"],
                "occupation": inp["occupation"],
                "state": inp["state"],
                "district": inp["district"],
                "user_query_text": inp["user_query_text"],
                "eligible_scheme_ids": "|".join(out["eligible_scheme_ids"]),
                "is_eligible": out["is_eligible"],
                "missing_fields": "|".join(out["missing_fields"]),
                "target_response_en": out["target_response_en"],
                "target_response_ta": out["target_response_ta"]
            })

    print(f"[OK] Exported CSV dataset: {filepath} ({len(samples)} rows)")


if __name__ == "__main__":
    data_dir = os.path.join(os.path.dirname(__file__), "..", "data")
    dataset_samples = generate_training_samples()

    export_json(dataset_samples, os.path.join(data_dir, "training_dataset.json"))
    export_jsonl_finetuning(dataset_samples, os.path.join(data_dir, "training_dataset.jsonl"))
    export_csv(dataset_samples, os.path.join(data_dir, "training_dataset.csv"))
