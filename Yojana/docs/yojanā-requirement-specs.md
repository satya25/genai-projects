# GenAI Project 5  
**Code Name:** Yojanā  
**Title:** Intelligent Question Paper Generation System  

---

## Objective
Develop a Generative AI–enabled system to automatically generate question papers aligned with course outcomes, difficulty levels, and faculty-defined blueprints, ensuring fairness, diversity, and security.

---

## Scope
- **Question Bank Management:** AI-enriched repository categorized by subject, topic, difficulty, Bloom's taxonomy, and CO alignment.  
- **Paper Generation:** Autonomous assembly based on blueprint constraints (marks, sections, difficulty mix, topic coverage).  
- **Randomization:** Unique papers per batch/exam with anti-repetition safeguards.  
- **Secure Export:** Encrypted PDF/Word with watermarking and access controls.  
- **Integration:** Seamless linkage with Viveka (evaluation) and Anvesha (analytics).  

***

## Features
- **Faculty Blueprint Interface:**  
  - Drag-and-drop blueprint builder (Section A: 5×2M, B: 3×10M, etc.).  
  - **Constraints:** Marks distribution, difficulty mix (easy:30%, med:50%, hard:20%), topic coverage, Bloom's levels.  

- **Agentic Paper Generation:**  
  - **Blueprint Parser Agent:** Converts faculty blueprint → structured constraints.  
  - **Question Selector Agent:** Matches questions to constraints using semantic search + filtering.  
  - **Balancer Agent:** Ensures diversity, difficulty balance, no repetition.  
  - **Validator Agent:** Double-checks blueprint compliance before finalization.  

- **Randomization & Uniqueness:**  
  - Per-batch/exam paper variants (e.g., 5 unique Set A-E).  
  - **Anti-repetition:** Tracks question usage across semesters.  
  - Question shuffling within sections.  

- **Secure Export & Distribution:**  
  - PDF/Word generation with dynamic watermarks (faculty ID, timestamp).  
  - Password protection + expiration dates.  
  - Faculty-only download portal.  

- **Question Bank Enrichment:**  
  - **Auto-tagging Agent:** Analyzes untagged questions → infers topic/difficulty/Bloom's level.  
  - Supports manual overrides + faculty validation.  

- **Tech Stack:** Ollama/LangChain (local <8GB RAM), Streamlit UI, MySQL question bank.

---

## Non-Functional Requirements
- **Performance:** <15s paper generation; <2s blueprint validation.  
- **Deployment:** Local XAMPP/MySQL; no GPU; Docker optional.  
- **Security:** Paper encryption (AES-256), JWT RBAC, download audit trails.  
- **Scalability:** 50+ subjects, 10K+ questions, 100 papers/day.  
- **Accuracy:** 100% blueprint compliance; >95% auto-tagging precision.  

***

## Agent Architecture
```
+++
| LLM Core  | (Ollama - Blueprint Reasoning)
+++
   | 
   v
+++
| Parser   | -> Blueprint -> Structured constraints (marks, topics, difficulty)
+++
   | 
   v
+++
| Tools    | (MySQL QBank, Semantic search, Difficulty classifier)
+++
   | 
   v
+++
| Selector | -> Constraint matching -> Question retrieval -> Candidate pool
+++
   | 
   v
+++
| Balancer | -> Diversity check -> Repetition avoidance -> Final selection
+++
   | 
   v
+++
| Validator| -> Blueprint compliance -> Final approval
+++
   | 
   v
+++
| Action   | -> PDF generation -> Secure export -> Audit log
+++
```

***

## Risks & Mitigations
| Risk | Impact | Mitigation |
|------|--------|------------|
| Blueprint constraint violations | Critical | Multi-stage validation + faculty preview |
| Question bank quality issues | High | Auto-tagging + manual curation workflow |
| Paper leakage/security breach | Critical | Encryption + watermarking + access logs |
| Faculty resistance to automation | Medium | Preview/override controls + transparency |
| Bloom's level misclassification | Medium | Faculty validation samples + continuous learning |

***

## Deliverables
- **Streamlit prototype** with full blueprint→paper generation workflow.  
- **Sample question bank** (1K questions across 10 CSE subjects, tagged).  
- Blueprint templates + validation test suite.  
- Secure PDF export with watermarking demo.  
- Integration APIs for Viveka/Anvesha.  
- Faculty training materials.

***

## Evaluation Metrics
- **Blueprint Compliance:** 100% marks distribution, topic coverage accuracy.  
- **Diversity:** >95% unique papers across 100 generations.  
- **Auto-tagging Accuracy:** >95% agreement with faculty validation.  
- **Generation Speed:** <15s/paper on 8GB RAM.  
- **Security:** Zero unauthorized access in penetration tests.  

---

## Phase-wise Roadmap
| Phase | Duration | Key Features |
|-------|----------|--------------|
| **MVP (2 weeks)** | Basic blueprint parsing + question selection + PDF export | Core generation |
| **Phase I (4 weeks)** | Bloom's alignment + randomization + watermarking | Production ready |
| **Phase II (6 weeks)** | Auto-tagging + secure distribution + dashboards | Intelligent features |
| **Phase III (Future)** | Multi-department + predictive insights + exam office APIs | Full ecosystem |

## Timeline & Milestones
| Week | Deliverable | Team Tasks |
|------|-------------|------------|
| 1 | MySQL QBank + blueprint parser | Schema, sample data |
| 2 | Question selector + Streamlit UI | Core generation logic |
| 3 | Balancer + validator agents | Diversity, compliance |
| 4 | Secure export + auto-tagging | PDF generation, enrichment |
| 5 | Integration APIs + security | Viveka feeds, encryption |
| 6 | Testing + faculty demo | Validation suite, training |

***

## Faculty Feedback Template
**Project Priority Rating:** [ ] High [ ] Medium [ ] Low  

**Must-Have Blueprint Features:**  
1. ______________________________  
2. ______________________________  

**Nice-to-Have Features:**  
1. ______________________________  
2. ______________________________  

**Question Bank Concerns:** ______________________________  

**Security Requirements:** ______________________________

***

**Version History**  
- **v0.7:** Initial requirements + phase roadmap  
- **v0.8:** Added agentic workflows, NFRs, auto-tagging  
- **v0.9:** Complete risks, timeline, integration specs, feedback template  

**Ready for CSE Faculty Review**  
**Date:** December 20, 2025  
**Prepared by:** [Satya Prakash Nigam] / GenForge Workshop Team

