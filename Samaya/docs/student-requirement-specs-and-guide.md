```markdown
# Samaya - Student Requirements Guide (v1.0)
**Code Name:** Samaya  
**Title:** Intelligent Timetable & Resource Management System  

---

## 🎯 WHAT YOU WILL BUILD (MVP + Full Version)

### **PHASE 1: MVP (4 Weeks) - CSE Department Only**
```
┌─────────────────────────────────────────────────────────────┐
│                    SAMAYA - BLOCK DIAGRAM                   │
│                                                             │
│  [Streamlit UI] ───────┐                                    │
│     (Timetable Gen,    │                                    │
│      Occupancy Dash)   │                                    │
│                        │                                    │
│                        ▼                                    │
│                   [FastAPI Backend]                         │
│                        │                                    │
│                        ▼                                    │
│  ┌─────────────────────┼─────────────────────┐              │
│  │   Planner Agent     │   Resolver Agent    │              │
│  │   (Generate TT)     │   (Fix Conflicts)   │              │
│  │                     │                     │              │
│  └──────────┬──────────┼──────────┬──────────┘              │
│             │           │          │                        │
│             ▼           ▼          ▼                        │
│        [MySQL DB]  [Ollama LLM]  [Excel Import]            │
│        (Courses,    (Scheduling  (Faculty/Rooms             │
│         Faculty,     Logic)       Data)                     │
│         Rooms)                                │              │
│                                                ▼            │
│                                    [PDF/ICS Export]         │
└─────────────────────────────────────────────────────────────┘
```

### **PHASE 2: Full Version (Add Later)**
- Institute-wide (all departments)
- IoT room sensors
- Google Calendar sync
- Mobile app notifications

---

## 📋 USE CASES BY MODULE

### **1. TIMETABLE GENERATION (Must-Have)**
```
HOD → "Generate Sem-3 timetable" → 
AI Planner: Analyzes faculty avail, room constraints → 
"Conflict: DS @ 2PM Lab1" → Resolver fixes → 
✓ Conflict-free timetable → PDF/ICS download
```
- Auto-generate department timetable
- Faculty/room/student group constraints
- Conflict detection + auto-resolution

### **2. PERSONAL TIMETABLE (Must-Have)**
```
Student/Faculty → Login → "My timetable" → 
Personal view: Mon-Fri schedule + Room numbers
"Download ICS" → Calendar sync ✓
```
- Individual timetable views
- PDF/ICS export
- Mobile-responsive display

### **3. OCCUPANCY DASHBOARD (Must-Have)**
```
Lab Staff → "Room occupancy today" → 
Heatmap: Lab1=Booked | Lab2=Free | Hall3=Free 2-4PM
"Book Lab2 3PM" → Auto-check conflicts → Confirmed
```
- Real-time room/lab availability
- Visual heatmaps/calendars
- Self-service booking

### **4. REUSE REQUESTS (Nice-to-Have)**
```
Faculty → "Swap my 2PM slot with Prof X" → 
AI negotiates → HOD approves → Updated for all
```

---

## 🛠️ YOUR DELIVERABLES - CHECKLIST

### **Week 1: SETUP + DATABASE**
- [ ] MySQL tables: `courses`, `faculty`, `rooms`, `labs`, `timetables`
- [ ] Sample data (50 courses, 30 faculty, 20 rooms/labs)
- [ ] Excel import working
- [ ] Git repo with README

### **Week 2: CORE SCHEDULING ENGINE**
- [ ] FastAPI: `/generate_timetable`, `/get_personal_tt`
- [ ] Planner Agent (Ollama: "Schedule Sem-3 with these constraints")
- [ ] Basic conflict detection (no double-booking)

### **Week 3: USER INTERFACES**
- [ ] Streamlit: HOD timetable generator + Personal TT view
- [ ] Occupancy dashboard with heatmaps
- [ ] PHP Portal: `localhost/samaya/` landing page

### **Week 4: POLISH + EXPORTS + DEMO**
- [ ] PDF/ICS export working
- [ ] Role-based views (HOD vs Student)
- [ ] Demo: "Sem-3 TT generation → Personal view → Room booking"
- [ ] GitHub repo + Video demo

---

## 🚀 QUICK START COMMANDS
```
# 1. Backend
uvicorn api.main:app --reload    # http://localhost:8000/docs

# 2. Frontend  
streamlit run frontend/streamlit/app.py  # http://localhost:8501

# 3. PHP Portal
# XAMPP → http://localhost/samaya/
```

---

## ✅ ACCEPTANCE CRITERIA (Demo Day)
1. **HOD clicks "Generate Sem-3 TT" → Conflict-free schedule in 10s**
2. **Student logs in → Sees personal timetable with room numbers**
3. **Occupancy dashboard shows Lab1=Red(Busy), Lab2=Green(Free)**
4. **"Download ICS" → Imports to Google Calendar correctly**
5. **Excel import → 50 courses parsed → Ready for scheduling**
6. **Clean GitHub repo + 2-min demo video**

---

## 📊 SUCCESS METRICS
| Metric | Target |
|--------|--------|
| Conflict-Free TTs | 100% |
| Generation Speed | <10 seconds (50 courses) |
| Room Utilization | >80% |
| Personal TT Downloads | 75% users Week 1 |
| Faculty NPS | 8/10+ |

---

**Ready for Student Implementation!**  
**MVP Demo: 4 weeks**  
**Prepared by:** GenForge Workshop Team
```

**Copy-paste into `genai-projects/Samaya/docs/student-requirements-v1.0.md`** - student-ready with clear MVP focus!

**Next project?** 🚀