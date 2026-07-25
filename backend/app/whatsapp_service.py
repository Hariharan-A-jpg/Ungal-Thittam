"""WhatsApp Message Formatting & Processing Engine"""

from typing import Dict, Any, Optional
from .models import UserProfile, AIChatResponse
from .llm_service import llm_service
from .user_service import user_service


class WhatsAppService:
    """Processes incoming WhatsApp messages and formats responses."""

    @staticmethod
    def process_incoming_message(from_number: str, message_body: str) -> Dict[str, Any]:
        """
        Process WhatsApp message payload.
        Lookup user profile by phone number or create new profile.
        """
        clean_phone = from_number.replace("whatsapp:", "").strip()

        # Check if user exists by phone
        user_profile = None
        for u in user_service.users.values():
            if u.phone == clean_phone:
                user_profile = u
                break

        if not user_profile:
            user_profile = UserProfile(phone=clean_phone, name="WhatsApp Citizen")

        # Run AI Agent pipeline
        chat_response: AIChatResponse = llm_service.process_ai_query(message_body, user_profile)

        # Format output for WhatsApp
        formatted_text = WhatsAppService.format_whatsapp_response(chat_response, message_body)

        return {
            "recipient": from_number,
            "message": formatted_text,
            "eligible_count": len(chat_response.eligible_schemes),
            "missing_info": chat_response.missing_info
        }

    @staticmethod
    def format_whatsapp_response(response: AIChatResponse, query: str) -> str:
        """Formats AIChatResponse into WhatsApp-friendly text formatting."""
        lines = [
            "🏛️ *ONE NATION – ONE SCHEME PLATFORM*",
            "----------------------------------------"
        ]

        lines.append(response.message)

        if response.missing_info:
            lines.append("\n⚠️ *Note*: To get 100% accurate results, please share your:")
            for field in response.missing_info:
                clean_name = field.replace("_", " ").title()
                lines.append(f"• {clean_name}")

        lines.append("\n----------------------------------------")
        lines.append("📲 *Ungal Thittam AI Assistant*")
        lines.append("🌐 Visit portal: https://www.tn.gov.in")

        return "\n".join(lines)


whatsapp_service = WhatsAppService()
