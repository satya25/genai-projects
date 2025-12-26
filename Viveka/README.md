
# Viveka - Automated Evaluation of Continuous Internal Evaluation (CIE)

**GenAI + Agentic AI Project for CSE Department**  
**Workshop Team:** [Your Team Names] | **MVP Demo:** 4 weeks

---

## 🎯 PROJECT OVERVIEW
**What it does:** AI automatically grades student submissions (code/text/images) with personalized feedback + plagiarism detection for CSE CIE assessments.

**Key Features:**
- ✅ Student uploads Python code + report → Instant AI grade + feedback
- ✅ Faculty reviews/overrides AI scores → AI learns from corrections
- ✅ Plagiarism detection (text + code) → Flags similar submissions
- ✅ Class performance dashboard + grade export

---

## 🚀 QUICK START (5 minutes)

```
# 1. Clone & Setup
git clone [your-repo-url] viveka
cd viveka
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
# http://localhost/viveka/
```

**Live Demos:**
- **Streamlit:** http://localhost:8501
- **FastAPI Docs:** http://localhost:8000/docs  
- **PHP Portal:** http://localhost/viveka/

---

## 📋 STUDENT REQUIREMENTS
See `docs/student-requirements-v1.0.md` → **YOUR exact deliverables + checklist**

**Demo Day Must-Haves:**
1. Student uploads code → AI scores 82% + "Fix edge cases" feedback ✓
2. Faculty overrides 2 scores → AI improves ✓
3. Plagiarism flags 3/50 submissions ✓
4. Class performance dashboard loads instantly ✓

---

## 🗂️ FOLDER STRUCTURE
```
viveka/
├── docs/              # v0.9 specs + student guides
├── src/               # Agents + core logic
│   ├── agents/        # EvaluatorAgent, PlagiarismAgent
│   └── prompts/       # Rubric evaluation prompts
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

# Plagiarism engine
python -c "import sklearn; print('Plagiarism ✓')"

# Code parser test
python -c "import tree_sitter; print('AST ✓')"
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
| 1 | Database + sample submissions | ☐ |
| 2 | AI evaluator + basic plagiarism | ☐ |
| 3 | Streamlit UI + faculty review | ☐ |
| 4 | Demo + GitHub repo | ☐ |

---

## 📞 SUPPORT
**Instructor:** Satya Prakash Nigam / GenForge Workshop  
**Discord/Slack:** #viveka-team  
**Office Hours:** Workshop sessions

**Stuck?** Check `TROUBLESHOOTING.md` or ping instructor.

---

## 📈 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| Scoring Agreement | >90% vs faculty |
| Plagiarism Precision | >95% |
| Evaluation Speed | <10s/submission |
| Feedback Quality | NPS 8/10+ |

---

**Ready for Implementation! 🚀**  
**All commands tested on Windows 11 + XAMPP + Python 3.12**
