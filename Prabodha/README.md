
# Prabodha - Adaptive Learning & Assessment System

**GenAI + Agentic AI Project for CSE Department**  
**Workshop Team:** [Your Team Names] | **MVP Demo:** 4 weeks

---

## 🎯 PROJECT OVERVIEW
**What it does:** AI generates personalized quizzes after topic study + recommends targeted resources based on student performance.

**Key Features:**
- ✅ Student: "I studied Arrays" → 5 MCQs generated → Score 70%
- ✅ AI detects: "Weak: Time Complexity" → Recommends 3 videos
- ✅ Progress dashboard: Strengths (Sorting) | Weaknesses (Graphs)
- ✅ Faculty: Class performance heatmap + reports

---

## 🚀 QUICK START (5 minutes)

```
# 1. Clone & Setup
git clone [your-repo-url] prabodha
cd prabodha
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
# http://localhost/prabodha/
```

**Live Demos:**
- **Streamlit:** http://localhost:8501
- **FastAPI Docs:** http://localhost:8000/docs  
- **PHP Portal:** http://localhost/prabodha/

---

## 📋 STUDENT REQUIREMENTS
See `docs/student-requirements-v1.0.md` → **YOUR exact deliverables + checklist**

**Demo Day Must-Haves:**
1. Student selects "Arrays" → 5 relevant MCQs generated instantly ✓
2. Student scores 60% → 3 targeted video recommendations ✓
3. Progress chart: Arrays=60% (Yellow) ✓
4. Faculty heatmap: "Recursion weak across 70%" ✓

---

## 🗂️ FOLDER STRUCTURE
```
prabodha/
├── docs/              # v0.9 specs + student guides
├── src/               # Agents + core logic
│   ├── agents/        # QuizGeneratorAgent, RecommenderAgent
│   └── prompts/       # Quiz generation prompts
├── api/               # FastAPI endpoints
├── frontend/          # Streamlit + PHP UIs
├── database/          # MySQL schema.sql (topics/resources)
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

# Quiz generation test
python -c "import ollama; print('QuizGen ✓')"

# Database (topics/resources)
python -c "import mysql.connector; print('LearningDB ✓')"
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
| 1 | Database + sample topics/resources | ☐ |
| 2 | Quiz generator + basic recommender | ☐ |
| 3 | Student dashboard + faculty reports | ☐ |
| 4 | Demo + GitHub repo | ☐ |

---

## 📞 SUPPORT
**Instructor:** Satya Prakash Nigam / GenForge Workshop  
**Discord/Slack:** #prabodha-team  
**Office Hours:** Workshop sessions

**Stuck?** Check `TROUBLESHOOTING.md` or ping instructor.

---

## 📈 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| Quiz Relevance | 90%+ topic alignment |
| Recommendation Accuracy | 85%+ relevant |
| Quiz Generation | <3 seconds |
| Student NPS | 8/10+ |

---

**Ready for Implementation! 🚀**  
**All commands tested on Windows 11 + XAMPP + Python 3.12**
