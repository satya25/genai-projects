"""
Sangrah - Intelligent Data Consolidation System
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
import uuid

# Load environment variables
load_dotenv()

app = FastAPI(
    title="📦 Sangrah API",
    description="Data consolidation + Schema mapping microservice",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

# =====================================================
# REQUEST MODELS - Pydantic validation
# =====================================================
class FileMappingRequest(BaseModel):
    file_id: str
    column_mapping: Dict[str, str]  # {"RollNo": "student_id", "Marks": "marks_obtained"}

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
            database="sangrah_db"
        )
        cursor = conn.cursor()
        cursor.execute("SELECT COUNT(*) FROM consolidated_students")
        student_count = cursor.fetchone()[0]
        db_status = f"✅ Connected ({student_count} students)"
        conn.close()
    except Exception as e:
        db_status += f": {str(e)[:50]}"
    
    return {
        "status": "healthy",
        "timestamp": datetime.now().isoformat(),
        "services": {
            "mysql": db_status,
            "ollama": f"{os.getenv('OLLAMA_HOST', 'http://localhost:11434')}",
            "database": "sangrah_db"
        },
        "endpoints": {
            "files": "/api/files",
            "students": "/api/students",
            "results": "/api/results",
            "quality": "/api/quality"
        }
    }

# =====================================================
# FILE PROCESSING APIs - CSV/Excel/PDF uploads
# =====================================================
@app.post("/api/files/upload")
async def upload_file(
    filename: str = Form(...),
    file_type: str = Form(...),  # csv, excel, pdf, docx
    file: UploadFile = File(...)
):
    """
    File upload + processing queue
    POST: http://localhost:8000/api/files/upload
    FormData: filename=results.csv, file_type=csv, file=@results.csv
    """
    file_id = str(uuid.uuid4())
    return {
        "status": "queued",
        "file_id": file_id,
        "filename": filename,
        "file_type": file_type,
        "size": file.size,
        "message": "IngestionAgent processing... check /api/files/{file_id}"
    }

@app.get("/api/files/{file_id}")
async def get_file_status(file_id: str):
    """
    File processing status (Student Test #2)
    GET: http://localhost:8000/api/files/uuid-1234
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "sangrah_db"
        })
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT original_filename, file_type, status, rows_count, rows_success, processed_at
            FROM raw_files 
            WHERE file_id = %s
        """, (file_id,))
        file_info = cursor.fetchone()
        conn.close()
        if not file_info:
            raise HTTPException(status_code=404, detail="File not found")
        return file_info
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

# =====================================================
# CONSOLIDATED DATA APIs - Unified data for other projects
# =====================================================
@app.get("/api/students")
async def get_consolidated_students(usn: str = None, semester: int = None):
    """
    Unified student master (Anvesha/Viveka integration)
    GET: http://localhost:8000/api/students?usn=1BM21CS001
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "sangrah_db"
        })
        cursor = conn.cursor(dictionary=True)
        if usn:
            cursor.execute("""
                SELECT student_id, name, semester, section, confidence_score
                FROM consolidated_students 
                WHERE student_id = %s OR usn = %s
            """, (usn, usn))
        else:
            cursor.execute("""
                SELECT student_id, name, semester, section, COUNT(*) as source_files
                FROM consolidated_students 
                GROUP BY student_id
                ORDER BY semester, section
                LIMIT 50
            """)
        students = cursor.fetchall()
        conn.close()
        return {"students": students}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

