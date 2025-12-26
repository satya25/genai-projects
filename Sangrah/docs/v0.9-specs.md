# GenAI Project 4  
**Code Name:** Sangrah  
**Title:** Intelligent Data Consolidation System  

***

## Objective
Develop a Generative AI–enabled system to consolidate heterogeneous data 
from multiple formats into a unified, structured repository for analysis 
and reporting.  


- **Internal Use:** Backend consolidation for faculty, administrators, 
analysts, and system integrators.  


- **External Use (Future):** Controlled API layer to expose curated 
information to students and external stakeholders.

***

## Scope

- **Multi-format Ingestion:** Process CSV, Excel, PDF, DOCX, text files, 
ERP/LMS exports, cloud storage.  

- **Normalization:** Standardize into institutional schema with metadata 
enrichment.  

- **Error Handling:** AI-driven anomaly detection, correction suggestions, audit trails.  

- **Consolidated Output:** Unified dataset for integration with Samaya, Anvesha, Viveka projects.  

***

## Features
- **Users & Roles (RBAC):**  
  - **Data Analysts/Faculty:** Query consolidated data, view dashboards.  
  - **Administrators:** Manage ingestion, fix errors, audit trails.  
  - **System Integrators:** API access for downstream systems.  
  - **Students:** Future read-only API (no direct access).  

- **Data Sources & Ingestion:**  
  - **Batch:** CSV, Excel, PDF (OCR), DOCX, text files.  
  - **Real-time:** ERP/LMS APIs, database triggers.  
  - **Cloud:** OneDrive, Google Drive connectors.  
  - **Institutional:** Exam office, attendance systems.  

- **AI-Powered Normalization:**  
  - **Schema Mapper Agent:** Auto-detects column semantics (e.g., "RollNo" → student_id).  
  - **Anomaly Detector Agent:** Flags outliers, missing values, format errors.  
  - **Correction Agent:** Suggests fixes (date formats, ID standardization).  
  - Multilingual support (English + regional languages via LLM).  

- **Consolidated Repository:**  
  - **MySQL/PostgreSQL** central schema with partitioning.  
  - Metadata enrichment (source, timestamp, confidence score).  
  - Versioned datasets (v1.0, v1.1) with change tracking.  
  - REST APIs for project integration (Samaya, Anvesha, etc.).  

- **Monitoring Dashboard:**  
  - Real-time ingestion status (success/failure rates).  
  - Error trends, data quality scores, source contribution pie charts.  
  - Role-based views with drill-down capabilities.  

- **Agentic AI Workflows:**  
  - **Ingestion Agent:** File → format detection → OCR/parsing → validation.  
  - **Mapping Agent:** Schema inference → normalization → enrichment.  
  - **Quality Agent:** Anomaly detection → correction suggestions → audit.  
  - **Integration Agent:** API endpoints → downstream project feeds.  
  - **Tech Stack:** Ollama/LangChain (local <8GB RAM), Streamlit, MySQL.

---

## Non-Functional Requirements
- **Performance:** <30s per 10K row batch; <5s API response.  
- **Deployment:** Local XAMPP/MySQL; no GPU; Docker optional.  
- **Security:** AES-256 encryption, JWT RBAC, data masking, audit logs.  
- **Scalability:** 30K students (10 years), 1M+ rows/year.  
- **Reliability:** 99.9% ingestion success; automated retries.  
- **Compliance:** Institutional data policies, GDPR principles.

***

## Agent Architecture
```
+++
| LLM Core  | (Ollama - Schema Reasoning)
+++
   | 
   v
+++
| Ingestion| -> File detection -> OCR/Parser -> Validation
+++
   | 
   v
+++
| Tools    | (Tesseract OCR, Pandas, PDFMiner, MySQL)
+++
   | 
   v
+++
| Mapper   | -> Schema inference -> Normalization -> Enrichment
+++
   | 
   v
+++
| Quality  | -> Anomaly detection -> Correction suggestions -> Audit
+++
   | 
   v
+++
| Action   | -> Store in MySQL -> API feeds -> Notifications
+++
```

***

## Data Quality Metrics
| Metric | Target | Measurement |
|--------|--------|-------------|
| **Ingestion Success** | >99% | Files processed without fatal errors |
| **Schema Compliance** | >95% | Rows matching target schema |
| **Anomaly Detection** | >90% precision | Flagged issues requiring review |
| **Duplicate Rate** | <1% | After deduplication |
| **Processing Speed** | <30s/10K rows | End-to-end pipeline |

***

## Risks & Mitigations
| Risk | Impact | Mitigation |
|------|--------|------------|
| Schema mapping failures | High | Human override + learning from corrections |
| OCR errors in PDFs | High | Confidence scoring + manual review queue |
| Data privacy breaches | Critical | Encryption + RBAC + data masking |
| Performance bottlenecks | Medium | Database indexing + batch optimization |
| Integration failures | Medium | API contract testing + fallback modes |

---

## Deliverables
- **Streamlit prototype** with multi-format ingestion and dashboard.  
- Sample dataset collection (100+ files: CSV/Excel/PDF/DOCX mixes).  
- **Central MySQL schema** with sample consolidated data.  
- API documentation + integration guides for other projects.  
- Deployment scripts + data quality test suite.

***

## Evaluation Metrics
- **Ingestion Accuracy:** >99% successful file processing.  
- **Schema Compliance:** >95% rows normalized correctly.  
- **Processing Efficiency:** <30s per 10K rows on 8GB RAM.  
- **Data Quality:** <1% duplicates, >90% anomaly detection precision.  
- **Integration:** APIs consumed successfully by Samaya/Anvesha prototypes.

***

## Phase-wise Roadmap
| Phase | Duration | Key Features |
|-------|----------|--------------|
| **MVP (2 weeks)** | CSV/Excel/PDF ingestion + basic normalization | Core pipeline |
| **Phase I (4 weeks)** | Real-time APIs + cloud connectors + dashboards | Production ready |
| **Phase II (6 weeks)** | AI schema mapping + anomaly detection | Intelligent features |
| **Phase III (Future)** | Unstructured data + BI tool integration + student APIs | Full ecosystem |

## Timeline & Milestones
| Week | Deliverable | Team Tasks |
|------|-------------|------------|
| 1 | MySQL schema + basic ingestion | CSV/Excel pipeline |
| 2 | PDF/DOCX processing + Streamlit UI | OCR integration |
| 3 | AI agents + schema mapping | LLM normalization |
| 4 | APIs + integration tests | Samaya/Anvesha feeds |
| 5 | Monitoring dashboard + security | Quality metrics |
| 6 | Testing + admin demo | Performance validation |

***

## Faculty Feedback Template
**Project Priority Rating:** [ ] High [ ] Medium [ ] Low  

**Must-Have Features:**  
1. ______________________________  
2. ______________________________  

**Nice-to-Have Features:**  
1. ______________________________  
2. ______________________________  

**Data Source Concerns:** ______________________________  

**Integration Requirements:** ______________________________

***

**Version History**  
- **v0.7:** Initial requirements + phase roadmap  
- **v0.8:** Added agentic workflows, NFRs, data quality metrics  
- **v0.9:** Complete risks, timeline, integration specs, feedback template  

**Ready for CSE Faculty Review**  
**Date:** December 20, 2025  
**Prepared by:** [Satya Prakash Nigam] / GenForge Workshop Team

