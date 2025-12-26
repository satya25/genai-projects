# GenAI Project 1  
**Code Name:** Samaya  
**Title:** Intelligent Timetable & Resource Management System  

***

## Objective
Design and implement a Generative AI–powered system to automate timetable generation and manage resource occupancy across classrooms and labs, tailored for the CSE Department with scalability to the entire institute.

***

## Scope
- **Timetable Generation:** Automatically create department-wide timetables based on course schedules, faculty availability, and student groups.  
- **Personal Timetable (personalTT):** Provide individualized timetables for students and faculty, downloadable in multiple formats.  
- **Room Occupancy:** Track and visualize classroom usage in real time.  
- **Lab Occupancy:** Monitor lab schedules and availability.  
- **Lab & Lecture Hall Reuse Requests:** Enable faculty/students to request slots for reuse or exchange, with conflict resolution handled by the system.  

***

## Features
- **Role-Based Access Control (RBAC):** CRUD rights for Principal, Director, Management Staff, HOD, Faculty, Lab Staff, Office Staff, Students, and Admin.  
- **Data Inputs:**  
  - Web-based UI for manual entry.  
  - Bulk import from Excel sheets.  
  - MySQL DB integration.  
- **Data Exports:** CSV, JSON, TXT, PDF.  
- **Constraint Handling:**  
  - Configurable working hours (default 6:00 AM – 10:00 PM).  
  - Labs default to 2-hour slots.  
  - Faculty availability calendars (weekly).  
  - Visiting faculty / Professors of Practice (POP) with custom schedules.  
  - Guest Lectures (mostly one time activity) with custom schedules.
- **Agentic Workflows:** LLM-powered agents for autonomous scheduling:  
  - **Planner Agent:** Decomposes complex schedules (e.g., "Generate CSE sem-3 timetable respecting faculty preferences and lab constraints").  
  - **Resolver Agent:** Detects conflicts, reflects on alternatives, uses tools (Google Calendar API, MySQL queries) for resolution.  
  - **Multi-Agent Collaboration:** Faculty reuse requests routed to HOD approval agent with negotiation capabilities.  
  - **Tech Stack:** Ollama/LangChain (local deployment, <8GB RAM), Streamlit UI for agent interaction.
- **Conflict Detection & Resolution:** AI scheduling algorithms ensure no overlaps with reflection/self-critique loops.  
- **PersonalTT:** Exportable in PDF and ICS formats; responsive web interface (Bootstrap 5 recommended).  
- **Occupancy Dashboard:** Real-time visualization of room and lab usage (heatmaps, availability calendars).  
- **Notification System:** Alerts for lab/lecture hall reuse requests and approvals via email/SMS.

***

## Non-Functional Requirements
- **Performance:** <5s timetable generation for 300+ faculty; <1s occupancy queries.  
- **Deployment:** Local XAMPP/MySQL stack, no GPU required; Docker containers optional.  
- **Security:** Student data encryption (AES-256); RBAC via JWT tokens; audit logs.  
- **Usability:** Mobile-responsive (Bootstrap 5); WCAG 2.1 accessibility; multi-language support.  
- **Scalability:** Handle 5K+ students, 500+ faculty across multiple semesters.  
- **Reliability:** 99.5% uptime; automated backups; disaster recovery procedures.

***

## Agent Architecture
```
+++
| LLM Core  | (Reasoning Engine - Ollama/LangChain)
+++
   | 
   v
+++
| Planner  | -> Decomposes goals -> generates schedule plan
+++
   | 
   v
+++
| Tools    | (MySQL, Google Calendar API, Excel Parser)
+++
   | 
   v
+++
| Resolver | -> Conflict detection -> reflection -> replan
+++
   | 
   v
+++
| Action   | -> Update MySQL -> Send notifications
+++
```

***

## Risks & Mitigations
| Risk | Impact | Mitigation |
|------|--------|------------|
| LLM hallucinations in scheduling | High | Human-in-loop approval + rule-based fallback logic |
| Data import inconsistencies | Medium | CSV/Excel validation scripts + sample dataset tests |
| Scalability beyond CSE dept | Medium | Horizontal scaling via Docker + load testing |
| Faculty resistance to AI scheduling | Low | PersonalTT adoption incentives + training sessions |
| Integration failures (Calendar API) | Medium | Graceful degradation to manual mode |

***

## Deliverables
- Functional prototype with Streamlit UI for timetable generation and occupancy tracking.  
- Sample dataset (courses, faculty, rooms, labs) + synthetic test data for 5K students.  
- Documentation: System design (UML diagrams), API specs, usage guide, test cases.  
- Deployment scripts (Docker-compose, XAMPP setup).  
- Training materials for faculty/students.

***

## Evaluation Metrics
- **Accuracy:** 100% conflict-free timetables (unit test validation).  
- **Efficiency:** >80% room/lab utilization improvement vs. manual baseline.  
- **Scalability:** Stress-tested with 5K student synthetic data (<10s generation).  
- **User Satisfaction:** NPS >8/10 from 20 faculty/students survey.  
- **Adoption:** 75% personalTT downloads within first month.

---

## Phase I vs Phase II
- **Phase I (6 weeks):** CSE Department only (300+ faculty, thousands of students, dozens of labs/rooms).  
- **Phase II (Future):** Institute-wide; IoT sensor integration for real-time occupancy.

## Timeline & Milestones
| Week | Deliverable | Team Tasks |
|------|-------------|------------|
| 1 | Data model + MySQL schema | DB design, sample data generation |
| 2-3 | Core agents + Streamlit prototype | Agentic workflows, UI development |
| 4 | Testing + dashboards | Unit tests, integration tests, visualizations |
| 5 | Security + notifications | RBAC, email/SMS integration |
| 6 | Documentation + faculty demo | Final polish, training materials |

***

## Faculty Feedback Template
**Project Priority Rating:** [ ] High [ ] Medium [ ] Low  

**Must-Have Features:**  
1. ______________________________  
2. ______________________________  

**Nice-to-Have Features:**  
1. ______________________________  
2. ______________________________  

**Concerns/Risks:** ______________________________  

**Additional Requirements:** ______________________________

***

**Version History**  
- **v0.7:** Initial requirements  
- **v0.8:** Added agentic workflows, NFRs  
- **v0.9:** Complete risks, timeline, feedback template, metrics  

**Ready for CSE Faculty Review**  
**Date:** December 20, 2025  
**Prepared by:** [Satya Prakash Nigam] / GenForge Workshop Team