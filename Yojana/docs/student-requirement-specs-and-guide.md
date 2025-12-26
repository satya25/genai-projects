
# Yojana - Student Requirements Guide (v1.0)
**Code Name:** Yojana  
**Title:** Intelligent Question Paper Generation System  

---

## 🎯 WHAT YOU WILL BUILD (MVP + Full Version)

### **PHASE 1: MVP (4 Weeks) - CSE Question Papers**
```
┌─────────────────────────────────────────────────────────────┐
│                     YOJANA - BLOCK DIAGRAM                  │
│                                                             │
│  [Streamlit UI] ───────┐                                    │
│     (Blueprint Builder,│                                    │
│      Paper Preview)    │                                    │
│                        │                                    │
│                        ▼                                    │
│                   [FastAPI Backend]                         │
│                        │                                    │
│                        ▼                                    │
│  ┌─────────────────────┼─────────────────────┐              │
│  │   Parser Agent      │  Selector Agent     │              │
│  │   (Blueprint→Rules) │  (Pick Questions)   │              │
│  │                     │                     │              │
│  └──────────┬──────────┼──────────┬──────────┘              │
│             │           │          │                        │
│             ▼           ▼          ▼                        │
│        [MySQL QBank] [Ollama LLM] [Balancer Agent]         │
│        (1K Questions, (Question    (Difficulty Mix,        │
│         Tagged)        Selection)  No Repeats)              │
│                                                │            │
│                                                ▼            │
│                                    [Secure PDF Export]      │
└─────────────────────────────────────────────────────────────┘
```

### **PHASE 2: Full Version (Add Later)**
- Auto-tagging untagged questions
- Bloom's taxonomy alignment
- Institute-wide subjects
- Exam office integration

---

## 📋 USE CASES BY MODULE

### **1. BLUEPRINT BUILDER (Must-Have)**
```
Faculty → "DS Exam: SecA=5×2M, SecB=3×10M, 30%Easy/50%Med/20%Hard" → 
Parser Agent: "15 marks easy, 25 med, 10 hard from Arrays/Graphs" → ✓
```
- Drag-drop blueprint (marks/sections/difficulty)
- Constraint validation
- Preview before generation

### **2. PAPER GENERATION (Must-Have)**
```
"Generate Set A" → 18 questions selected → 
"Perfect: 30E/50M/20H, all topics covered" → PDF Download ✓
```
- Auto-select from question bank
- Difficulty + topic balance
- Unique papers per set

### **3. FACULTY PREVIEW (Must-Have)**
```
Preview → "Q1 Arrays Easy ✓ | Q7 Graphs Hard ✓" → 
"Regenerate Set B" → Different questions, same blueprint ✓
```
- Paper preview + regenerate
- Blueprint compliance check
- Download secure PDF

### **4. QUESTION BANK (Nice-to-Have)**
```
Admin → Upload 100 new DS questions → Auto-tag: "Arrays/Medium"
```

---

## 🛠️ YOUR DELIVERABLES - CHECKLIST

### **Week 1: SETUP + QUESTION BANK**
- [ ] MySQL QBank: `questions` (1K tagged: subject/topic/difficulty)
- [ ] Sample blueprints (DS, OS, DBMS exams)
- [ ] Basic blueprint parser working
- [ ] Git repo with README

### **Week 2: CORE GENERATION ENGINE**
- [ ] FastAPI: `/generate_paper`, `/validate_blueprint`
- [ ] Selector Agent (Ollama: "Pick 5 easy Arrays questions")
- [ ] Basic PDF generation

### **Week 3: FACULTY INTERFACE**
- [ ] Streamlit: Blueprint builder + Paper preview
- [ ] Multiple sets (A,B,C,D,E)
- [ ] PHP Portal: `localhost/yojana/` landing page

### **Week 4: SECURITY + POLISH + DEMO**
- [ ] Watermark + password PDF
- [ ] Blueprint compliance 100%
- [ ] Demo: "DS blueprint → 5 unique sets → Secure PDFs"
- [ ] GitHub repo + Video demo

---

## 🚀 QUICK START COMMANDS
```
# 1. Backend
uvicorn api.main:app --reload    # http://localhost:8000/docs

# 2. Frontend  
streamlit run frontend/streamlit/app.py  # http://localhost:8501

# 3. Test generation
curl -X POST http://localhost:8000/generate_paper -d '{"blueprint":"SecA:5x2M"}'

# 4. PHP Portal
# XAMPP → http://localhost/yojana/
```

---

## ✅ ACCEPTANCE CRITERIA (Demo Day)
1. **Faculty builds DS blueprint → Generates Set A ✓ (30E/50M/20H)**
2. **Regenerate Set B → 100% different questions, same blueprint**
3. **PDF downloads with watermark + password protection**
4. **Blueprint validation: "Perfect coverage" ✓**
5. **1K question bank → Any subject generates instantly**
6. **Clean GitHub repo + 2-min demo video**

---

## 📊 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| Blueprint Compliance | 100% |
| Paper Uniqueness | >95% different |
| Generation Speed | <15 seconds |
| Question Coverage | All topics represented |
| PDF Security | Password + Watermark |

---

**Ready for Student Implementation!**  
**MVP Demo: 4 weeks**  
**Prepared by:** GenForge Workshop Team
