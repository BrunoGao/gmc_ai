from fastapi import FastAPI, HTTPException, Depends
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from typing import List, Optional, Dict, Any
import asyncio
import logging
from contextlib import asynccontextmanager

from services.embedding_service import EmbeddingService
from services.matching_service import MatchingService
from services.explanation_service import ExplanationService
from config.settings import get_settings

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

# Pydantic Models
class TextAnalysisRequest(BaseModel):
    text: str = Field(..., min_length=1, max_length=10000)
    analysis_type: str = Field(default="comprehensive", regex="^(comprehensive|keywords|entities|summary)$")

class MatchingRequest(BaseModel):
    requirement_id: int
    requirement_text: str = Field(..., min_length=1)
    filters: Optional[Dict[str, Any]] = {}
    top_k: int = Field(default=20, ge=1, le=100)
    weights: Optional[Dict[str, float]] = None

class ExplanationRequest(BaseModel):
    requirement_id: int
    achievement_id: int
    context: Optional[str] = None

class ApiResponse(BaseModel):
    success: bool
    data: Optional[Any] = None
    message: Optional[str] = None
    error: Optional[str] = None

# Service initialization
embedding_service = None
matching_service = None
explanation_service = None

@asynccontextmanager
async def lifespan(app: FastAPI):
    global embedding_service, matching_service, explanation_service
    
    logger.info("Starting AI services...")
    settings = get_settings()
    
    # Initialize services
    embedding_service = EmbeddingService(settings)
    matching_service = MatchingService(settings)
    explanation_service = ExplanationService(settings)
    
    # Initialize connections
    await embedding_service.initialize()
    await matching_service.initialize()
    await explanation_service.initialize()
    
    logger.info("AI services started successfully")
    yield
    
    # Cleanup
    logger.info("Shutting down AI services...")
    await embedding_service.close()
    await matching_service.close()
    await explanation_service.close()

app = FastAPI(
    title="GMC AI Service",
    description="Intelligent Matching Service for Science & Technology Platform",
    version="1.0.0",
    lifespan=lifespan
)

# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Configure properly in production
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Health check
@app.get("/health")
async def health_check():
    return {"status": "healthy", "service": "gmc-ai-service"}

# Text Analysis API
@app.post("/api/ai/analyze-text", response_model=ApiResponse)
async def analyze_text(request: TextAnalysisRequest):
    """Comprehensive text analysis API"""
    try:
        result = await embedding_service.analyze_text(
            text=request.text,
            analysis_type=request.analysis_type
        )
        return ApiResponse(success=True, data=result)
    except Exception as e:
        logger.error(f"Text analysis failed: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

# Intelligent Matching API  
@app.post("/api/match/hybrid", response_model=ApiResponse)
async def hybrid_match(request: MatchingRequest):
    """Hybrid matching: semantic + keyword + structured"""
    try:
        matches = await matching_service.find_matches(
            requirement_id=request.requirement_id,
            requirement_text=request.requirement_text,
            filters=request.filters,
            top_k=request.top_k,
            weights=request.weights or {
                "semantic": 0.6,
                "keyword": 0.2, 
                "field": 0.15,
                "recency": 0.05
            }
        )
        return ApiResponse(success=True, data=matches)
    except Exception as e:
        logger.error(f"Matching failed: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

# Explanation Generation API
@app.post("/api/ai/explain", response_model=ApiResponse)
async def explain_match(request: ExplanationRequest):
    """Generate match explanation"""
    try:
        explanation = await explanation_service.generate_explanation(
            requirement_id=request.requirement_id,
            achievement_id=request.achievement_id,
            context=request.context
        )
        return ApiResponse(success=True, data=explanation)
    except Exception as e:
        logger.error(f"Explanation generation failed: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

# Vector Search API
@app.post("/api/search/vector")
async def vector_search(query: str, top_k: int = 20, collection: str = "achievements"):
    """Direct vector search API"""
    try:
        results = await matching_service.vector_search(
            query=query,
            top_k=top_k,
            collection=collection
        )
        return ApiResponse(success=True, data=results)
    except Exception as e:
        logger.error(f"Vector search failed: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

# Batch Processing API
@app.post("/api/batch/embed")
async def batch_embed(texts: List[str]):
    """Batch embedding generation"""
    try:
        embeddings = await embedding_service.batch_embed(texts)
        return ApiResponse(success=True, data=embeddings)
    except Exception as e:
        logger.error(f"Batch embedding failed: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(
        "main:app",
        host="0.0.0.0",
        port=8090,
        reload=True,
        log_level="info"
    )