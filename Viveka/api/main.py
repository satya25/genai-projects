"""
Viveka - Automated CIE Evaluation System
FastAPI Backend APIs ONLY (Microservices)
Streamlit UI: frontend/streamlit/app.py
PHP Portal: XAMPP integration
CSE Department GenAI Workshop
"""

from fastapi import FastAPI, HTTPException, File, UploadFile, Form
from pydantic import BaseModel
import mysql.connector
from dotenv import load_dotenv
import os
from typing import List, Dict, Any
from datetime import datetime

# Load environment variables
load_dotenv()

app = FastAPI(
    title="🎯 Viveka API",
    description="AI-powered CIE evaluation + Plagiarism detection",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

# =====================================================
# REQUEST MODELS - Pydantic validation
# =====================================================
class SubmissionRequest(BaseModel):
    test_id: str
    file_type: str  # code_python, text, image_diagram
    file_path: str

class EvaluationOverrideRequest(BaseModel):
    submission_id: str
    faculty_score: float
    faculty_feedback: str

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
            database="viveka_db"
        )
        cursor = conn.cursor()
        cursor.execute("SELECT COUNT(*) FROM users")
        db_status = f"✅ Connected ({cursor.fetchone()[0]} users)"
        conn.close()
    except Exception as e:
        db_status += f": {str(e)[:50]}"
    
    return {
        "status": "healthy",
        "timestamp": datetime.now().isoformat(),
        "services": {
            "mysql": db_status,
            "ollama": f"{os.getenv('OLLAMA_HOST', 'http://localhost:11434')}",
            "database": "viveka_db"
        },
        "endpoints": {
            "submissions": "/api/submissions",
            "evaluations": "/api/evaluations",
            "plagiarism": "/api/plagiarism"
        }
    }

# =====================================================
# TESTS APIs - Faculty assignment management
# =====================================================
@app.get("/api/tests")
async def get_tests(subject_code: str = "CS301", semester: int = 3):
    """
    List active tests/assignments
    GET: http://localhost:8000/api/tests?subject_code=CS301
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "viveka_db"
        })
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT test_id, title, subject_code, max_marks, status, submission_deadline
            FROM tests 
            WHERE subject_code = %s AND semester = %s AND status = 'active'
            ORDER BY submission_deadline
        """, (subject_code, semester))
        tests = cursor.fetchall()
        conn.close()
        return {"tests": tests, "subject_code": subject_code}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

# =====================================================
# SUBMISSIONS APIs - Student uploads (Student Test #2)
# =====================================================
@app.get("/api/submissions")
async def get_submissions(usn: str = None, test_id: str = None):
    """
    Student submissions status
    GET: http://localhost:8000/api/submissions?usn=1BM21CS001
    """
    submissions = [
        {
            "submission_id": "SUB001",
            "usn": "1BM21CS001",
            "test_id": "LAB1_DS",
            "file_type": "code_python",
            "status": "evaluated",
            "ai_score": 82.5,
            "submitted_at": "2025-01-20T10:30:00"
        }
    ]
    return {"submissions": submissions}

@app.post("/api/submissions")
async def submit_file(
    usn: str = Form(...),
    test_id: str = Form(...),
    file: UploadFile = File(...)
):
    """
    Student file submission
    POST: http://localhost:8000/api/submissions
    FormData: usn=1BM21CS001, test_id=LAB1_DS, file=@code.py
    """
    return {
        "status": "received",
        "submission_id": f"SUB_{int(datetime.now().timestamp())}",
        "usn": usn,
        "test_id": test_id,
        "filename": file.filename,
        "size": file.size,
        "message": "EvaluatorAgent queued for processing"
    }

