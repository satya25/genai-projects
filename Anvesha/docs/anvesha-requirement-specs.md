# GenAI Project 2  
**Code Name:** Anvesha  
**Title:** Intelligent Result Analysis & Backlog Tracking System  

***

## Objective
Develop a Generative AI–enabled system to analyze student results, track academic progress, and provide actionable insights into backlog clearance for the CSE Department, with scalability to the entire institute.

***

## Scope
- **Result Analysis:** Process exam results to identify performance trends across subjects, semesters, and cohorts.  
- **Paper Clearance Tracking:** Retrieve when a student cleared a specific paper or subject.  
- **Backlog Status:** Maintain up-to-date records of pending backlogs and their resolution status.  
- **Insights & Reports:** Generate dashboards and summaries for faculty, students, and administrators.  

***

## Features
- **Users & Roles (RBAC):**  
  - **Students:** View only their own backlog status and progress.  
  - **Faculty:** Access dashboards for assigned sections/subjects.  
  - **HODs/Management:** Department/cohort-level analytics.  
  - **Administrators:** Override rights with audit trails.  

- **Data Inputs:**  
  - Results from ERP, Excel sheets, PDFs (printed/handwritten).  
  - Incremental updates (subject/semester-wise); no legacy bulk import.  
  - **OCR Pipeline:** Tesseract (printed) + fine-tuned TrOCR/LLM (handwriting).  

- **Backlog Tracking:**  
  - Per-subject and per-semester clearance tracking.  
  - Multiple re-attempt handling (e.g., cleared in 3rd attempt).  
  - Configurable alerts for unresolved backlogs.  

- **Query Interface:**  
  - Structured filters + **natural language queries** via LLM agents.  
  - Speech-to-text (mp3 → text) for voice queries.  
  - Role-based query scoping.  
  - Batch analytics (e.g., "DS Sem-5 clearance rate?").  

- **Insights & Reports:**  
  - Student progress cards with predictive risk scores.  
  - Faculty workload vs. backlog correlation.  
  - Department performance trends (heatmaps, cohort comparisons).  
  - Exportable reports (PDF, Excel, CSV).  

- **Agentic AI Workflows:**  
  - **Analyzer Agent:** Processes results → extracts insights → generates recommendations.  
  - **Query Agent:** Handles NLQ → retrieves data → synthesizes responses.  
  - **Predictor Agent:** Forecasts backlog clearance probability using historical patterns.  
  - **Multi-Agent Collaboration:** Faculty queries → HOD review → student notifications.  
  - **Tech Stack:** Ollama/LangChain (local, <8GB RAM), Streamlit UI, MySQL backend.

***

## Non-Functional Requirements
- **Performance:** <2s query response; <10s batch analysis for 1K students.  
- **Deployment:** Local XAMPP/MySQL; no GPU; Docker optional.  
- **Security:** Student data encryption (AES-256); RBAC via JWT; GDPR-compliant audit logs.  
- **Usability:** Mobile-responsive dashboards; WCAG 2.1 accessibility.  
- **Scalability:** 10K+ students, 10+ year archives.  
- **Accuracy:** >95% OCR accuracy; <5% predictive error rate.

***

## Agent Architecture
```
+++
| LLM Core  | (Ollama - Reasoning Engine)
+++
   | 
   v
+++
| Analyzer | -> OCR -> Result parsing -> Trend extraction
+++
   | 
   v
+++
| Tools    | (MySQL, Tesseract, TrOCR, Speech-to-Text)
+++
   | 
   v
+++
| Query    | -> NLQ parsing -> Data retrieval -> Response synthesis
+++
   | 
   v
+++
| Predictor| -> Historical analysis -> Risk scoring -> Recommendations
+++
   | 
   v
+++
| Action   | -> Generate reports -> Send alerts -> Update dashboards
+++
```

***

## OCR Strategy (Phase I/II)
| Phase | Printed PDFs | Handwritten PDFs | Tech |
|-------|--------------|------------------|------|
| **Phase I** | Tesseract OCR | Manual entry | Free, local |
| **Phase II** | Tesseract OCR | Fine-tuned TrOCR + LLM | Local inference |

**Cost:** ₹0 (fine-tuned models run on institute hardware post-training).

***

## Risks & Mitigations
| Risk | Impact | Mitigation |
|------|--------|------------|
| OCR accuracy on poor handwriting | High | Human validation workflow + confidence scoring |
| LLM hallucinations in recommendations | High | Grounded generation (RAG) + faculty approval |
| Data privacy breaches | Critical | Encryption + role-based access + audit logs |
| Scalability for 10+ year archives | Medium | Database partitioning + incremental processing |
| Faculty adoption resistance | Medium | Interactive demos + personalized insights |

***

## Deliverables
- Functional Streamlit prototype with analysis dashboards and NLQ interface.  
- Sample dataset (5K students, 10 semesters) + synthetic test data.  
- OCR pipeline with Tesseract/TrOCR integration.  
- Documentation: System design (UML), API specs, usage guide, test cases.  
- Deployment scripts (XAMPP/Docker) + faculty training materials.

***

## Evaluation Metrics
- **Accuracy:** 95%+ OCR success; 100% correct backlog retrieval.  
- **Efficiency:** <2s NLQ response; <10s batch analysis (1K students).  
- **Predictive Value:** <5% error in backlog clearance predictions.  
- **Usability:** NPS >8/10 from faculty/student survey.  
- **Adoption:** 70% faculty dashboard usage within 1 month.

---

## Phase I vs Phase II
- **Phase I (6 weeks):** CSE Department; printed PDFs + manual handwriting entry.  
- **Phase II:** Institute-wide; 10+ year archives; full handwriting OCR.

## Timeline & Milestones
| Week | Deliverable | Team Tasks |
|------|-------------|------------|
| 1 | MySQL schema + sample data | DB design, synthetic data generation |
| 2 | OCR pipeline + basic analysis | Tesseract integration, result parsing |
| 3 | Agentic workflows + Streamlit UI | NLQ agent, dashboards |
| 4 | Predictive analytics + reports | ML models, visualization |
| 5 | Security + notifications | RBAC, alerts |
| 6 | Testing + faculty demo | Integration tests, training materials |

***

## Faculty Feedback Template
**Project Priority Rating:** [ ] High [ ] Medium [ ] Low  

**Must-Have Features:**  
1. ______________________________  
2. ______________________________  

**Nice-to-Have Features:**  
1. ______________________________  
2. ______________________________  

**OCR Concerns:** ______________________________  

**Privacy/Security Requirements:** ______________________________

***

**Version History**  
- **v0.7:** Initial requirements + OCR appendix  
- **v0.8:** Added agentic workflows, NFRs, OCR strategy  
- **v0.9:** Complete risks, timeline, metrics, feedback template  

**Ready for CSE Faculty Review**  
**Date:** December 20, 2025  
**Prepared by:** [Satya Prakash Nigam] / GenForge Workshop Team

