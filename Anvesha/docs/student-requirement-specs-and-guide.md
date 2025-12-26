
# Anvesha - Student Requirements Guide (v1.0)
**Code Name:** Anvesha  
**Title:** Intelligent Result Analysis & Backlog Tracking System  

---

## 🎯 WHAT YOU WILL BUILD (MVP + Full Version)

### **PHASE 1: MVP (4 Weeks) - CSE Department Only**
```
┌─────────────────────────────────────────────────────────────┐
│                   ANVESHA - BLOCK DIAGRAM                   │
│                                                             │
│  [Streamlit UI] ───────┐                                    │
│     (Dashboards,       │                                    │
│      NLQ Chat)         │                                    │
│                        │                                    │
│                        ▼                                    │
│                   [FastAPI Backend]                         │
│                        │                                    │
│                        ▼                                    │
│  ┌─────────────────────┼─────────────────────┐              │
│  │   Analyzer Agent    │   Query Agent       │              │
│  │   (OCR + Trends)    │   (NLQ → SQL)       │              │
│  │                     │                     │              │
│  └──────────┬──────────┼──────────┬──────────┘              │
│             │           │          │                        │
│             ▼           ▼          ▼                        │
│        [MySQL DB]  [Ollama LLM]  [Tesseract OCR]           │
│        (Results,    (Reasoning)  (PDF → Text)              │
│         Backlogs)                              │            │
│                                                ▼            │
│                                         [PDF Reports]       │
└─────────────────────────────────────────────────────────────┘
```

### **PHASE 2: Full Version (Add Later)**
- Handwriting OCR (TrOCR)
- Predictive backlog clearance
- Institute-wide (10K students)
- Mobile app

---

## 📋 USE CASES BY MODULE

### **1. STUDENT PORTAL (Must-Have)**
```
Student Login → "Show my backlogs" → 
List: Subject | Sem | Attempts | Status | Next Exam Date
"Generate progress report" → PDF Download
```
- View personal backlogs only
- Check paper clearance history  
- Download progress card

### **2. FACULTY DASHBOARD (Must-Have)**
```
Faculty Login → Select Section → 
Dashboard: Backlog Heatmap | Top Failing Subjects | Alerts
NLQ: "Sem-5 DS clearance rate?" → Answer + Chart
```
- Section-wise backlog trends
- Student risk scores
- Export class reports

### **3. HOD ANALYTICS (Must-Have)**
```
HOD Login → Department View → 
Charts: Cohort Comparison | Subject Trends | Clearance Rates
Batch Query: "Show all Sem-3 backlogs" → Table + Export
```
- Department performance
- Compare batches/years
- Generate official reports

### **4. ADMIN PANEL (Nice-to-Have)**
```
Admin → Upload Results (Excel/PDF) → OCR → Auto-Process
View Audit Logs → Manage Users
```

---

## 🛠️ YOUR DELIVERABLES - CHECKLIST

### **Week 1: SETUP + DATABASE**
- [ ] MySQL tables: `students`, `results`, `backlogs`
- [ ] Sample data (100 students, 3 semesters)
- [ ] `database/schema.sql` working
- [ ] Git repo with README

### **Week 2: CORE ENGINE**
- [ ] FastAPI: `/upload_results`, `/query_backlogs`
- [ ] Tesseract OCR for printed PDFs
- [ ] Basic Analyzer Agent (parse Excel → DB)

### **Week 3: USER INTERFACES**
- [ ] Streamlit: Login + 3 Dashboards (Student/Faculty/HOD)
- [ ] NLQ Chat: "My backlogs?" → SQL query → Answer
- [ ] PHP Portal: `localhost/anvesha/` landing page

### **Week 4: POLISH + DEMO**
- [ ] PDF Report generation
- [ ] Role-based access (simple login)
- [ ] Faculty demo script
- [ ] GitHub repo + Video demo

---

## 🚀 QUICK START COMMANDS
```
# 1. Backend
uvicorn api.main:app --reload    # http://localhost:8000/docs

# 2. Frontend  
streamlit run frontend/streamlit/app.py  # http://localhost:8501

# 3. PHP Portal
# XAMPP → http://localhost/anvesha/
```

---

## ✅ ACCEPTANCE CRITERIA (Demo Day)
1. **Upload Excel results → Auto-parse → Backlogs populated**
2. **Student asks "My Sem-3 backlogs?" → Correct list shown**
3. **Faculty sees section heatmap → Can export PDF**
4. **HOD asks "DS clearance rate?" → Chart + Number**
5. **All 3 UIs work + Role-based views**
6. **GitHub repo with clean code + Video demo**

---

## 📊 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| OCR Accuracy | 95%+ printed PDFs |
| NLQ Response | <2 seconds |
| Backlog Lookup | 100% accurate |
| Dashboard Load | <3 seconds |
| Faculty NPS | 8/10+ |

---

**Ready for Student Implementation!**  
**MVP Demo: 4 weeks**  
**Prepared by:** GenForge Workshop Team 