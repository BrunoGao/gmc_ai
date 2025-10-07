from flask import Flask, request, jsonify
import requests
import numpy as np
from sklearn.metrics.pairwise import cosine_similarity
import os
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)

OLLAMA_BASE_URL = os.getenv('OLLAMA_BASE_URL', 'http://localhost:11434')
MODEL_NAME = os.getenv('OLLAMA_MODEL', 'qwen3:32b')

@app.route('/health', methods=['GET'])
def health_check():
    return jsonify({'status': 'healthy'}), 200

@app.route('/api/embeddings', methods=['POST'])
def generate_embeddings():
    try:
        data = request.json
        text = data.get('text', '')
        
        if not text:
            return jsonify({'error': 'Text is required'}), 400
        
        response = requests.post(
            f'{OLLAMA_BASE_URL}/api/embeddings',
            json={
                'model': MODEL_NAME,
                'prompt': text
            },
            timeout=60
        )
        
        if response.status_code == 200:
            embeddings = response.json().get('embedding', [])
            return jsonify({
                'embeddings': embeddings,
                'dimension': len(embeddings)
            })
        else:
            return jsonify({'error': 'Failed to generate embeddings'}), 500
            
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/similarity', methods=['POST'])
def calculate_similarity():
    try:
        data = request.json
        embedding1 = np.array(data.get('embedding1', []))
        embedding2 = np.array(data.get('embedding2', []))
        
        if len(embedding1) == 0 or len(embedding2) == 0:
            return jsonify({'error': 'Both embeddings are required'}), 400
        
        similarity = cosine_similarity([embedding1], [embedding2])[0][0]
        
        return jsonify({
            'similarity': float(similarity)
        })
        
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/analyze', methods=['POST'])
def analyze_text():
    try:
        data = request.json
        text = data.get('text', '')
        
        if not text:
            return jsonify({'error': 'Text is required'}), 400
        
        response = requests.post(
            f'{OLLAMA_BASE_URL}/api/generate',
            json={
                'model': MODEL_NAME,
                'prompt': f'请分析以下科技成果或技术需求的关键信息，包括技术领域、成熟度、应用场景等：\n\n{text}',
                'stream': False
            },
            timeout=120
        )
        
        if response.status_code == 200:
            analysis = response.json().get('response', '')
            return jsonify({
                'analysis': analysis
            })
        else:
            return jsonify({'error': 'Failed to analyze text'}), 500
            
    except Exception as e:
        return jsonify({'error': str(e)}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8090, debug=False)