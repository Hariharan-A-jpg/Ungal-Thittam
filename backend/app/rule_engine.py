"""Strict Rule Engine for Government Scheme Eligibility Filtering (Strict AND Logic)"""

from typing import List, Tuple, Optional
from .models import UserProfile, SchemeModel, EligibleScheme, EligibilityMatch


class RuleEngine:
    """
    Evaluates user profiles against scheme criteria using strict AND logic.
    A user is eligible ONLY if ALL criteria match.
    """

    @staticmethod
    def evaluate_scheme(user: UserProfile, scheme: SchemeModel) -> Tuple[bool, Optional[EligibilityMatch], List[str]]:
        """
        Evaluate if a user is strictly eligible for a scheme.
        Returns: (is_eligible, EligibilityMatch object, missing_info list)
        """
        missing_info = []

        # 0. Official Direct Apply Link Check
        if not scheme.apply_link or not scheme.apply_link.strip().lower().startswith("http"):
            return False, None, missing_info

        # 1. State check
        # TN schemes are for TN residents (or central schemes open to all)
        if not scheme.is_central and user.state:
            user_state_clean = user.state.strip().lower()
            if "tn" in user_state_clean or "tamil nadu" in user_state_clean or "tamilnadu" in user_state_clean:
                state_match = "Tamil Nadu (Resident Match)"
            else:
                return False, None, missing_info
        elif scheme.is_central:
            state_match = "All India (Central Scheme)"
        else:
            state_match = "State Criteria Satisfied"

        # 2. Gender check
        if scheme.target_gender:
            target_g = scheme.target_gender.strip().lower()
            if not user.gender:
                missing_info.append("gender")
            else:
                user_g = user.gender.strip().lower()
                if target_g == "female" and not user.is_female:
                    return False, None, missing_info
                elif target_g == "male" and not user.is_male:
                    return False, None, missing_info

        # 3. Age check
        if scheme.min_age is not None or scheme.max_age is not None:
            if user.age == 0:
                missing_info.append("age")
            else:
                if scheme.min_age is not None and user.age < scheme.min_age:
                    return False, None, missing_info
                if scheme.max_age is not None and user.age > scheme.max_age:
                    return False, None, missing_info

        # 4. Income check
        if scheme.max_income is not None and scheme.max_income > 0:
            if user.annual_income == 0 and not user.is_profile_complete:
                missing_info.append("annual_income")
            elif user.annual_income > scheme.max_income:
                return False, None, missing_info

        # 5. Occupation check
        if scheme.for_student is True:
            if not user.is_student:
                if not user.occupation:
                    missing_info.append("occupation")
                return False, None, missing_info

        if scheme.for_farmer is True:
            if not user.is_farmer:
                if not user.occupation:
                    missing_info.append("occupation")
                return False, None, missing_info

        if scheme.target_occupations and len(scheme.target_occupations) > 0:
            if not user.occupation:
                missing_info.append("occupation")
            else:
                user_occ = user.occupation.strip().lower()
                matched_occ = any(occ.lower() in user_occ for occ in scheme.target_occupations)
                if not matched_occ:
                    return False, None, missing_info

        # 6. Caste/Category check
        if scheme.target_castes and len(scheme.target_castes) > 0:
            if not user.caste_category:
                missing_info.append("caste_category")
            else:
                user_caste = user.caste_code.upper()
                caste_targets = [c.upper() for c in scheme.target_castes]
                # If target includes "ALL" or matches exact caste
                if "ALL" not in caste_targets and user_caste not in caste_targets:
                    return False, None, missing_info

        # If any required fields were missing, we can't confirm eligibility with 100% certainty
        if missing_info:
            return False, None, missing_info

        # Build eligibility match details
        age_str = f"{user.age} yrs" if user.age > 0 else "Eligible"
        if scheme.min_age is not None or scheme.max_age is not None:
            age_str += f" (Req: {scheme.min_age or 0} - {scheme.max_age or '∞'} yrs)"

        income_str = f"₹{user.annual_income:,}/yr" if user.annual_income > 0 else "Income Eligible"
        if scheme.max_income:
            income_str += f" (Limit: ₹{scheme.max_income:,})"

        match_detail = EligibilityMatch(
            age=age_str,
            income=income_str,
            category=f"Category: {user.caste_code if user.caste_category else 'General'}",
            occupation=f"Occupation: {user.occupation if user.occupation else 'Any'}",
            state=state_match
        )

        return True, match_detail, []

    @classmethod
    def filter_eligible_schemes(
        cls, user: UserProfile, schemes: List[SchemeModel]
    ) -> Tuple[List[EligibleScheme], List[str]]:
        """
        Filters a list of schemes against a user profile using strict AND logic.
        Returns: (list of EligibleScheme objects, list of missing user info fields)
        """
        eligible_results: List[EligibleScheme] = []
        all_missing_info: set = set()

        for scheme in schemes:
            is_eligible, match_detail, missing_fields = cls.evaluate_scheme(user, scheme)

            if missing_fields:
                for field in missing_fields:
                    all_missing_info.add(field)

            if is_eligible and match_detail is not None:
                eligible_results.append(
                    EligibleScheme(
                        scheme_name=scheme.name,
                        eligibility_match=match_detail,
                        benefits=scheme.benefits,
                        apply_link=scheme.apply_link,
                        confidence="high"
                    )
                )

        return eligible_results, list(all_missing_info)
