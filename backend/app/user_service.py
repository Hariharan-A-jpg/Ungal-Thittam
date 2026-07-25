"""User Profile Management Service for One Nation – One Scheme Platform"""

import os
import json
from typing import Dict, Optional, List
from .models import UserProfile


class UserService:
    """Manages user profiles and saved schemes with JSON persistence."""

    def __init__(self, data_file: str = "./data/users.json"):
        self.data_file = data_file
        self.users: Dict[str, UserProfile] = {}
        self._load_users()

    def _load_users(self):
        """Load user profiles from storage file if available."""
        if os.path.exists(self.data_file):
            try:
                with open(self.data_file, "r", encoding="utf-8") as f:
                    data = json.load(f)
                    for uid, udata in data.items():
                        self.users[uid] = UserProfile(**udata)
            except Exception as e:
                print(f"[UserService] Error loading users: {e}")

    def _save_users(self):
        """Save user profiles to storage file."""
        try:
            os.makedirs(os.path.dirname(self.data_file), exist_ok=True)
            with open(self.data_file, "w", encoding="utf-8") as f:
                json.dump({uid: u.model_dump() for uid, u in self.users.items()}, f, indent=2)
        except Exception as e:
            print(f"[UserService] Error saving users: {e}")

    def get_profile(self, uid: str) -> Optional[UserProfile]:
        """Fetch profile by user UID."""
        return self.users.get(uid)

    def save_profile(self, profile: UserProfile) -> UserProfile:
        """Create or update user profile."""
        if not profile.uid:
            profile.uid = f"user_{len(self.users) + 1:04d}"

        # Determine completeness
        has_age = profile.age > 0
        has_occ = bool(profile.occupation)
        has_caste = bool(profile.caste_category)
        profile.is_profile_complete = has_age and has_occ and has_caste

        self.users[profile.uid] = profile
        self._save_users()
        return profile

    def toggle_saved_scheme(self, uid: str, scheme_id: str) -> List[str]:
        """Add or remove a scheme ID from user's saved list."""
        profile = self.get_profile(uid)
        if not profile:
            raise ValueError(f"User with UID '{uid}' not found.")

        if scheme_id in profile.saved_schemes:
            profile.saved_schemes.remove(scheme_id)
        else:
            profile.saved_schemes.append(scheme_id)

        self.save_profile(profile)
        return profile.saved_schemes


user_service = UserService()
