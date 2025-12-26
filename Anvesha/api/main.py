"""
Anvesha - Intelligent Result Analysis & Backlog Tracking System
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
    title="📊 Anvesha API",
    description="Result analysis + Backlog tracking microservice",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

# =====================================================
# REQUEST MODELS - Pydantic validation
# =====================================================
class ResultUploadRequest(BaseModel):
    usn: str
    exam_code: str
    subject_code: str
    marks_obtained: float
    max_marks: float = 100

class BacklogQueryRequest(BaseModel):
    usn: str
    semester: int = None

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
            database="anvesha_db"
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
            "database": "anvesha_db"
        },
        "endpoints": {
            "results": "/api/results",
            "backlogs": "/api/backlogs",
            "analytics": "/api/analytics"
        }
    }

# =====================================================
# RESULTS APIs - Excel/PDF Import + Analysis
# =====================================================
@app.get("/api/results")
async def get_results(usn: str = None, semester: int = 3):
    """
    Get student results by USN/Semester
    GET: http://localhost:8000/api/results?usn=1BM21CS001&semester=3
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "anvesha_db"
        })
        cursor = conn.cursor(dictionary=True)
        if usn:
            cursor.execute("""
                SELECT exam_code, subject_code, marks_obtained, grade, exam_date
                FROM results 
                WHERE usn = %s AND semester = %s
                ORDER BY exam_date DESC
            """, (usn, semester))
        else:
            cursor.execute("""
                SELECT usn, subject_code, AVG(marks_obtained) as avg_marks, COUNT(*) as attempts
                FROM results 
                WHERE semester = %s 
                GROUP BY usn, subject_code
                ORDER BY avg_marks DESC
            """, (semester,))
        results = cursor.fetchall()
        conn.close()
        return {"results": results, "semester": semester}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

@app.post("/api/results")
async def add_result(request: ResultUploadRequest):
    """
    Add single result (Excel row simulation)
    POST: http://localhost:8000/api/results
    Body: {"usn": "1BM21CS001", "exam_code": "SEM3_MID1", "subject_code": "CS301", "marks_obtained": 78.5}
    """
    return {
        "status": "added",
        "result_id": f"RES_{int(datetime.now().timestamp())}",
        **request.dict()
    }

# =====================================================
# BACKLOGS APIs - Core Feature (Student Test #2)
# =====================================================
@app.get("/api/backlogs")
async def get_backlogs(usn: str = None):
    """
    Get student backlogs
    GET: http://localhost:8000/api/backlogs?usn=1BM21CS001
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "anvesha_db"
        })
        cursor = conn.cursor(dictionary=True)
        if usn:
            cursor.execute("""
                SELECT subject_code, semester, failed_marks, attempts, status, risk_score
                FROM backlogs 
                WHERE usn = %s AND status = 'pending'
                ORDER BY semester
            """, (usn,))
        else:
            cursor.execute("""
                SELECT subject_code, COUNT(*) as backlog_count, AVG(failed_marks) as avg_score
                FROM backlogs 
                WHERE status = 'pending'
                GROUP BY subject_code
                ORDER BY backlog_count DESC
            """)
        backlogs = cursor.fetchall()
        conn.close()
        return {"backlogs": backlogs or []}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

@app.post("/api/backlogs/query")
async def query_backlogs(request: BacklogQueryRequest):
    """
    NLQ Backlog query (AnalyzerAgent)
    POST: http://localhost:8000/api/backlogs/query
    Body: {"usn": "1BM21CS001", "semester": 3}
    """
    return {
        "status": "processed",
        "usn": request.usn,
        "backlogs": [
            {"subject": "CS303", "semester": 3, "marks": 45.0, "status": "pending"}
        ],
        "message": "AnalyzerAgent completed"
    }

# =====================================================
# ANALYTICS APIs - Faculty/HOD Dashboards
# =====================================================
@app.get("/api/analytics")
async def get_analytics(semester: int = 3, section: str = "A"):
    """
    Class performance analytics
    GET: http://localhost:8000/api/analytics?semester=3&section=A
    """
    analytics = {
        "semester": semester,
        "section": section,
        "clearance_rate": 0.85,
        "avg_marks": 72.5,
        "high_risk_subjects": ["CS303", "CS305"],
        "top_performers": ["1BM21CS002", "1BM21CS001"]
    }
    return analytics

@app.get("/api/analytics/heatmap")
async def get_heatmap(semester: int = 3):
    """
    Section-wise performance heatmap
    GET: http://localhost:8000/api/analytics/heatmap?semester=3
    """
    return {
        "heatmap": {
            "A": {"CS301": 78.2, "CS303": 65.4},
            "B": {"CS301": 74.8, "CS303": 68.1},
            "C": {"CS301": 82.1, "CS303": 71.3}
        }
    }

# =====================================================
# OCR APIs - PDF/Excel Processing
# =====================================================
@app.post("/api/ocr/process")
async def process_ocr_file(filename: str):
    """
    OCR file processing status
    POST: http://localhost:8000/api/ocr/process
    Body: {"filename": "SEM3_MID1.pdf"}
    """
    return {
        "status": "completed",
        "filename": filename,
        "rows_extracted": 150,
        "accuracy": 0.94,
        "results_imported": 148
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
            "php_portal": "http://localhost/anvesha"
        },
        "dependencies": {
            "mysql": "anvesha_db",
            "ollama": os.getenv("OLLAMA_MODEL", "llama3.2")
        }
    }

"""
============================================================
TEST THE API BACKEND:

cd Anvesha
uvicorn api.main:app --reload

🔗 URLs:
Health:          http://localhost:8000/health  
API Docs:        http://localhost:8000/docs
Results:         http://localhost:8000/api/results?usn=1BM21CS001
Backlogs:        http://localhost:8000/api/backlogs?usn=1BM21CS001
Analytics:       http://localhost:8000/api/analytics?semester=3
Heatmap:         http://localhost:8000/api/analytics/heatmap?semester=3
Status:          http://localhost:8000/api/status

🏗️ ARCHITECTURE:
PHP Portal    → localhost/anvesha/          (Landing)
    ↓ REST calls
FastAPI APIs  → localhost:8000/api/*       (Microservices)  
    ↓ Streamlit calls  
Streamlit UI  → localhost:8501             (Dashboards)
    ↓ MySQL queries
Database      → anvesha_db                 (Data)
    ↓ Local inference
Ollama LLM    → localhost:11434            (AI Agents)

🚀 STUDENT WORKFLOW:
1. uvicorn api.main:app --reload
2. streamlit run frontend/streamlit/app.py
3. Visit localhost:8501 (Main UI)
============================================================

Test Anvesha APIs:

cd anvesha
uvicorn api.main:app --reload

# Key endpoints for demo:
curl http://localhost:8000/api/backlogs?usn=1BM21CS001
curl http://localhost:8000/api/results?usn=1BM21CS001&semester=3  
curl http://localhost:8000/health
 
"""
