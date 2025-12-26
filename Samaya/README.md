
# Samaya - Intelligent Timetable & Resource Management System

**GenAI + Agentic AI Project for CSE Department**  
**Workshop Team:** [Your Team Names] | **MVP Demo:** 4 weeks

---

## 🎯 PROJECT OVERVIEW
**What it does:** AI generates conflict-free timetables, personal schedules, and tracks room/lab occupancy for CSE department (300+ faculty, 5K+ students).

**Key Features:**
- ✅ Auto-generate department timetables (Sem-3, Sem-5, etc.)
- ✅ Personal timetable (PDF/ICS export for students/faculty)  
- ✅ Real-time room/lab occupancy dashboard
- ✅ Self-service room booking

---

## 🚀 QUICK START (5 minutes)

```
# 1. Clone & Setup
git clone [your-repo-url] samaya
cd samaya
python -m venv venv
# Windows:
venv\Scripts\activate
# Linux/Mac: 
source venv/bin/activate
pip install -r requirements.txt

# 2. Database (XAMPP MySQL)
mysql -u root < database/schema.sql

# 3. Start services
# Terminal 1: Backend APIs
uvicorn api.main:app --reload

# Terminal 2: Streamlit UI  
streamlit run frontend/streamlit/app.py

# 4. PHP Portal (XAMPP)
# http://localhost/samaya/
```

**Live Demos:**
- **Streamlit:** http://localhost:8501
- **FastAPI Docs:** http://localhost:8000/docs  
- **PHP Portal:** http://localhost/samaya/

---

## 📋 STUDENT REQUIREMENTS
See `docs/student-requirements-v1.0.md` → **YOUR exact deliverables + checklist**

**Demo Day Must-Haves:**
1. HOD generates Sem-3 timetable → Conflict-free ✓
2. Student downloads personal ICS → Google Calendar sync ✓
3. Lab occupancy shows Lab1=Red, Lab2=Green ✓

---

## 🗂️ FOLDER STRUCTURE
```
samaya/
├── docs/              # v0.9 specs + student guides
├── src/               # Agents + core logic
│   ├── agents/        # PlannerAgent, ResolverAgent
│   └── prompts/       # Reusable prompt templates
├── api/               # FastAPI endpoints
├── frontend/          # Streamlit + PHP UIs
├── database/          # MySQL schema.sql
├── requirements.txt   # pip install -r requirements.txt
└── .env              # Copy .env.example → .env
```

---

## 🔧 SETUP CHECKLIST
- [ ] Python 3.11+ installed
- [ ] XAMPP running (MySQL + Apache)
- [ ] Ollama running: `ollama pull llama3.2`
- [ ] `.env` configured (DB credentials)
- [ ] `pip install -r requirements.txt` ✓

---

## 🧪 TEST YOUR SETUP
```
# Backend APIs
curl http://localhost:8000/health

# Database connection
python -c "import mysql.connector; print('DB ✓')"

# Ollama LLM
curl http://localhost:11434/api/tags
```

---

## 📚 STUDENT DOCS
| Document | Purpose |
|----------|---------|
| `docs/v0.9-specs.md` | Faculty/HOD requirements |
| `docs/student-requirements-v1.0.md` | **YOUR checklist** |
| `docs/implementation-flow.md` | Build sequence |
| `docs/student-guide.md` | First 30-min setup |

---

## 🎓 WEEKLY MILESTONES
| Week | Deliverable | Status |
|------|-------------|--------|
| 1 | Database + sample data | ☐ |
| 2 | Timetable generation agent | ☐ |
| 3 | Streamlit UI + PHP portal | ☐ |
| 4 | Demo + GitHub repo | ☐ |

---

## 📞 SUPPORT
**Instructor:** Satya Prakash Nigam / GenForge Workshop  
**Discord/Slack:** #samaya-team  
**Office Hours:** Workshop sessions

**Stuck?** Check `TROUBLESHOOTING.md` or ping instructor.

---

## 📈 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| Conflict-Free TTs | 100% |
| Generation Speed | <10s |
| Room Utilization | >80% |
| Student NPS | 8/10+ |

---

**Ready for Implementation! 🚀**  
**All commands tested on Windows 11 + XAMPP + Python 3.12**
