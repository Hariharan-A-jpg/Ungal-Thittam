"""RAG (Retrieval Augmented Generation) & Vector Storage Service for Scheme Data"""

import os
import math
import re
from typing import List, Dict, Any, Optional
from .models import SchemeModel, EligibleScheme
from .config import settings

try:
    import chromadb
    from chromadb.config import Settings as ChromaSettings
    HAS_CHROMADB = True
except ImportError:
    HAS_CHROMADB = False


class RAGService:
    """
    Manages vector storage and semantic retrieval for scheme data.
    Uses ChromaDB when available, with a built-in semantic keyword ranker fallback.
    """

    def __init__(self):
        self.persist_dir = settings.CHROMA_PERSIST_DIR
        self.schemes_by_id: Dict[str, SchemeModel] = {}
        self.chroma_client = None
        self.collection = None
        self._init_db()

    def _init_db(self):
        if HAS_CHROMADB:
            try:
                os.makedirs(self.persist_dir, exist_ok=True)
                self.chroma_client = chromadb.PersistentClient(path=self.persist_dir)
                self.collection = self.chroma_client.get_or_create_collection(
                    name="government_schemes",
                    metadata={"hnsw:space": "cosine"}
                )
            except Exception as e:
                print(f"[RAGService] Warning initializing ChromaDB: {e}. Using fallback retriever.")
                self.chroma_client = None
                self.collection = None

    def index_schemes(self, schemes: List[SchemeModel]):
        """Index a list of SchemeModels in memory and vector collection."""
        self.schemes_by_id.clear()

        documents = []
        metadatas = []
        ids = []

        for scheme in schemes:
            self.schemes_by_id[scheme.id] = scheme

            doc_text = f"""
            Scheme Name: {scheme.name} ({scheme.name_tamil})
            Category: {scheme.category.value}
            Description: {scheme.description} {scheme.description_tamil}
            Eligibility: {scheme.eligibility} {scheme.eligibility_tamil}
            Benefits: {scheme.benefits} {scheme.benefits_tamil}
            Tags: {", ".join(scheme.tags)}
            Is Central: {scheme.is_central}
            """.strip()

            documents.append(doc_text)
            ids.append(scheme.id)
            metadatas.append({
                "id": scheme.id,
                "name": scheme.name,
                "category": scheme.category.value,
                "is_central": scheme.is_central
            })

        if self.collection and ids:
            try:
                # Upsert into ChromaDB
                self.collection.upsert(
                    documents=documents,
                    metadatas=metadatas,
                    ids=ids
                )
                print(f"[RAGService] Indexed {len(schemes)} schemes into ChromaDB vector DB.")
            except Exception as e:
                print(f"[RAGService] ChromaDB indexing fallback: {e}")

    def search_schemes(self, query: str, top_k: int = 5) -> List[SchemeModel]:
        """Search vector database for schemes matching query."""
        if not query or not self.schemes_by_id:
            return list(self.schemes_by_id.values())[:top_k]

        # Try ChromaDB first
        if self.collection:
            try:
                results = self.collection.query(
                    query_texts=[query],
                    n_results=min(top_k, len(self.schemes_by_id))
                )
                matched_ids = results.get("ids", [[]])[0]
                matched_schemes = [
                    self.schemes_by_id[sid] for sid in matched_ids if sid in self.schemes_by_id
                ]
                if matched_schemes:
                    return matched_schemes
            except Exception as e:
                print(f"[RAGService] ChromaDB query error: {e}")

        # Fallback BM25/Cosine-like semantic ranker
        return self._semantic_ranker_fallback(query, top_k)

    def _semantic_ranker_fallback(self, query: str, top_k: int) -> List[SchemeModel]:
        """Fallback semantic keyword scorer when ChromaDB embeddings are loading."""
        query_words = set(re.findall(r'\w+', query.lower()))
        scored_schemes = []

        for scheme in self.schemes_by_id.values():
            text = f"{scheme.name} {scheme.name_tamil} {scheme.description} {scheme.eligibility} {scheme.benefits} {' '.join(scheme.tags)}".lower()
            score = sum(2.0 if word in scheme.name.lower() or word in scheme.tags else 1.0
                        for word in query_words if word in text)
            if score > 0:
                scored_schemes.append((score, scheme))

        scored_schemes.sort(key=lambda x: x[0], reverse=True)
        results = [s[1] for s in scored_schemes[:top_k]]
        return results if results else list(self.schemes_by_id.values())[:top_k]

    def build_rag_context(self, query: str, eligible_schemes: List[EligibleScheme]) -> str:
        """Construct structured context string from vector database and eligibility filter results."""
        top_vector_schemes = self.search_schemes(query, top_k=5)

        context_lines = [
            "=== STAGE 1: STRICT RULE ENGINE FILTER RESULTS ===",
            f"Total Strictly Eligible Schemes Found: {len(eligible_schemes)}",
        ]

        for idx, scheme in enumerate(eligible_schemes, 1):
            context_lines.append(
                f"{idx}. {scheme.scheme_name}\n"
                f"   - Match: {scheme.eligibility_match.model_dump()}\n"
                f"   - Benefits: {scheme.benefits}\n"
                f"   - Apply Link: {scheme.apply_link}"
            )

        context_lines.append("\n=== STAGE 2: VECTOR DB SEMANTIC CONTEXT (LATEST DATA) ===")
        for scheme in top_vector_schemes:
            context_lines.append(
                f"• {scheme.name} ({scheme.name_tamil}) [Category: {scheme.category.value}]\n"
                f"  Description: {scheme.description}\n"
                f"  Eligibility Criteria: {scheme.eligibility}\n"
                f"  Benefits: {scheme.benefits}\n"
                f"  Apply: {scheme.apply_link}"
            )

        return "\n".join(context_lines)


rag_service = RAGService()
