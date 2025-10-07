from pydantic_settings import BaseSettings
from typing import Optional
import os

class Settings(BaseSettings):
    # Ollama Configuration
    ollama_base_url: str = "http://localhost:11434"
    ollama_model: str = "qwen3:32b"
    ollama_timeout: int = 300
    
    # Database Configuration  
    postgres_host: str = "localhost"
    postgres_port: int = 5432
    postgres_db: str = "gmc_platform"
    postgres_user: str = "gmc_user"
    postgres_password: str = "gmc_pass"
    
    # Vector Database
    vector_dimension: int = 1024
    vector_similarity_threshold: float = 0.7
    
    # Redis Configuration
    redis_url: str = "redis://localhost:6379/1"
    redis_password: Optional[str] = None
    
    # Elasticsearch Configuration
    elasticsearch_host: str = "localhost"
    elasticsearch_port: int = 9200
    elasticsearch_index_prefix: str = "gmc"
    
    # AI Service Configuration
    max_text_length: int = 10000
    embedding_batch_size: int = 32
    default_top_k: int = 20
    
    # Service URLs
    backend_service_url: str = "http://localhost:8080"
    
    # Logging
    log_level: str = "INFO"
    log_file: Optional[str] = None
    
    # Security
    api_key: Optional[str] = None
    enable_auth: bool = False
    
    class Config:
        env_file = ".env"
        env_file_encoding = "utf-8"
        case_sensitive = False

_settings = None

def get_settings() -> Settings:
    global _settings
    if _settings is None:
        _settings = Settings()
    return _settings

def get_database_url(settings: Settings) -> str:
    return f"postgresql://{settings.postgres_user}:{settings.postgres_password}@{settings.postgres_host}:{settings.postgres_port}/{settings.postgres_db}"

def get_elasticsearch_url(settings: Settings) -> str:
    return f"http://{settings.elasticsearch_host}:{settings.elasticsearch_port}"