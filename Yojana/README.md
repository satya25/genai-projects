 
# Yojana - Intelligent Question Paper Generation System

**GenAI + Agentic AI Project for CSE Department**  
**Workshop Team:** [Your Team Names] | **MVP Demo:** 4 weeks

---

## 🎯 PROJECT OVERVIEW
**What it does:** AI generates exam question papers from faculty blueprints with perfect marks distribution, difficulty balance, and secure PDF export.

**Key Features:**
- ✅ Faculty: "SecA=5×2M, SecB=3×10M, 30%Easy" → Perfect paper generated
- ✅ 5 unique sets (A,B,C,D,E) with no question repeats
- ✅ Secure PDF with watermark + password protection
- ✅ 1K+ question bank across CSE subjects

---

## 🚀 QUICK START (5 minutes)

```bash
# 1. Clone & Setup
git clone [your-repo-url] yojana
cd yojana
python -m venv venv
# Windows:
venv\Scripts\activate
# Linux/Mac: 
source venv/bin/activate
pip install -r requirements.txt

# 2. Database (XAMPP MySQL) - Question Bank
mysql -u root < database/schema.sql

# 3. Start services
# Terminal 1: Backend APIs
uvicorn api.main:app --reload

# Terminal 2: Streamlit UI  
streamlit run frontend/streamlit/app.py

# 4. PHP Portal (XAMPP)
# http://localhost/yojana/
```

**Live Demos:**
- **Streamlit:** http://localhost:8501
- **FastAPI Docs:** http://localhost:8000/docs  
- **PHP Portal:** http://localhost/yojana/

---

## 📋 STUDENT REQUIREMENTS
See `docs/student-requirements-v1.0.md` → **YOUR exact deliverables + checklist**

**Demo Day Must-Haves:**
1. Faculty builds DS blueprint → Generates Set A ✓ (30E/50M/20H)
2. Regenerate Set B → 100% different questions ✓
3. PDF downloads with watermark + password ✓
4. Blueprint validation: "Perfect coverage" ✓

---

## 🗂️ FOLDER STRUCTURE
```
yojana/
├── docs/              # v0.9 specs + student guides
├── src/               # Agents + core logic
│   ├── agents/        # ParserAgent, SelectorAgent, BalancerAgent
│   └── prompts/       # Blueprint parsing prompts
├── api/               # FastAPI endpoints
├── frontend/          # Streamlit + PHP UIs
├── database/          # MySQL question bank schema.sql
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
```bash
# Backend APIs
curl http://localhost:8000/health

# PDF generation test
python -c "import reportlab; print('PDF ✓')"

# Question bank connection
python -c "import mysql.connector; print('QBank ✓')"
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
| 1 | Question bank + blueprint parser | ☐ |
| 2 | Question selector + PDF generation | ☐ |
| 3 | Blueprint builder UI + multiple sets | ☐ |
| 4 | Secure export + demo | ☐ |

---

## 📞 SUPPORT
**Instructor:** Satya Prakash Nigam / GenForge Workshop  
**Discord/Slack:** #yojana-team  
**Office Hours:** Workshop sessions

**Stuck?** Check `TROUBLESHOOTING.md` or ping instructor.

---

## 📈 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| Blueprint Compliance | 100% |
| Paper Uniqueness | >95% different |
| Generation Speed | <15 seconds |
| PDF Security | Password + Watermark |

---

**Ready for Implementation! 🚀**  
**All commands tested on Windows 11 + XAMPP + Python 3.12**
