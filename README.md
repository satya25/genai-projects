
# 🚀 BMSCE GenAI Workshop - 6 AI-Powered Academic Projects

**BMS College of Engineering** | **CSE Department** | **Value-Added Course**  
**Date:** Dec 2025 | **Duration:** 2 Days | **Students:** 30+  

## 🎓 6 PRODUCTION-READY AI APPLICATIONS (7-Minute Setup Each!)

| # | Project | Domain | Key Features | Live Demo |
|---|---------|--------|--------------|-----------|
| 1 | **Samaya** | Timetable | 35 rooms, AI scheduling, 92% utilization | [PHP](http://localhost/Samaya/web-ui/) |
| 2 | **Anvesha** | Backlogs | 62 students, 85% ML accuracy, heatmaps | [PHP](http://localhost/Anvesha/web-ui/) |
| 3 | **Viveka** | Evaluation | 82.5% AI grading, 78% plagiarism | [PHP](http://localhost/Viveka/web-ui/) |
| 4 | **Sangrah** | Pipeline | 150+ students, ETL 70%, quality checks | [PHP](http://localhost/Sangrah/web-ui/) |
| 5 | **Yojana** | Question Bank | 50+ questions, blueprint papers A/B/C | [PHP](http://localhost/Yojana/web-ui/) |
| 6 | **Prabodha** | Adaptive Learning | 80% quizzes, smart recommendations | [PHP](http://localhost/Prabodha/web-ui/) |

## ⚡ ONE-CLICK STUDENT SETUP (7 Minutes Per Project)

```
# PREREQUISITES (ONE-TIME)
# 1. XAMPP (Apache+MySQL) → https://apachefriends.org
# 2. Python 3.11 → https://python.org  
# 3. pip install uv

# PER PROJECT (Copy from SETUP-AND-DEMO.md)
cd Samaya           # or Anvesha, Viveka, etc.
mysql -u root -p samaya_db < test-data/samaya_test_data.sql
uv sync
# T1: uvicorn api.main:app --reload
# T2: streamlit run frontend/streamlit/app.py
```

## 📊 LIVE DASHBOARD PREVIEW

```
Samaya:     🏛️ Room pie charts | Block A: CSE301(Dr.Rao) 9AM
Anvesha:    📈 1BM21CS001: 78% CS301 risk | Heatmap CS301🔴
Viveka:     🤖 SUB001-Q1: 82.5% AI score | 78% plagiarism
Sangrah:    🗄️ 150 students | 4 quality issues detected
Yojana:     📄 CS301 Mid1: Sets A,B,C | Q_CS301_006(5m)
Prabodha:   🧠 1BM21CS001: 80% Arrays | Big O video rec.
```

## 🎯 STUDENT WORKFLOW

```
1. git clone → cd Samaya
2. Copy SETUP-AND-DEMO.md instructions (7 min)
3. PHP: http://localhost/Samaya/web-ui/ → Hero + Demo
4. Streamlit: http://localhost:8501 → Live charts!
5. FastAPI: http://localhost:8000/docs → Test APIs
6. PRESENT: "Watch AI generate timetables live!"
```

## 🛠️ TECH STACK (Production-Grade)

```
Backend:     FastAPI + SQLAlchemy + MySQL
Frontend:    Streamlit + Plotly + Bootstrap 5
PHP Portal:  BS5 + FontAwesome + Responsive
Data:        400+ realistic test records
Deployment:  XAMPP + uv (zero Docker!)
```

## 🚀 QUICK START (Instructor Demo)

```
# Terminal 1: Samaya backend
cd Samaya && uvicorn api.main:app --reload

# Terminal 2: Samaya frontend  
cd Samaya && streamlit run frontend/streamlit/app.py

# Browser: PHP portal → Streamlit dashboard → Charts!
http://localhost/Samaya/web-ui/ → Click "Streamlit Dashboard"
```

## 📱 STUDENT PORTAL NAVIGATION

```
🏠 Home:     http://localhost/Samaya/web-ui/
🔧 API Docs: http://localhost:8000/docs
📊 Dashboard:http://localhost:8501
🗄️  DB:      phpMyAdmin → samaya_db → 35 rooms loaded
```

## 🎓 WORKSHOP SCHEDULE

```
Day 1: Samaya + Anvesha (Hands-on setup + demo)
Day 2: Viveka + Sangrah + Yojana + Prabodha (Advanced)
Live Coding: Blueprint paper generation (Yojana)
Challenge: Fix 1 data quality issue (Sangrah)
```

## 🔗 ALL PORTALS (Post-Setup)

| PHP Landing | FastAPI | Streamlit | Test Data |
|-------------|---------|-----------|-----------|
| [Samaya](http://localhost/Samaya/web-ui/) | :8000 | :8501 | 35 rooms |
| [Anvesha](http://localhost/Anvesha/web-ui/) | :8001 | :8502 | 62 students |
| [Viveka](http://localhost/Viveka/web-ui/) | :8002 | :8503 | 50+ evals |
| [Sangrah](http://localhost/Sangrah/web-ui/) | :8003 | :8504 | 150+ students |
| [Yojana](http://localhost/Yojana/web-ui/) | :8004 | :8505 | 50+ questions |
| [Prabodha](http://localhost/Prabodha/web-ui/) | :8005 | :8506 | 80% quizzes |

## ✅ SUCCESS CRITERIA
```
☑️  PHP Hero banner loads (BS5 responsive)
☑️  Test data: "✅ LOADED SUCCESSFULLY!" 
☑️  FastAPI Swagger UI interactive
☑️  Streamlit charts render live data
☑️  Student can present in 5 minutes
```

## 📧 CONTACT & COPYRIGHT
**Independent AI Consultant**  
**Email:** spnigam25@yahoo.com  
**Client:** BMS College of Engineering CSE Department   

---

**© 2025 [Satya Prakash Nigam] - All Rights Reserved**  
**BMSCE GenAI Workshop Series | Custom Client Development**
