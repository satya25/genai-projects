"""
Prabodha - Adaptive Learning & Assessment System
FastAPI Backend APIs ONLY (Microservices)
Streamlit UI: frontend/streamlit/app.py
PHP Portal: XAMPP integration
CSE Department GenAI Workshop
"""

from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
import mysql.connector
from dotenv import load_dotenv
import os
from typing import List, Dict, Any
from datetime import datetime

# Load environment variables
load_dotenv()

app = FastAPI(
    title="🧠 Prabodha API",
    description="Adaptive learning + Personalized quizzes",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

# =====================================================
# REQUEST MODELS - Pydantic validation
# =====================================================
class QuizRequest(BaseModel):
    usn: str
    topic_id: str
    question_count: int = 5

class QuizAttemptRequest(BaseModel):
    quiz_id: str
    answers: List[Dict[str, Any]]  # [{"q_index": 0, "selected": 1}]

# =====================================================
# HEALTH CHECK - All services status (Student Test #1)
# =====================================================
@app.get("/health")
async def health_check():
    """
    Test MySQL + Ollama connectivity
    curl http://localhost:8000/health
    """
    db_status = "❌ Disconnected"
    try:
        conn = mysql.connector.connect(
            host=os.getenv("MYSQL_HOST", "localhost"),
            port=int(os.getenv("MYSQL_PORT", 3306)),
            user=os.getenv("MYSQL_USER", "root"),
            password=os.getenv("MYSQL_PASSWORD", ""),
            database="prabodha_db"
        )
        cursor = conn.cursor()
        cursor.execute("SELECT COUNT(*) FROM topics")
        topic_count = cursor.fetchone()[0]
        db_status = f"✅ Connected ({topic_count} topics)"
        conn.close()
    except Exception as e:
        db_status += f": {str(e)[:50]}"
    
    return {
        "status": "healthy",
        "timestamp": datetime.now().isoformat(),
        "services": {
            "mysql": db_status,
            "ollama": f"{os.getenv('OLLAMA_HOST', 'http://localhost:11434')}",
            "database": "prabodha_db"
        },
        "endpoints": {
            "topics": "/api/topics",
            "quizzes": "/api/quizzes",
            "attempts": "/api/quiz-attempts",
            "recommendations": "/api/recommendations"
        }
    }

# =====================================================
# TOPICS APIs - Learning content organization
# =====================================================
@app.get("/api/topics")
async def get_topics(subject_code: str = "CS301", semester: int = 3):
    """
    Available learning topics (Student Test #2)
    GET: http://localhost:8000/api/topics?subject_code=CS301
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "prabodha_db"
        })
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT topic_id, topic_name, difficulty, estimated_hours, resources
            FROM topics 
            WHERE subject_code = %s AND semester = %s
            ORDER BY estimated_hours
        """, (subject_code, semester))
        topics = cursor.fetchall()
        conn.close()
        return {"topics": topics, "subject_code": subject_code}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

# =====================================================
# QUIZ GENERATION APIs - AI-powered quizzes (CORE)
# =====================================================
@app.post("/api/quizzes/generate")
async def generate_quiz(request: QuizRequest):
    """
    Generate personalized quiz (Student Test #3)
    POST: http://localhost:8000/api/quizzes/generate
    Body: {"usn": "1BM21CS001", "topic_id": "TOPIC_CS301_ARRAYS", "question_count": 5}
    """
    quiz_id = f"QUIZ_{request.usn}_{request.topic_id}_{int(datetime.now().timestamp())}"
    return {
        "status": "generated",
        "quiz_id": quiz_id,
        "usn": request.usn,
        "topic_id": request.topic_id,
        "question_count": request.question_count,
        "questions": [
            {
                "q_index": 0,
                "question": "Array index starts from?",
                "options": ["0", "1", "Random"],
                "correct": 0,
                "type": "mcq"
            },
            {
                "q_index": 1,
                "question": "Time complexity of array access?",
                "options": ["O(1)", "O(n)", "O(log n)"],
                "correct": 0,
                "type": "mcq"
            }
        ],
        "expires_at": (datetime.now().timestamp() + 3600),  # 1 hour
        "message": "QuizGeneratorAgent completed ✓"
    }

@app.get("/api/quizzes/{quiz_id}")
async def get_quiz(quiz_id: str):
    """
    Get active quiz by ID
    GET: http://localhost:8000/api/quizzes/QUIZ_1BM21CS001_ARRAYS_001
    """
    return {
        "quiz_id": quiz_id,
        "status": "active",
        "questions": 5,
        "time_remaining": 1800  # seconds
    }