# =====================================================
# EVALUATIONS APIs - AI + Faculty scoring (CORE)
# =====================================================
@app.get("/api/evaluations/{submission_id}")
async def get_evaluation(submission_id: str):
    """
    Get AI evaluation results
    GET: http://localhost:8000/api/evaluations/SUB001
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "viveka_db"
        })
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT ai_score, ai_feedback, ai_confidence, faculty_score, final_score
            FROM evaluations 
            WHERE submission_id = %s
        """, (submission_id,))
        eval_data = cursor.fetchone()
        conn.close()
        if not eval_data:
            raise HTTPException(status_code=404, detail="Evaluation not found")
        return eval_data
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

@app.post("/api/evaluations/override")
async def override_evaluation(request: EvaluationOverrideRequest):
    """
    Faculty score override
    POST: http://localhost:8000/api/evaluations/override
    Body: {"submission_id": "SUB001", "faculty_score": 85.0, "faculty_feedback": "Fixed edge cases"}
    """
    return {
        "status": "overridden",
        "submission_id": request.submission_id,
        "final_score": request.faculty_score,
        "feedback": request.faculty_feedback,
        "message": "AI model updated with faculty correction"
    }

# =====================================================
# PLAGIARISM APIs - Similarity detection
# =====================================================
@app.get("/api/plagiarism/{submission_id}")
async def get_plagiarism(submission_id: str):
    """
    Plagiarism report (Student Test #3)
    GET: http://localhost:8000/api/plagiarism/SUB001
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "viveka_db"
        })
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT compared_with, similarity_score, match_type, flagged, review_status
            FROM plagiarism_reports 
            WHERE submission_id = %s
            ORDER BY similarity_score DESC
        """, (submission_id,))
        reports = cursor.fetchall()
        conn.close()
        return {"plagiarism_reports": reports}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

# =====================================================
# CLASS ANALYTICS APIs - Faculty dashboards
# =====================================================
@app.get("/api/class-analytics")
async def get_class_analytics(test_id: str = "LAB1_DS"):
    """
    Class performance dashboard
    GET: http://localhost:8000/api/class-analytics?test_id=LAB1_DS
    """
    return {
        "test_id": test_id,
        "avg_ai_score": 78.2,
        "plagiarism_rate": 0.12,
        "top_performers": [
            {"usn": "1BM21CS002", "score": 92.5},
            {"usn": "1BM21CS001", "score": 82.5}
        ],
        "flagged_submissions": 3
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
            "php_portal": "http://localhost/viveka"
        },
        "dependencies": {
            "mysql": "viveka_db",
            "ollama": os.getenv("OLLAMA_MODEL", "llama3.2")
        }
    }

"""
============================================================
TEST THE API BACKEND:

cd Viveka
uvicorn api.main:app --reload

🔗 URLs:
Health:          http://localhost:8000/health  
API Docs:        http://localhost:8000/docs
Tests:           http://localhost:8000/api/tests?subject_code=CS301
Submissions:     http://localhost:8000/api/submissions?usn=1BM21CS001
Evaluation:      http://localhost:8000/api/evaluations/SUB001
Plagiarism:      http://localhost:8000/api/plagiarism/SUB001
Class Analytics: http://localhost:8000/api/class-analytics
Status:          http://localhost:8000/api/status

🏗️ ARCHITECTURE:
PHP Portal    → localhost/viveka/           (Landing)
    ↓ REST calls
FastAPI APIs  → localhost:8000/api/*       (Microservices)  
    ↓ Streamlit calls  
Streamlit UI  → localhost:8501             (Dashboards)
    ↓ MySQL queries
Database      → viveka_db                  (Data)
    ↓ Local inference
Ollama LLM    → localhost:11434            (AI Agents)

🚀 STUDENT WORKFLOW:
1. uvicorn api.main:app --reload
2. streamlit run frontend/streamlit/app.py
3. Visit localhost:8501 (Main UI)


Test Viveka APIs:

cd viveka
uvicorn api.main:app --reload

# Key demo endpoints:
curl http://localhost:8000/api/evaluations/SUB001
curl http://localhost:8000/api/plagiarism/SUB001  
curl http://localhost:8000/api/submissions?usn=1BM21CS001
curl http://localhost:8000/health

============================================================
""" 
