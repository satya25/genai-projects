 
# Anvesha - Intelligent Result Analysis & Backlog Tracking System

**GenAI + Agentic AI Project for CSE Department**  
**Workshop Team:** [Your Team Names] | **MVP Demo:** 4 weeks

---

## 🎯 PROJECT OVERVIEW
**What it does:** AI analyzes exam results, tracks student backlogs, and generates faculty insights for CSE department (5K+ students, 10+ semesters).

**Key Features:**
- ✅ Upload results (Excel/PDF) → Auto-parse backlogs
- ✅ Student: "My Sem-3 backlogs?" → Instant answer
- ✅ Faculty: Section-wise heatmap + risk alerts
- ✅ HOD: Department clearance trends + reports

---

## 🚀 QUICK START (5 minutes)

```
# 1. Clone & Setup
git clone [your-repo-url] anvesha
cd anvesha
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
# http://localhost/anvesha/
```

**Live Demos:**
- **Streamlit:** http://localhost:8501
- **FastAPI Docs:** http://localhost:8000/docs  
- **PHP Portal:** http://localhost/anvesha/

---

## 📋 STUDENT REQUIREMENTS
See `docs/student-requirements-v1.0.md` → **YOUR exact deliverables + checklist**

**Demo Day Must-Haves:**
1. Upload Excel results → Backlogs auto-populated ✓
2. Student asks "My backlogs?" → Correct list shown ✓
3. Faculty dashboard: Section heatmap + PDF export ✓

---

## 🗂️ FOLDER STRUCTURE
```
anvesha/
├── docs/              # v0.9 specs + student guides
├── src/               # Agents + core logic
│   ├── agents/        # AnalyzerAgent, QueryAgent
│   └── prompts/       # NLQ prompt templates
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

# OCR Test (PDF processing)
python -c "import pytesseract; print('OCR ✓')"

# Database connection
python -c "import mysql.connector; print('DB ✓')"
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
| 1 | Database + sample results | ☐ |
| 2 | OCR pipeline + backlog parser | ☐ |
| 3 | Streamlit UI + NLQ agent | ☐ |
| 4 | Demo + GitHub repo | ☐ |

---

## 📞 SUPPORT
**Instructor:** Satya Prakash Nigam / GenForge Workshop  
**Discord/Slack:** #anvesha-team  
**Office Hours:** Workshop sessions

**Stuck?** Check `TROUBLESHOOTING.md` or ping instructor.

---

## 📈 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| OCR Accuracy | 95%+ |
| NLQ Response | <2 seconds |
| Backlog Lookup | 100% accurate |
| Faculty NPS | 8/10+ |

---

**Ready for Implementation! 🚀**  
**All commands tested on Windows 11 + XAMPP + Python 3.12**
 