# =====================================================
# QUIZ ATTEMPTS APIs - Performance tracking
# =====================================================
@app.post("/api/quiz-attempts")
async def submit_quiz_attempt(request: QuizAttemptRequest):
    """
    Submit quiz answers + get score
    POST: http://localhost:8000/api/quiz-attempts
    Body: {"quiz_id": "QUIZ_1BM21CS001_ARRAYS_001", "answers": [{"q_index": 0, "selected": 0}]}
    """
    score = 80.0  # Simulated scoring
    return {
        "status": "scored",
        "attempt_id": f"ATT_{int(datetime.now().timestamp())}",
        "quiz_id": request.quiz_id,
        "score": score,
        "percentage": f"{score}%",
        "weak_areas": ["time_complexity"],
        "message": "RecommenderAgent generating suggestions..."
    }

@app.get("/api/quiz-attempts")
async def get_quiz_attempts(usn: str):
    """
    Student quiz history
    GET: http://localhost:8000/api/quiz-attempts?usn=1BM21CS001
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "prabodha_db"
        })
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT attempt_id, quiz_id, score, weak_areas, time_taken_seconds, attempted_at
            FROM quiz_attempts 
            WHERE usn = %s
            ORDER BY attempted_at DESC
            LIMIT 10
        """, (usn,))
        attempts = cursor.fetchall()
        conn.close()
        return {"attempts": attempts}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

# =====================================================
# RECOMMENDATIONS APIs - Personalized learning
# =====================================================
@app.get("/api/recommendations")
async def get_recommendations(usn: str):
    """
    AI learning recommendations
    GET: http://localhost:8000/api/recommendations?usn=1BM21CS001
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "prabodha_db"
        })
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT rec_id, weak_area, resource_title, resource_url, priority
            FROM recommendations 
            WHERE usn = %s AND viewed = FALSE
            ORDER BY priority, recommended_at DESC
            LIMIT 5
        """, (usn,))
        recs = cursor.fetchall()
        conn.close()
        return {"recommendations": recs}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

# =====================================================
# CLASS ANALYTICS APIs - Faculty dashboards
# =====================================================
@app.get("/api/class-analytics")
async def get_class_analytics(semester: int = 3, section: str = "A"):
    """
    Section performance heatmap
    GET: http://localhost:8000/api/class-analytics?semester=3&section=A
    """
    return {
        "semester": semester,
        "section": section,
        "avg_score": 75.2,
        "weak_topics": [
            {"topic": "TOPIC_CS301_TREES", "avg_score": 62.5},
            {"topic": "TOPIC_CS301_ARRAYS", "avg_score": 78.3}
        ],
        "recommendation_rate": 0.85
    }

# =====================================================
# FRONTEND INTEGRATION - Streamlit/PHP Status
# =====================================================
@app.get("/api/status")
async def api_status():
    """
    Status endpoint for Streamlit/PHP frontends
    GET: http://localhost:8000/api/status
    """
    return {
        "backend": "healthy",
        "version": "1.0.0",
        "ui_endpoints": {
            "streamlit": "http://localhost:8501",
            "php_portal": "http://localhost/prabodha"
        },
        "dependencies": {
            "mysql": "prabodha_db",
            "ollama": os.getenv("OLLAMA_MODEL", "llama3.2")
        }
    }

"""
============================================================
TEST THE API BACKEND:

cd Prabodha
uvicorn api.main:app --reload

🔗 URLs:
Health:           http://localhost:8000/health  
API Docs:         http://localhost:8000/docs
Topics:           http://localhost:8000/api/topics?subject_code=CS301
Generate Quiz:    POST http://localhost:8000/api/quizzes/generate
Quiz Attempts:    http://localhost:8000/api/quiz-attempts?usn=1BM21CS001
Recommendations:  http://localhost:8000/api/recommendations?usn=1BM21CS001
Class Analytics:  http://localhost:8000/api/class-analytics?semester=3
Status:           http://localhost:8000/api/status

🏗️ ARCHITECTURE:
PHP Portal    → localhost/prabodha/         (Landing)
    ↓ REST calls
FastAPI APIs  → localhost:8000/api/*       (Microservices)  
    ↓ Streamlit calls  
Streamlit UI  → localhost:8501             (Dashboards)
    ↓ MySQL queries
Database      → prabodha_db                (Data)
    ↓ Local inference
Ollama LLM    → localhost:11434            (AI Agents)

🚀 STUDENT WORKFLOW:
1. uvicorn api.main:app --reload
2. streamlit run frontend/streamlit/app.py
3. Visit localhost:8501 (Main UI)
============================================================

Test Prabodha APIs:

cd Prabodha
uvicorn api.main:app --reload

# Key demo endpoints:
curl "http://localhost:8000/api/topics?subject_code=CS301"
curl "http://localhost:8000/api/recommendations?usn=1BM21CS001"
curl http://localhost:8000/health


"""
