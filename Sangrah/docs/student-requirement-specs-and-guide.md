
# Sangrah - Student Requirements Guide (v1.0)
**Code Name:** Sangrah  
**Title:** Intelligent Data Consolidation System  

---

## 🎯 WHAT YOU WILL BUILD (MVP + Full Version)

### **PHASE 1: MVP (4 Weeks) - Core Data Pipeline**
```
┌─────────────────────────────────────────────────────────────┐
│                    SANGRAH - BLOCK DIAGRAM                  │
│                                                             │
│  [Streamlit UI] ───────┐                                    │
│     (Upload Files,     │                                    │
│      Quality Dash)     │                                    │
│                        │                                    │
│                        ▼                                    │
│                   [FastAPI Backend]                         │
│                        │                                    │
│                        ▼                                    │
│  ┌─────────────────────┼─────────────────────┐              │
│  │   Ingestion Agent   │   Mapper Agent      │              │
│  │   (CSV/Excel/PDF)   │   (Schema Normalize)│              │
│  │                     │                     │              │
│  └──────────┬──────────┼──────────┬──────────┘              │
│             │           │          │                        │
│             ▼           ▼          ▼                        │
│        [MySQL DB]  [Ollama LLM]  [Tesseract OCR]           │
│        (Unified     (Schema       (PDF → Text)              │
│         Schema)      Inference)                            │
│                                                │            │
│                                                ▼            │
│                                    [API Feeds → Other Apps] │
└─────────────────────────────────────────────────────────────┘
```

### **PHASE 2: Full Version (Add Later)**
- Real-time ERP/LMS APIs
- Cloud storage (Google Drive)
- Anomaly detection + auto-correction
- Student-facing APIs

---

## 📋 USE CASES BY MODULE

### **1. FILE UPLOAD & PROCESSING (Must-Have)**
```
Faculty → Upload "Sem-3_Results.xlsx" → 
Ingestion Agent: "Excel detected → 500 rows parsed" → 
Mapper Agent: "RollNo→student_id, Marks→score" → 
✓ 498/500 rows normalized → MySQL stored
```
- CSV/Excel/PDF batch upload
- Auto-format detection
- Schema normalization

### **2. QUALITY DASHBOARD (Must-Have)**
```
Admin → "Data Quality View" → 
Charts: 98% success | 2% errors (missing dates)  
"Review Errors" → Fix → Reprocess ✓
```
- Ingestion success rates
- Error trends + review queue
- Data quality scores

### **3. API INTEGRATION (Must-Have)**
```
Anvesha App → GET /api/backlogs/sem-3 → 
Sangrah returns normalized JSON → Anvesha processes
```
- REST APIs for other projects
- Unified student/course data
- Real-time query support

### **4. ADMIN CONTROLS (Nice-to-Have)**
```
Admin → "Re-run failed batch" → "Override schema mapping"
```

---

## 🛠️ YOUR DELIVERABLES - CHECKLIST

### **Week 1: SETUP + DATABASE**
- [ ] MySQL unified schema: `students`, `courses`, `results`, `metadata`
- [ ] Sample files (10 CSV, 5 Excel, 3 PDF results)
- [ ] Basic CSV parser working
- [ ] Git repo with README

### **Week 2: CORE INGESTION PIPELINE**
- [ ] FastAPI: `/upload_file`, `/get_consolidated_data`
- [ ] Excel + PDF (Tesseract OCR) processing
- [ ] Schema mapper (RollNo→student_id, etc.)

### **Week 3: DASHBOARD + QUALITY**
- [ ] Streamlit: File upload + Quality dashboard
- [ ] Error review + reprocessing
- [ ] PHP Portal: `localhost/sangrah/` landing page

### **Week 4: API + INTEGRATION + DEMO**
- [ ] REST APIs consumed by Anvesha/Samaya
- [ ] Performance: 10K rows <30s
- [ ] Demo: "Upload mixed files → Unified data → API call"
- [ ] GitHub repo + Video demo

---

## 🚀 QUICK START COMMANDS
```
# 1. Backend
uvicorn api.main:app --reload    # http://localhost:8000/docs

# 2. Frontend  
streamlit run frontend/streamlit/app.py  # http://localhost:8501

# 3. Test API
curl -X POST http://localhost:8000/upload_file -F "file=@results.xlsx"

# 4. PHP Portal
# XAMPP → http://localhost/sangrah/
```

---

## ✅ ACCEPTANCE CRITERIA (Demo Day)
1. **Upload mixed CSV/Excel/PDF → 95%+ rows normalized to MySQL**
2. **Quality dashboard shows: "98% success, 12 date errors"**
3. **Anvesha calls `/api/sem-3-results` → Gets clean JSON**
4. **Admin fixes 2 errors → Reprocess → 100% success**
5. **10K row Excel processes in <30 seconds**
6. **Clean GitHub repo + Integration demo video**

---

## 📊 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| File Success Rate | >99% |
| Schema Compliance | >95% rows |
| Processing Speed | <30s/10K rows |
| API Response | <5 seconds |
| Data Quality Score | >98% |

---

**Ready for Student Implementation!**  
**MVP Demo: 4 weeks**  
**Prepared by:** GenForge Workshop Team


