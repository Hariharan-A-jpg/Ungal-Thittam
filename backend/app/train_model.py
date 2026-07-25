"""
Machine Learning Training Pipeline for One Nation – One Scheme Platform.
Trains a Scikit-Learn Multi-Output Random Forest Classifier + TF-IDF Text Vectorizer
on the generated dataset and persists the model artifact to disk.
"""

import os
import json
import joblib
import numpy as np
from typing import List, Dict, Any, Tuple

from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.preprocessing import OneHotEncoder, StandardScaler
from sklearn.compose import ColumnTransformer
from sklearn.pipeline import Pipeline
from sklearn.ensemble import RandomForestClassifier
from sklearn.multioutput import MultiOutputClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import classification_report, accuracy_score, f1_score


class SchemeMLModelTrainer:
    """Trains, evaluates, and persists an ML classifier model for scheme eligibility."""

    def __init__(self, data_path: str = "./data/training_dataset.json"):
        self.data_path = data_path
        self.model_save_path = "./data/trained_scheme_model.pkl"
        self.all_scheme_labels = [
            "Pudhumai Penn Scheme",
            "CM Breakfast Scheme",
            "Samagra Shiksha Abhiyan",
            "Mid Day Meal Scheme",
            "PM-KISAN Scheme",
            "Kalaignar Magalir Urimai Thittam",
            "Chief Minister Comprehensive Health Insurance Scheme",
            "Post-Matric Scholarship for SC/ST"
        ]

    def load_dataset(self) -> Tuple[List[Dict[str, Any]], List[List[int]]]:
        """Loads and prepares dataset feature dicts X and binary target matrix Y."""
        if not os.path.exists(self.data_path):
            raise FileNotFoundError(f"Dataset file {self.data_path} not found. Run dataset_generator.py first.")

        with open(self.data_path, "r", encoding="utf-8") as f:
            samples = json.load(f)

        X_records = []
        Y_matrix = []

        for sample in samples:
            inp = sample["input_features"]
            target_names = sample["output_label"].get("eligible_scheme_names", [])

            X_records.append({
                "age": inp.get("age", 0),
                "annual_income": inp.get("annual_income", 0),
                "gender": inp.get("gender", "any"),
                "caste_category": inp.get("caste_category", "General"),
                "occupation": inp.get("occupation", "Other"),
                "state": inp.get("state", "Tamil Nadu"),
                "user_query_text": inp.get("user_query_text", "")
            })

            # Create multi-label binary target array (1 if eligible, 0 otherwise)
            y_row = [1 if label in target_names else 0 for label in self.all_scheme_labels]
            Y_matrix.append(y_row)

        return X_records, Y_matrix

    def build_preprocessing_pipeline(self) -> ColumnTransformer:
        """Constructs ColumnTransformer for numerical, categorical, and text features."""
        num_cols = ["age", "annual_income"]
        cat_cols = ["gender", "caste_category", "occupation", "state"]

        preprocessor = ColumnTransformer(
            transformers=[
                ("num", StandardScaler(), num_cols),
                ("cat", OneHotEncoder(handle_unknown="ignore", sparse_output=False), cat_cols),
                ("text", TfidfVectorizer(max_features=100, ngram_range=(1, 2)), "user_query_text")
            ]
        )
        return preprocessor

    def train_and_evaluate(self):
        """Executes full ML training pipeline, computes accuracy metrics, and saves model artifact."""
        print("=======================================================")
        print("   STARTING ML MODEL TRAINING PIPELINE")
        print("=======================================================")

        X_records, Y_matrix = self.load_dataset()
        Y_matrix = np.array(Y_matrix)

        # Convert dict records to dataframe-like structured format
        import pandas as pd
        df_X = pd.DataFrame(X_records)

        # Split into train and test sets (80% train, 20% test)
        X_train, X_test, Y_train, Y_test = train_test_split(
            df_X, Y_matrix, test_size=0.2, random_state=42
        )

        # Define full ML pipeline with Random Forest Classifier
        preprocessor = self.build_preprocessing_pipeline()
        rf_classifier = RandomForestClassifier(n_estimators=100, random_state=42)
        pipeline = Pipeline([
            ("preprocessor", preprocessor),
            ("classifier", MultiOutputClassifier(rf_classifier))
        ])

        # Train model
        print(f"[1/3] Training Random Forest Multi-Output Classifier on {len(X_train)} samples...")
        pipeline.fit(X_train, Y_train)

        # Evaluate on test set
        print(f"[2/3] Evaluating model on {len(X_test)} unseen test samples...")
        Y_pred = pipeline.predict(X_test)

        exact_match_acc = accuracy_score(Y_test, Y_pred) * 100
        macro_f1 = f1_score(Y_test, Y_pred, average="macro", zero_division=0) * 100

        print("\n-------------------------------------------------------")
        print(f"  Exact Match Accuracy : {exact_match_acc:.2f}%")
        print(f"  Macro F1-Score       : {macro_f1:.2f}%")
        print("-------------------------------------------------------")

        # Save model artifact to disk
        os.makedirs(os.path.dirname(self.model_save_path), exist_ok=True)
        joblib.dump({
            "pipeline": pipeline,
            "scheme_labels": self.all_scheme_labels
        }, self.model_save_path)

        print(f"[3/3] [OK] Model artifact saved to: {os.path.abspath(self.model_save_path)}")
        print("=======================================================\n")
        return pipeline


if __name__ == "__main__":
    trainer = SchemeMLModelTrainer()
    trainer.train_and_evaluate()
