
# Sangrah - Intelligent Data Consolidation System

**GenAI + Agentic AI Project for CSE Department**  
**Workshop Team:** [Your Team Names] | **MVP Demo:** 4 weeks

---

## 🎯 PROJECT OVERVIEW
**What it does:** AI consolidates messy data from CSV/Excel/PDF into clean MySQL database that feeds other projects (Anvesha, Samaya, Viveka).

**Key Features:**
- ✅ Upload mixed files (CSV/Excel/PDF) → Auto-normalize to unified schema
- ✅ "RollNo" → student_id, "Marks" → score (AI schema mapping)
- ✅ Quality dashboard: 98% success, 2% errors to fix
- ✅ REST APIs for other projects to consume clean data

---

## 🚀 QUICK START (5 minutes)

```
# 1. Clone & Setup
git clone [your-repo-url] sangrah
cd sangrah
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
# http://localhost/sangrah/
```

**Live Demos:**
- **Streamlit:** http://localhost:8501
- **FastAPI Docs:** http://localhost:8000/docs  
- **PHP Portal:** http://localhost/sangrah/

---

## 📋 STUDENT REQUIREMENTS
See `docs/student-requirements-v1.0.md` → **YOUR exact deliverables + checklist**

**Demo Day Must-Haves:**
1. Upload mixed CSV/Excel/PDF → 95%+ rows normalized ✓
2. Quality dashboard: "98% success, 12 date errors" ✓
3. Anvesha calls API → Gets clean JSON data ✓
4. Fix 2 errors → Reprocess → 100% success ✓

---

## 🗂️ FOLDER STRUCTURE
```
sangrah/
├── docs/              # v0.9 specs + student guides
├── src/               # Agents + core logic
│   ├── agents/        # IngestionAgent, MapperAgent
│   └── prompts/       # Schema mapping prompts
├── api/               # FastAPI endpoints (for Anvesha/Samaya)
├── frontend/          # Streamlit + PHP UIs
├── database/          # Unified MySQL schema.sql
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

# File processing test
python -c "import pdfplumber, openpyxl; print('Files ✓')"

# Schema mapper test
python -c "import ollama; print('AI Mapping ✓')"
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
| 1 | Unified database + CSV parser | ☐ |
| 2 | Excel/PDF processing + schema mapping | ☐ |
| 3 | Quality dashboard + error fixing | ☐ |
| 4 | APIs + integration demo | ☐ |

---

## 📞 SUPPORT
**Instructor:** Satya Prakash Nigam / GenForge Workshop  
**Discord/Slack:** #sangrah-team  
**Office Hours:** Workshop sessions

**Stuck?** Check `TROUBLESHOOTING.md` or ping instructor.

---

## 📈 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| File Success Rate | >99% |
| Schema Compliance | >95% rows |
| Processing Speed | <30s/10K rows |
| API Response | <5 seconds |

---

**Ready for Implementation! 🚀**  
**All commands tested on Windows 11 + XAMPP + Python 3.12**
 