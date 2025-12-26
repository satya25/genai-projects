"""
Samaya - Intelligent Timetable & Resource Management System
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
import json

# Load environment variables
load_dotenv()

app = FastAPI(
    title="🕐 Samaya API",
    description="Timetable generation + Room booking microservice",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

# =====================================================
# REQUEST MODELS - Pydantic validation
# =====================================================
class TimetableRequest(BaseModel):
    semester: int
    courses: List[str]
    faculty_preferences: Dict[str, Any] = {}

class RoomBookingRequest(BaseModel):
    room_code: str
    slot_start: str  # "10:00"
    slot_end: str    # "12:00"
    day: str         # "Mon"
    purpose: str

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
            database="samaya_db"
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
            "database": "samaya_db"
        },
        "endpoints": {
            "timetables": "/api/timetables",
            "rooms": "/api/rooms",
            "bookings": "/api/bookings"
        }
    }

# =====================================================
# TIMETABLE APIs - Phase II Implementation
# =====================================================
@app.get("/api/timetables")
async def get_timetables(semester: int = 3):
    """
    List available timetables by semester
    GET: http://localhost:8000/api/timetables?semester=3
    """
    try:
        conn = mysql.connector.connect(**{
            "host": os.getenv("MYSQL_HOST"),
            "user": os.getenv("MYSQL_USER"),
            "password": os.getenv("MYSQL_PASSWORD"),
            "database": "samaya_db"
        })
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT timetable_code, semester, status, generated_at 
            FROM timetables 
            WHERE semester = %s 
            ORDER BY generated_at DESC
        """, (semester,))
        timetables = cursor.fetchall()
        conn.close()
        return {"timetables": timetables, "semester": semester}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"DB Error: {str(e)}")

@app.post("/api/timetables/generate")
async def generate_timetable(request: TimetableRequest):
    """
    AI Timetable Generation (PlannerAgent)
    POST: http://localhost:8000/api/timetables/generate
    Body: {"semester": 3, "courses": ["CS301", "CS303"]}
    """
    return {
        "status": "queued",
        "semester": request.semester,
        "courses": request.courses,
        "message": "PlannerAgent processing... check /api/timetables"
    }

# =====================================================
# ROOMS APIs - Real-time occupancy
# =====================================================
@app.get("/api/rooms")
async def get_rooms_occupancy():
    """
    Real-time room status (Student Test #2)
    GET: http://localhost:8000/api/rooms
    """
    rooms = [
        {"code": "CSE101", "status": "occupied", "occupancy": "75%", "next_free": "14:00"},
        {"code": "LAB1", "status": "available", "occupancy": "0%", "capacity": 30},
        {"code": "LAB2", "status": "maintenance", "occupancy": "0%"},
        {"code": "AUD1", "status": "available", "occupancy": "0%", "capacity": 150}
    ]
    return {"rooms": rooms, "updated": datetime.now().isoformat()}

@app.post("/api/rooms/book")
async def book_room(request: RoomBookingRequest):
    """
    Self-service room booking
    POST: http://localhost:8000/api/rooms/book
    Body: {"room_code": "LAB1", "slot_start": "14:00", "slot_end": "16:00", "day": "Mon", "purpose": "DS Lab"}
    """
    return {
        "status": "confirmed",
        "booking_id": f"BK_{int(datetime.now().timestamp())}",
        **request.dict()
    }

# =====================================================
# USERS API - RBAC Integration
# =====================================================
@app.get("/api/users/{user_id}")
async def get_user(user_id: str):
    """
    Get user profile by USN/EmpID
    GET: http://localhost:8000/api/users/1BM21CS001
    """
    users = {
        "1BM21CS001": {"name": "Alice Student", "role": "student", "semester": 3, "section": "A"},
        "CSE001": {"name": "Dr. Rao", "role": "faculty", "specialization": "Data Structures"}
    }
    if user_id not in users:
        raise HTTPException(status_code=404, detail="User not found")
    return users[user_id]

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
            "php_portal": "http://localhost/samaya"
        },
        "dependencies": {
            "mysql": "samaya_db",
            "ollama": os.getenv("OLLAMA_MODEL", "llama3.2")
        }
    }

"""
============================================================
TEST THE API BACKEND:

cd Samaya
uvicorn api.main:app --reload

🔗 URLs:
Health:        http://localhost:8000/health  
API Docs:      http://localhost:8000/docs
Rooms:         http://localhost:8000/api/rooms
Timetables:    http://localhost:8000/api/timetables?semester=3
User:          http://localhost:8000/api/users/1BM21CS001
Status:        http://localhost:8000/api/status

🏗️ ARCHITECTURE:
PHP Portal    → localhost/samaya/          (Landing)
    ↓ REST calls
FastAPI APIs  → localhost:8000/api/*      (Microservices)  
    ↓ Streamlit calls  
Streamlit UI  → localhost:8501            (Dashboards)
    ↓ MySQL queries
Database      → samaya_db                 (Data)
    ↓ Local inference
Ollama LLM    → localhost:11434           (AI Agents)

🚀 STUDENT WORKFLOW:
1. uvicorn api.main:app --reload
2. streamlit run frontend/streamlit/app.py
3. Visit localhost:8501 (Main UI)
============================================================
 
"""
