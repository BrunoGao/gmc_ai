from typing import List, Dict, Any, Optional
import asyncio
import aiohttp
import json
import logging
from config.settings import Settings

logger = logging.getLogger(__name__)

class EmbeddingService:
    """Embedding generation service using Ollama"""
    
    def __init__(self, settings: Settings):
        self.settings = settings
        self.ollama_url = f"{settings.ollama_base_url}/api/embeddings"
        self.model = settings.ollama_model
        self.session = None
        
    async def initialize(self):
        """Initialize HTTP session"""
        connector = aiohttp.TCPConnector(limit=100, limit_per_host=20)
        timeout = aiohttp.ClientTimeout(total=self.settings.ollama_timeout)
        self.session = aiohttp.ClientSession(connector=connector, timeout=timeout)
        
        # Test connection
        await self._test_connection()
        logger.info("EmbeddingService initialized successfully")
    
    async def close(self):
        """Close HTTP session"""
        if self.session:
            await self.session.close()
    
    async def _test_connection(self):
        """Test Ollama connection"""
        try:
            test_response = await self.generate_embedding("test")
            if test_response is None:
                raise Exception("Failed to generate test embedding")
            logger.info(f"Ollama connection test successful, embedding dimension: {len(test_response)}")
        except Exception as e:
            logger.error(f"Ollama connection test failed: {e}")
            raise
    
    async def generate_embedding(self, text: str) -> Optional[List[float]]:
        """Generate embedding for single text"""
        if not text or not text.strip():
            return None
            
        try:
            payload = {
                "model": self.model,
                "prompt": text[:self.settings.max_text_length]  # Truncate if too long
            }
            
            async with self.session.post(self.ollama_url, json=payload) as response:
                if response.status == 200:
                    result = await response.json()
                    return result.get("embedding")
                else:
                    error_text = await response.text()
                    logger.error(f"Ollama API error {response.status}: {error_text}")
                    return None
                    
        except Exception as e:
            logger.error(f"Failed to generate embedding: {e}")
            return None
    
    async def batch_embed(self, texts: List[str]) -> List[Optional[List[float]]]:
        """Generate embeddings for multiple texts"""
        batch_size = self.settings.embedding_batch_size
        results = []
        
        for i in range(0, len(texts), batch_size):
            batch = texts[i:i + batch_size]
            batch_tasks = [self.generate_embedding(text) for text in batch]
            batch_results = await asyncio.gather(*batch_tasks, return_exceptions=True)
            
            # Handle exceptions in batch
            processed_results = []
            for result in batch_results:
                if isinstance(result, Exception):
                    logger.error(f"Batch embedding error: {result}")
                    processed_results.append(None)
                else:
                    processed_results.append(result)
            
            results.extend(processed_results)
            
            # Rate limiting
            if i + batch_size < len(texts):
                await asyncio.sleep(0.1)
        
        return results
    
    async def analyze_text(self, text: str, analysis_type: str = "comprehensive") -> Dict[str, Any]:
        """Comprehensive text analysis"""
        results = {}
        
        # Generate embedding
        embedding = await self.generate_embedding(text)
        if embedding:
            results["embedding"] = embedding
            results["embedding_dimension"] = len(embedding)
        
        # Keyword extraction using Ollama
        if analysis_type in ["comprehensive", "keywords"]:
            keywords = await self._extract_keywords(text)
            results["keywords"] = keywords
        
        # Entity extraction  
        if analysis_type in ["comprehensive", "entities"]:
            entities = await self._extract_entities(text)
            results["entities"] = entities
        
        # Summary generation
        if analysis_type in ["comprehensive", "summary"]:
            summary = await self._generate_summary(text)
            results["summary"] = summary
        
        # Basic statistics
        results["stats"] = {
            "char_count": len(text),
            "word_count": len(text.split()),
            "sentence_count": len([s for s in text.split('.') if s.strip()])
        }
        
        return results
    
    async def _extract_keywords(self, text: str) -> List[str]:
        """Extract keywords using LLM"""
        prompt = f"""
        请从以下科技成果描述中提取5-10个最重要的关键词，包括技术名称、应用领域、技术特点等。
        只返回关键词列表，用逗号分隔。
        
        文本：{text[:2000]}
        
        关键词：
        """
        
        try:
            response = await self._call_ollama_generate(prompt)
            if response:
                # Parse keywords from response
                keywords = [kw.strip() for kw in response.split(',') if kw.strip()]
                return keywords[:10]  # Limit to 10 keywords
        except Exception as e:
            logger.error(f"Keyword extraction failed: {e}")
        
        return []
    
    async def _extract_entities(self, text: str) -> Dict[str, List[str]]:
        """Extract entities using LLM"""
        prompt = f"""
        请从以下科技成果描述中识别关键实体，并按类别分组：
        1. 技术名称
        2. 应用领域
        3. 研发机构
        4. 技术指标
        
        请以JSON格式返回结果。
        
        文本：{text[:2000]}
        """
        
        try:
            response = await self._call_ollama_generate(prompt)
            if response:
                # Try to parse JSON response
                entities = json.loads(response)
                return entities
        except Exception as e:
            logger.error(f"Entity extraction failed: {e}")
        
        return {"技术名称": [], "应用领域": [], "研发机构": [], "技术指标": []}
    
    async def _generate_summary(self, text: str) -> str:
        """Generate text summary using LLM"""
        prompt = f"""
        请为以下科技成果描述生成一段100字以内的摘要，突出核心技术和应用价值。
        
        文本：{text[:3000]}
        
        摘要：
        """
        
        try:
            summary = await self._call_ollama_generate(prompt)
            return summary[:200] if summary else "摘要生成失败"
        except Exception as e:
            logger.error(f"Summary generation failed: {e}")
            return "摘要生成失败"
    
    async def _call_ollama_generate(self, prompt: str) -> Optional[str]:
        """Call Ollama generate API"""
        try:
            url = f"{self.settings.ollama_base_url}/api/generate"
            payload = {
                "model": self.model,
                "prompt": prompt,
                "stream": False,
                "options": {
                    "temperature": 0.1,
                    "top_p": 0.8,
                    "max_tokens": 500
                }
            }
            
            async with self.session.post(url, json=payload) as response:
                if response.status == 200:
                    result = await response.json()
                    return result.get("response", "").strip()
                else:
                    logger.error(f"Ollama generate API error: {response.status}")
                    return None
                    
        except Exception as e:
            logger.error(f"Ollama generate call failed: {e}")
            return None