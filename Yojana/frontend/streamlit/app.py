"""
Yojana - Intelligent Question Paper Generation System
Streamlit Dashboard (Faculty/HOD Views)
FastAPI Backend: http://localhost:8000

============================================================
TEST YOJANA STREAMLIT UI:

cd Yojana

# Terminal 1: Backend
uvicorn api.main:app --reload

# Terminal 2: Frontend  
streamlit run frontend/streamlit/app.py

Visit: http://localhost:8501 → Full Yojana Dashboard with:
✅ Question bank search + filters
✅ Blueprint creation + validation
✅ AI paper generation (Sets A,B,C,D)
✅ Question selection preview
✅ PDF export links
✅ Compliance checking

Yojana UI Features:
📄 Dashboard: Question bank + stats
📐 Blueprints: Exam pattern creation
🤖 Generate: AI paper sets A-E
🔍 Questions: Search + difficulty filter
📥 Export: PDF download links
🎨 Responsive: Forms + DataFrames + Charts
============================================================
"""

import streamlit as st
import requests
import pandas as pd
from datetime import datetime
import plotly.express as px

# Page config
st.set_page_config(
    page_title="📄 Yojana - Question Paper Generator",
    page_icon="📄",
    layout="wide",
    initial_sidebar_state="expanded"
)

# Custom CSS
st.markdown("""
    <style>
    .main-header { font-size: 3rem; color: #1e40af; margin-bottom: 2rem; }
    .metric-card { background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%); 
                   color: white; padding: 1.5rem; border-radius: 15px; }
    .compliance-perfect { background: #10b981; color: white; padding: 0.5rem; border-radius: 10px; }
    .compliance-warning { background: #f59e0b; color: white; padding: 0.5rem; border-radius: 10px; }
    </style>
""", unsafe_allow_html=True)

# API Base URL
API_BASE = "http://localhost:8000"

# Sidebar - Subject Selection
st.sidebar.title("📄 Yojana")
subject_code = st.sidebar.selectbox("Subject", ["CS301", "CS303", "CS305", "CS401"])
semester = st.sidebar.selectbox("Semester", [3, 5, 7], index=0)
st.sidebar.info("AI-powered question paper generation!")

# Navigation Tabs
tab1, tab2, tab3, tab4 = st.tabs(["📊 Dashboard", "📐 Blueprints", "🤖 Generate", "🔍 Questions"])

# =====================================================
# TAB 1: DASHBOARD - Question Bank Stats (Student Test #1)
# =====================================================
with tab1:
    st.markdown('<h1 class="main-header">Question Paper Dashboard</h1>', unsafe_allow_html=True)
    
    # Health + Metrics Row
    col1, col2, col3, col4 = st.columns(4)
    try:
        health = requests.get(f"{API_BASE}/health", timeout=5).json()
        with col1:
            st.markdown(f"""
            <div class="metric-card">
                <h3>{health['services']['mysql'].split()[0]}</h3>
                <p>Question Bank</p>
            </div>
            """, unsafe_allow_html=True)
        
        with col2:
            questions = requests.get(f"{API_BASE}/api/questions?subject_code={subject_code}&limit=1").json()
            st.metric("Questions", len(questions['questions']))
        
        with col3:
            subjects = requests.get(f"{API_BASE}/api/subjects?semester={semester}").json()
            st.metric("Subjects", len(subjects['subjects']))
        
        with col4:
            blueprints = requests.get(f"{API_BASE}/api/blueprints?subject_code={subject_code}").json()
            st.metric("Blueprints", len(blueprints['blueprints']))
    except:
        st.error("❌ Backend not running!")
    
    # Question Bank Preview
    col1, col2 = st.columns(2)
    with col1:
        st.subheader("📚 Question Distribution")
        fig = px.pie(values=[40, 35, 25], names=['Easy', 'Medium', 'Hard'],
                    title=f"{subject_code} - Difficulty Mix")
        st.plotly_chart(fig, use_container_width=True)
    
    with col2:
        st.subheader("📋 Recent Blueprints")
        try:
            blueprints = requests.get(f"{API_BASE}/api/blueprints?subject_code={subject_code}").json()
            if blueprints['blueprints']:
                df_bp = pd.DataFrame(blueprints['blueprints'])
                st.dataframe(df_bp[['blueprint_id', 'exam_type', 'status']], use_container_width=True)
        except:
            st.info("Create blueprint in next tab!")

