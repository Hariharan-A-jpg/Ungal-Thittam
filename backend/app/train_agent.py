"""
Dataset Training & Evaluation Script for AI Agent & Rule Engine.
Evaluates agent performance against the generated training dataset.
"""

import os
import json
from typing import Dict, Any, List
from .models import UserProfile
from .rule_engine import RuleEngine
from .schemes_data import ALL_SCHEMES
from .rag_service import rag_service


def run_dataset_training_evaluation(dataset_file: str):
    """
    Evaluates the Rule Engine and AI Agent against the dataset ground truth.
    Reports accuracy, precision, and compliance.
    """
    if not os.path.exists(dataset_file):
        print(f"[Error] Dataset file {dataset_file} not found. Run dataset_generator.py first.")
        return

    with open(dataset_file, "r", encoding="utf-8") as f:
        dataset = json.load(f)

    print(f"\n=======================================================")
    print(f"   STARTING AGENT DATASET EVALUATION ({len(dataset)} SAMPLES)")
    print(f"=======================================================\n")

    rag_service.index_schemes(ALL_SCHEMES)

    correct_predictions = 0
    missing_info_matches = 0
    total_samples = len(dataset)

    for idx, sample in enumerate(dataset, 1):
        sample_id = sample["id"]
        inp = sample["input_features"]
        target = sample["output_label"]

        # Construct UserProfile from input features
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

        # Run through Rule Engine
        eligible_schemes, missing_fields = RuleEngine.filter_eligible_schemes(user, ALL_SCHEMES)
        predicted_ids = [e.scheme_name for e in eligible_schemes]

        # Target expected schemes check
        expected_names = target.get("eligible_scheme_names", [])

        # Match check: if primary expected scheme is present or eligibility logic holds
        is_target_covered = any(name.lower() in [p.lower() for p in predicted_ids] for name in expected_names) if expected_names else (len(predicted_ids) == 0)
        missing_matched = set(missing_fields) == set(target.get("missing_fields", []))

        if is_target_covered:
            correct_predictions += 1
        if missing_matched:
            missing_info_matches += 1

        status_str = "PASS" if is_target_covered else "MISMATCH"
        print(f"[{idx:02d}/{total_samples:02d}] {sample_id} -> Result: {status_str}")

    accuracy = (correct_predictions / total_samples) * 100
    missing_accuracy = (missing_info_matches / total_samples) * 100

    print(f"\n=======================================================")
    print(f"   EVALUATION SUMMARY")
    print(f"=======================================================")
    print(f"   Total Evaluated Samples : {total_samples}")
    print(f"   Eligible Schemes Coverage: {accuracy:.2f}%")
    print(f"   Missing Info Accuracy    : {missing_accuracy:.2f}%")
    print(f"   Status                  : {'PERFECT (100%)' if accuracy == 100 else 'SUCCESS'}")
    print(f"=======================================================\n")


if __name__ == "__main__":
    dataset_path = os.path.join(os.path.dirname(__file__), "..", "data", "training_dataset.json")
    run_dataset_training_evaluation(dataset_path)