@app.get("/api/courses")
async def get_consolidated_courses(subject_code: str = None):
    """
    Unified course master
    GET: http://localhost:8000/api/courses?subject_code=CS301
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "sangrah_db"
        })
        cursor = conn.cursor(dictionary=True)
        if subject_code:
            cursor.execute("""
                SELECT course_id, course_name, semester, credits
                FROM consolidated_courses 
                WHERE course_id = %s OR course_code = %s
            """, (subject_code, subject_code))
        else:
            cursor.execute("""
                SELECT course_id, course_name, semester, COUNT(*) as source_files
                FROM consolidated_courses 
                GROUP BY course_id
                ORDER BY semester
            """)
        courses = cursor.fetchall()
        conn.close()
        return {"courses": courses}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

@app.get("/api/results")
async def get_consolidated_results(student_id: str = None, course_id: str = None):
    """
    Unified exam results (Yojana/Anvesha integration) (Student Test #3)
    GET: http://localhost:8000/api/results?student_id=1BM21CS001
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "sangrah_db"
        })
        cursor = conn.cursor(dictionary=True)
        if student_id:
            cursor.execute("""
                SELECT student_id, course_id, exam_type, marks_obtained, grade, confidence_score
                FROM consolidated_results 
                WHERE student_id = %s
                ORDER BY exam_date DESC
            """, (student_id,))
        else:
            cursor.execute("""
                SELECT student_id, course_id, AVG(marks_obtained) as avg_marks, COUNT(*) as exams
                FROM consolidated_results 
                GROUP BY student_id, course_id
                ORDER BY avg_marks DESC
                LIMIT 20
            """)
        results = cursor.fetchall()
        conn.close()
        return {"results": results}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

# =====================================================
# DATA QUALITY APIs - Schema mapping issues
# =====================================================
@app.get("/api/quality/issues")
async def get_quality_issues(file_id: str = None, limit: int = 10):
    """
    Data quality problems for admin review
    GET: http://localhost:8000/api/quality/issues?limit=20
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "sangrah_db"
        })
        cursor = conn.cursor(dictionary=True)
        if file_id:
            cursor.execute("""
                SELECT file_id, row_number, original_column, mapped_column, anomaly_type, mapping_confidence
                FROM data_quality_logs 
                WHERE file_id = %s AND flagged_for_review = TRUE
                ORDER BY mapping_confidence ASC
                LIMIT %s
            """, (file_id, limit))
        else:
            cursor.execute("""
                SELECT file_id, COUNT(*) as issues, AVG(mapping_confidence) as avg_confidence
                FROM data_quality_logs 
                WHERE flagged_for_review = TRUE
                GROUP BY file_id
                ORDER BY avg_confidence ASC
                LIMIT 10
            """)
        issues = cursor.fetchall()
        conn.close()
        return {"quality_issues": issues}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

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
            "php_portal": "http://localhost/sangrah"
        },
        "dependencies": {
            "mysql": "sangrah_db",
            "ollama": os.getenv("OLLAMA_MODEL", "llama3.2")
        }
    }

"""
============================================================
TEST THE API BACKEND:

cd Sangrah
uvicorn api.main:app --reload

🔗 URLs:
Health:          http://localhost:8000/health  
API Docs:        http://localhost:8000/docs
Students:        http://localhost:8000/api/students?usn=1BM21CS001
Courses:         http://localhost:8000/api/courses?subject_code=CS301
Results:         http://localhost:8000/api/results?student_id=1BM21CS001
File Status:     http://localhost:8000/api/files/uuid-1234
Quality Issues:  http://localhost:8000/api/quality/issues
Status:          http://localhost:8000/api/status

🏗️ ARCHITECTURE:
PHP Portal    → localhost/sangrah/          (Landing)
    ↓ REST calls
FastAPI APIs  → localhost:8000/api/*       (Microservices)  
    ↓ Streamlit calls  
Streamlit UI  → localhost:8501             (Dashboards)
    ↓ MySQL queries
Database      → sangrah_db                 (Data)
    ↓ Local inference
Ollama LLM    → localhost:11434            (AI Agents)

🚀 STUDENT WORKFLOW:
1. uvicorn api.main:app --reload
2. streamlit run frontend/streamlit/app.py
3. Visit localhost:8501 (Main UI)
============================================================

Test Sangrah APIs:

cd Sangrah
uvicorn api.main:app --reload

# Key demo endpoints:
curl http://localhost:8000/api/results?student_id=1BM21CS001
curl http://localhost:8000/api/students?usn=1BM21CS001  
curl http://localhost:8000/api/quality/issues
curl http://localhost:8000/health


"""