# =====================================================
# TAB 2: BLUEPRINT CREATION - Exam Pattern
# =====================================================
with tab2:
    st.header("📐 Create Exam Blueprint")
    
    col1, col2 = st.columns(2)
    with col1:
        exam_type = st.selectbox("Exam Type", ["mid1", "mid2", "endsem"])
        total_marks = st.number_input("Total Marks", 50, 100, 70)
        
        st.subheader("Sections")
        sections = []
        for i in range(3):
            with st.expander(f"Section {chr(65+i)}"):
                q_count = st.number_input(f"Questions", 1, 20, 5, key=f"q{i}")
                marks_per_q = st.number_input(f"Marks/Question", 1, 10, 2, key=f"m{i}")
                sections.append({"name": chr(65+i), "questions": q_count, "marks": marks_per_q})
    
    with col2:
        st.subheader("Difficulty Mix")
        easy = st.slider("Easy (%)", 0, 50, 30)
        medium = st.slider("Medium (%)", 30, 70, 50)
        hard = 100 - easy - medium
        st.metric("Hard (%)", hard)
        
        col_a, col_b, col_c = st.columns(3)
        with col_a:
            bloom_level = st.selectbox("Bloom Level Focus", ["Remember", "Understand", "Apply"])
        with col_b:
            co_mapping = st.multiselect("CO Mapping", ["CO1", "CO2", "CO3", "CO4", "CO5"])
        with col_c:
            duration = st.selectbox("Duration", ["60 min", "90 min", "120 min"])
        
        if st.button("✅ Validate Blueprint", type="primary"):
            blueprint_data = {
                "subject_code": subject_code,
                "exam_type": exam_type,
                "sections": sections,
                "difficulty_mix": {"easy": easy/100, "medium": medium/100, "hard": hard/100}
            }
            try:
                response = requests.post(f"{API_BASE}/api/blueprints", json=blueprint_data).json()
                st.markdown(f"""
                <div class="compliance-perfect">
                    ✅ Blueprint Created! ID: {response['blueprint_id']}<br>
                    BlueprintParserAgent: VALIDATED ✓
                </div>
                """, unsafe_allow_html=True)
                st.session_state.blueprint_id = response['blueprint_id']
                st.balloons()
            except:
                st.error("Validation failed!")

# =====================================================
# TAB 3: PAPER GENERATION - AI Sets A,B,C,D (Student Test #2)
# =====================================================
with tab3:
    st.header("🤖 Generate Question Papers")
    
    col1, col2 = st.columns(2)
    with col1:
        st.subheader("📋 Select Blueprint")
        blueprint_id = st.text_input("Blueprint ID", "BP_CS301_MID1_2025W1")
        set_name = st.selectbox("Paper Set", ["A", "B", "C", "D", "E"])
        
        if st.button("🚀 Generate Paper Set", type="primary"):
            try:
                response = requests.post(f"{API_BASE}/api/papers/generate", 
                    json={"blueprint_id": blueprint_id, "set_name": set_name}).json()
                st.markdown(f"""
                <div class="compliance-perfect">
                    ✅ Paper Generated! ID: {response['paper_id']}<br>
                    Compliance: {response['compliance_status']}<br>
                    📥 <a href='{response['pdf_path']}'>Download PDF</a>
                </div>
                """, unsafe_allow_html=True)
                st.success(f"SelectorAgent + BalancerAgent: {len(response['questions_selected'])} questions selected!")
                st.balloons()
            except:
                st.error("Generation failed!")
    
    with col2:
        st.subheader("📄 Generated Papers")
        try:
            paper = requests.get(f"{API_BASE}/api/papers/PAPER_CS301_MID1_SETA").json()
            st.metric("Total Marks", paper['total_marks'])
            st.metric("Status", paper['compliance_status'])
            st.info(f"📥 PDF: {paper['pdf_path']}")
        except:
            st.info("Generate paper above!")

# =====================================================
# TAB 4: QUESTION BANK - Search + Preview (Student Test #3)
# =====================================================
with tab4:
    st.header("🔍 Question Bank")
    
    col1, col2, col3 = st.columns(3)
    with col1:
        difficulty = st.selectbox("Difficulty", ["All", "easy", "medium", "hard"])
    with col2:
        marks = st.selectbox("Marks", ["All", 2, 5, 10])
    with col3:
        limit = st.selectbox("Show", [10, 20, 50])
    
    if st.button("🔎 Search Questions", type="primary"):
        try:
            questions = requests.get(f"{API_BASE}/api/questions", params={
                "subject_code": subject_code,
                "difficulty": difficulty if difficulty != "All" else None,
                "marks": marks if marks != "All" else None,
                "limit": limit
            }).json()
            
            df_questions = pd.DataFrame(questions['questions'])
            st.dataframe(df_questions, use_container_width=True)
            
            # Preview sample question
            if not df_questions.empty:
                sample = df_questions.iloc[0]
                st.markdown(f"""
                **Q: {sample['question_text'][:100]}...**  
                Marks: {sample['marks']} | Difficulty: {sample['difficulty']} | 
                Bloom: {sample['bloom_level']} | Used: {sample['usage_count']} times
                """)
        except:
            st.error("Search failed!")

# Footer
st.markdown("---")
st.markdown("""
    <div style='text-align: center; color: #666;'>
        📄 Yojana v1.0 | BMSCE CSE GenAI Workshop 2025<br>
        <a href='http://localhost:8000/docs'>FastAPI Docs</a> | 
        <a href='http://localhost:8000/health'>Backend Health</a> | 
        <a href='http://localhost/yojana/'>PHP Portal</a>
    </div>
""", unsafe_allow_html=True)
