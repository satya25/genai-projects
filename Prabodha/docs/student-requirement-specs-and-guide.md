
# Prabodha - Student Requirements Guide (v1.0)
**Code Name:** Prabodha (Sanskrit: Enlightenment)  
**Title:** Adaptive Learning & Assessment System  

---

## 🎯 WHAT YOU WILL BUILD (MVP + Full Version)

### **PHASE 1: MVP (4 Weeks) - CSE Department Courses**
```
┌─────────────────────────────────────────────────────────────┐
│                 PRABODHA - BLOCK DIAGRAM                    │
│                                                             │
│  [Streamlit UI] ───────┐                                    │
│     (Student Dashboard, │                                    │
│      Quiz Interface)    │                                    │
│                        │                                    │
│                        ▼                                    │
│                   [FastAPI Backend]                         │
│                        │                                    │
│                        ▼                                    │
│  ┌─────────────────────┼─────────────────────┐              │
│  │   Quiz Generator    │   Recommender       │              │
│  │   Agent (Topic→     │   Agent (Perf→      │              │
│  │   Questions)        │   Resources)        │              │
│  └──────────┬──────────┼──────────┬──────────┘              │
│             │           │          │                        │
│             ▼           ▼          ▼                        │
│        [MySQL DB]  [Ollama LLM]  [Resource Bank]           │
│        (Students,    (Quiz Gen,  (PDFs, Videos,            │
│         Topics,      Reasoning)  Notes)                     │
│         Quizzes)                                │            │
│                                                ▼            │
│                                         [Progress Reports]  │
└─────────────────────────────────────────────────────────────┘
```

### **PHASE 2: Full Version (Add Later)**
- Dynamic difficulty adjustment
- Multi-language support
- Faculty analytics dashboard
- Mobile app integration

---

## 📋 USE CASES BY MODULE

### **1. STUDENT LEARNING PATH (Must-Have)**
```
Student → "I studied DSA Topic: Arrays" → 
Quiz Generated → Answer Quiz → Score 70% → 
"Weak: Time Complexity" → Recommended: 3 Videos + Notes
```
- Topic completion → Auto quiz generation
- Performance analysis → Weak area detection
- Personalized resource recommendations

### **2. STUDENT DASHBOARD (Must-Have)**
```
Login → Progress Chart → 
"Strengths: Sorting | Weaknesses: Graphs" → 
Next Quiz: Graph Algorithms (Medium Difficulty)
```
- Progress visualization (topics mastered)
- Recommended learning path
- Performance history

### **3. FACULTY REPORTS (Must-Have)**
```
Faculty → Select Course → Class Performance → 
"40% weak in Recursion" → Export PDF Report
```
- Class-wise performance analytics
- Topic difficulty heatmap
- Progress reports

### **4. ADMIN CONTENT (Nice-to-Have)**
```
Admin → Upload Topics + Resources → 
AI auto-tags difficulty, Bloom's level
```

---

## 🛠️ YOUR DELIVERABLES - CHECKLIST

### **Week 1: SETUP + DATABASE**
- [ ] MySQL tables: `students`, `topics`, `quizzes`, `resources`, `attempts`
- [ ] Sample data (5 DSA topics, 20 quizzes, 50 resources)
- [ ] `database/schema.sql` working
- [ ] Git repo with README

### **Week 2: CORE AI ENGINE**
- [ ] FastAPI: `/generate_quiz/{topic}`, `/recommend/{student_id}`
- [ ] Quiz Generator Agent (Ollama: "Generate 5 MCQs on Arrays")
- [ ] Basic Recommender (Rule-based: score <70% → videos)

### **Week 3: STUDENT INTERFACE**
- [ ] Streamlit: Login + Topic Selection + Quiz UI + Results
- [ ] Resource recommendation display
- [ ] PHP Portal: `localhost/prabodha/` landing page

### **Week 4: POLISH + FACULTY + DEMO**
- [ ] Faculty dashboard + PDF reports
- [ ] Progress tracking charts
- [ ] Demo script: "DSA Arrays → Quiz → Recommendations"
- [ ] GitHub repo + Video demo

---

## 🚀 QUICK START COMMANDS
```
# 1. Backend
uvicorn api.main:app --reload    # http://localhost:8000/docs

# 2. Frontend  
streamlit run frontend/streamlit/app.py  # http://localhost:8501

# 3. PHP Portal
# XAMPP → http://localhost/prabodha/
```

---

## ✅ ACCEPTANCE CRITERIA (Demo Day)
1. **Student selects "Arrays" → 5 relevant MCQs generated instantly**
2. **Student scores 60% → 3 targeted video recommendations shown**
3. **Progress chart shows Arrays: 60% (Yellow/Warning)**
4. **Faculty sees class heatmap: "Recursion weak across 70%"**
5. **PDF report downloadable with charts + recommendations**
6. **All UIs work + Clean GitHub repo**

---

## 📊 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| Quiz Relevance | 90%+ topic alignment |
| Quiz Generation | <3 seconds |
| Recommendation Accuracy | 85%+ relevant resources |
| Dashboard Load | <2 seconds |
| Student NPS | 8/10+ |

---

**Ready for Student Implementation!**  
**MVP Demo: 4 weeks**  
**Prepared by:** GenForge Workshop Team
 