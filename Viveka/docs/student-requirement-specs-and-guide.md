
# Viveka - Student Requirements Guide (v1.0)
**Code Name:** Viveka  
**Title:** Automated Evaluation of Continuous Internal Evaluation (CIE)  

---

## 🎯 WHAT YOU WILL BUILD (MVP + Full Version)

### **PHASE 1: MVP (4 Weeks) - CSE Department CIE**
```
┌─────────────────────────────────────────────────────────────┐
│                     VIVEKA - BLOCK DIAGRAM                  │
│                                                             │
│  [Streamlit UI] ───────┐                                    │
│     (Submit/Grade/     │                                    │
│      Review Dash)      │                                    │
│                        │                                    │
│                        ▼                                    │
│                   [FastAPI Backend]                         │
│                        │                                    │
│                        ▼                                    │
│  ┌─────────────────────┼─────────────────────┐              │
│  │   Evaluator Agent   │  Plagiarism Agent   │              │
│  │   (Score + Feedback)│  (Text/Code Check)  │              │
│  │                     │                     │              │
│  └──────────┬──────────┼──────────┬──────────┘              │
│             │           │          │                        │
│             ▼           ▼          ▼                        │
│        [MySQL DB]  [Ollama LLM]  [Code Parser]             │
│        (Submissions,  (Rubric     (AST Analysis,            │
│         Rubrics,       Matching)  OCR Images)               │
│         Scores)                                │            │
│                                                ▼            │
│                                    [Grade Reports + Feedback] │
└─────────────────────────────────────────────────────────────┘
```

### **PHASE 2: Full Version (Add Later)**
- Adaptive quiz difficulty
- Multi-language plagiarism
- Institute-wide deployment
- Faculty analytics dashboard

---

## 📋 USE CASES BY MODULE

### **1. STUDENT SUBMISSION (Must-Have)**
```
Student → Upload "Lab1_Dijkstra.py + Report.pdf" → 
Evaluator Agent: "Code: 85% | Report: 72% | Total: 78%" → 
Feedback: "Good BFS, fix edge cases in Dijkstra" ✓
```
- Text/code/image upload
- Instant AI evaluation + feedback
- Score + personalized comments

### **2. FACULTY REVIEW (Must-Have)**
```
Faculty → "Review Lab1 submissions" → 
Dashboard: Student | Score | Plagiarism | Feedback
Override: "Change code score 85→90" → Learning improves AI
```
- Review/override AI scores
- Rubric-based evaluation
- Bulk grade export

### **3. PLAGIARISM CHECK (Must-Have)**
```
Plagiarism Agent → Scans 50 submissions → 
"3 students: 82% code similarity → Flag for review"
```
- Text + code originality
- Similarity reports
- Configurable thresholds

### **4. HOD ANALYTICS (Nice-to-Have)**
```
HOD → "DS Lab1 performance" → 
"Class avg: 75% | 15% plagiarized | Top 10% scorers"
```

---

## 🛠️ YOUR DELIVERABLES - CHECKLIST

### **Week 1: SETUP + DATABASE**
- [ ] MySQL tables: `submissions`, `rubrics`, `scores`, `plagiarism_reports`
- [ ] Sample data (50 submissions: Python + Reports)
- [ ] Basic text evaluator working
- [ ] Git repo with README

### **Week 2: CORE EVALUATION ENGINE**
- [ ] FastAPI: `/submit`, `/evaluate`, `/plagiarism_check`
- [ ] Evaluator Agent (Ollama: "Score this code vs rubric")
- [ ] Basic TF-IDF text plagiarism

### **Week 3: USER INTERFACES**
- [ ] Streamlit: Student submit + Faculty review dashboard
- [ ] Code highlighting + feedback display
- [ ] PHP Portal: `localhost/viveka/` landing page

### **Week 4: PLAGIARISM + POLISH + DEMO**
- [ ] Code AST plagiarism detection
- [ ] Faculty override + learning loop
- [ ] Demo: "Submit code → AI grades → Faculty review"
- [ ] GitHub repo + Video demo

---

## 🚀 QUICK START COMMANDS
```
# 1. Backend
uvicorn api.main:app --reload    # http://localhost:8000/docs

# 2. Frontend  
streamlit run frontend/streamlit/app.py  # http://localhost:8501

# 3. Test submission
curl -X POST http://localhost:8000/submit -F "file=@lab1.py"

# 4. PHP Portal
# XAMPP → http://localhost/viveka/
```

---

## ✅ ACCEPTANCE CRITERIA (Demo Day)
1. **Student uploads Python code → AI scores 82% + specific feedback**
2. **Faculty reviews 10 submissions → Overrides 2 scores → AI learns**
3. **Plagiarism check flags 3/50 submissions with 85% similarity**
4. **Mixed submission (code+PDF) → Holistic evaluation ✓**
5. **Class performance dashboard loads <2 seconds**
6. **Clean GitHub repo + 2-min demo video**

---

## 📊 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| Scoring Agreement | >90% vs faculty |
| Plagiarism Precision | >95% |
| Evaluation Speed | <10s/submission |
| Feedback Quality | NPS 8/10+ |
| Dashboard Load | <2 seconds |

---

**Ready for Student Implementation!**  
**MVP Demo: 4 weeks**  
**Prepared by:** GenForge Workshop Team
 