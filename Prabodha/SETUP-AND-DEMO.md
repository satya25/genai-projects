
# 🚀 BMSCE GenAI Workshop - Project Prabodha SETUP & DEMO

## 📋 PREREQUISITES (5 minutes one-time setup)
```
# 1. Install XAMPP (PHP + Apache + MySQL)
https://www.apachefriends.org/download.html → Start Apache + MySQL

# 2. Install Python 3.11 + pip
https://www.python.org/downloads/ → Add to PATH

# 3. Install uv (fast Python package manager)
pip install uv

# 4. Git clone this repo
git clone https://github.com/satya25/genai-projects.git
cd genai-projects/prabodha
```

## 🎯 STEP-BY-STEP SETUP (7 MINUTES TOTAL)

### **STEP 1: PHP Landing Portal (2 minutes)**
```
# XAMPP Control Panel → Start Apache + MySQL
# Visit in browser:
http://localhost/prabodha/web-ui/
```
**✅ Expected:** Hero banner + "Live Demo" buttons + feature cards

### **STEP 2: MySQL Test Database (1 minute)**
```
# Open terminal/command prompt
mysql -u root -p

# Create & load database
CREATE DATABASE prabodha_db;
exit
mysql -u root -p prabodha_db < test-data/prabodha_test_data.sql
```
**✅ Expected:** `✅ Prabodha TEST DATA LOADED SUCCESSFULLY!`

### **STEP 3: Python FastAPI Backend (2 minutes)**
```
# Terminal 1 (in project folder)
cd prabodha
uv sync                    # Install FastAPI + dependencies (30s)
uvicorn api.main:app --reload  # Backend ready!
```
**✅ Expected:** Visit `http://localhost:8000/docs` → FastAPI Swagger UI

### **STEP 4: Streamlit Dashboard (1 minute)**
```
# Terminal 2 (same project folder)
streamlit run frontend/streamlit/app.py
```
**✅ Expected:** Visit `http://localhost:8501` → Live charts + data tables

## 📊 EXPECTED RESULTS (ALL WORKING!)
```
🌐 PHP Portal:           http://localhost/prabodha/web-ui/ ✓
🔧 FastAPI Backend:      http://localhost:8000/docs                   ✓  
📊 Streamlit Dashboard:  http://localhost:8501                       ✓
🗄️  MySQL Test Data:     anvesha_db loaded         ✓
```

## 🎓 STUDENT PRESENTATION DEMO (5 minutes)

```
1. SHOW PHP landing page → Click "Streamlit Dashboard"
2. LIVE DASHBOARD: Charts load instantly with test data
3. API testing: FastAPI docs → Test /rooms endpoint
4. Key metrics visible:
   - Samaya:     35 rooms | Block A 92% utilization
   - Anvesha:    62 students | 5 backlogs flagged
   - Viveka:     82.5% AI grading | 78% plagiarism
   - Sangrah:    150+ students | 70% pipeline
   - Yojana:     50+ questions | Sets A,B,C ready
   - Prabodha:   80% quiz scores | Smart recommendations
```

## 🔗 ALL 6 BMSCE GENAI PORTALS
```
[Samaya](http://localhost/Samaya/web-ui/)     → Timetable Automation
[Anvesha](http://localhost/Anvesha/web-ui/)   → Backlog Predictor
[Viveka](http://localhost/Viveka/web-ui/)     → AI Evaluation
[Sangrah](http://localhost/Sangrah/web-ui/)   → Data Pipeline
[Yojana](http://localhost/Yojana/web-ui/)     → Question Bank
[Prabodha](http://localhost/Prabodha/web-ui/) → Adaptive Learning
```

## 🔧 TROUBLESHOOTING
```
❌ "Access denied for user root" → XAMPP MySQL password = blank/empty
❌ "uv: command not found"      → pip install uv
❌ "No module named 'fastapi'"  → cd [PROJECT_NAME] && uv sync
❌ "Port 8501 already in use"   → streamlit run app.py --server.port 8502
❌ "MySQL server not running"   → XAMPP → Start MySQL
❌ PHP 404 error               → XAMPP Apache running? htdocs symlink?
```

## 🎯 PROJECT-SPECIFIC HIGHLIGHTS
```
Prabodha delivers:
- Backend: FastAPI + MySQL ([PROJECT_DB_SIZE] records)
- Frontend: Streamlit + Plotly charts  
- PHP: BS5 landing page + demo links
- Test Data: Production-grade sample loaded
- APIs: /metrics, /dashboard, /export endpoints
```

## 🚀 BMSCE GENAI WORKSHOP READY!
```
⏱️  Total Setup:     7 minutes
⏱️  Student Demo:    5 minutes  
👥  Students Needed: Laptop + Internet
📱  Mobile-friendly: PHP portals responsive
🔄  Restart anytime: uv sync → uvicorn → streamlit
```

**© 2025 BMS College of Engineering | GenAI Workshop Series**
 
 

 
