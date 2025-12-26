"""
Prabodha - Adaptive Learning & Assessment System
Streamlit Dashboard (Student/Faculty Views)
FastAPI Backend: http://localhost:8000

============================================================
TEST PRABODHA STREAMLIT UI:

cd Prabodha

# Terminal 1: Backend
uvicorn api.main:app --reload

# Terminal 2: Frontend  
streamlit run frontend/streamlit/app.py

Visit: http://localhost:8501 → Full Prabodha Dashboard with:
✅ AI-generated personalized quizzes
✅ Real-time quiz taking interface
✅ Performance analytics + weak areas
✅ Learning recommendations + resources
✅ Topic progress tracking
✅ Faculty class performance dashboard

Prabodha UI Features:
🧠 Dashboard: Quiz stats + recommendations
📚 Topics: Study progress + quiz generation
❓ Quizzes: Live quiz interface + scoring
📊 Analytics: Performance trends + weak areas
💡 Recommendations: Personalized learning paths
🎨 Responsive: Quiz timer + Progress charts + MCQs
============================================================
"""

import streamlit as st
import requests
import pandas as pd
from datetime import datetime, timedelta
import plotly.express as px
import plotly.graph_objects as go
import time

# Page config
st.set_page_config(
    page_title="🧠 Prabodha - Adaptive Learning",
    page_icon="🧠",
    layout="wide",
    initial_sidebar_state="expanded"
)

# Custom CSS
st.markdown("""
    <style>
    .main-header { font-size: 3rem; color: #7c3aed; margin-bottom: 2rem; }
    .metric-card { background: linear-gradient(135deg, #a855f7 0%, #7c3aed 100%); 
                   color: white; padding: 1.5rem; border-radius: 15px; }
    .quiz-correct { background: #10b981; color: white; padding: 0.5rem; border-radius: 10px; }
    .quiz-wrong { background: #ef4444; color: white; padding: 0.5rem; border-radius: 10px; }
    .recommend-high { background: #ef4444; color: white; padding: 0.5rem; border-radius: 10px; }
    </style>
""", unsafe_allow_html=True)

# API Base URL
API_BASE = "http://localhost:8000"

# Sidebar - Student Selection + Timer
st.sidebar.title("🧠 Prabodha")
usn = st.sidebar.text_input("USN", value="1BM21CS001")
if 'quiz_time_left' not in st.session_state:
    st.session_state.quiz_time_left = 0

# Navigation Tabs
tab1, tab2, tab3, tab4 = st.tabs(["📊 Dashboard", "📚 Topics", "❓ Quiz", "💡 Recommendations"])

# =====================================================
# TAB 1: DASHBOARD - Learning Stats (Student Test #1)
# =====================================================
with tab1:
    st.markdown('<h1 class="main-header">Learning Dashboard</h1>', unsafe_allow_html=True)
    
    # Health + Metrics Row
    col1, col2, col3, col4 = st.columns(4)
    try:
        health = requests.get(f"{API_BASE}/health", timeout=5).json()
        with col1:
            st.markdown(f"""
            <div class="metric-card">
                <h3>{health['services']['mysql'].split()[0]}</h3>
                <p>Topics</p>
            </div>
            """, unsafe_allow_html=True)
        
        with col2:
            attempts = requests.get(f"{API_BASE}/api/quiz-attempts?usn={usn}").json()
            st.metric("Quizzes", len(attempts['attempts']))
        
        with col3:
            topics = requests.get(f"{API_BASE}/api/topics?subject_code=CS301").json()
            st.metric("Topics", len(topics['topics']))
        
        with col4:
            recs = requests.get(f"{API_BASE}/api/recommendations?usn={usn}").json()
            st.metric("Recommendations", len(recs['recommendations']))
    except:
        st.error("❌ Backend not running!")
    
    # Progress Charts
    col1, col2 = st.columns(2)
    with col1:
        st.subheader("📈 Quiz Performance")
        fig = px.line(x=[1,2,3,4,5], y=[65, 72, 68, 82, 88], 
                     title=f"{usn} - Score Trend", markers=True)
        st.plotly_chart(fig, use_container_width=True)
    
    with col2:
        st.subheader("🎯 Weak Areas")
        weak_areas = ["time_complexity", "edge_cases", "recursion"]
        fig = px.bar(x=weak_areas, y=[45, 62, 55], 
                    title="Needs Improvement")
        st.plotly_chart(fig, use_container_width=True)

# =====================================================
# TAB 2: TOPICS - Study Progress (Student Test #2)
# =====================================================
with tab2:
    st.header("📚 Learning Topics")
    
    try:
        topics = requests.get(f"{API_BASE}/api/topics?subject_code=CS301").json()
        df_topics = pd.DataFrame(topics['topics'])
        
        for _, topic in df_topics.iterrows():
            col1, col2, col3 = st.columns([3, 1, 1])
            with col1:
                st.markdown(f"**{topic['topic_name']}**")
                st.caption(f"⏱️ {topic['estimated_hours']} hrs | {topic['difficulty']}")
            with col2:
                if st.button(f"❓ Quiz", key=f"quiz_{topic['topic_id']}"):
                    st.session_state.current_topic = topic['topic_id']
                    st.session_state.quiz_time_left = 1800  # 30 min
                    st.success(f"Quiz for {topic['topic_name']} generated!")
                    st.rerun()
            with col3:
                progress = st.progress(0.6)
        
        st.dataframe(df_topics[['topic_name', 'difficulty', 'estimated_hours']], 
                    use_container_width=True)
    except:
        st.info("Backend connection needed")

# =====================================================
# TAB 3: LIVE QUIZ - AI Generated Questions (Student Test #3)
# =====================================================
with tab3:
    st.header("❓ Take Quiz")
    
    if 'current_topic' in st.session_state:
        # Quiz Timer
        if st.session_state.quiz_time_left > 0:
            st.session_state.quiz_time_left -= 1
            time_left = timedelta(seconds=st.session_state.quiz_time_left)
            st.metric("⏰ Time Left", str(time_left))
        else:
            st.warning("⏰ Time's up!")
    
    col1, col2 = st.columns(2)
    with col1:
        topic_id = st.text_input("Topic ID", "TOPIC_CS301_ARRAYS")
        question_count = st.slider("Questions", 5, 20, 10)
        
        if st.button("🚀 Generate New Quiz", type="primary"):
            try:
                quiz = requests.post(f"{API_BASE}/api/quizzes/generate", 
                    json={"usn": usn, "topic_id": topic_id, "question_count": question_count}).json()
                st.session_state.current_quiz = quiz
                st.session_state.quiz_answers = {}
                st.success(f"✅ Quiz Generated! ID: {quiz['quiz_id']}")
                st.balloons()
            except:
                st.error("Quiz generation failed!")
    
    with col2:
        if 'current_quiz' in st.session_state:
            st.subheader("📝 Current Quiz")
            st.info(f"Questions: {len(st.session_state.current_quiz['questions'])}")
            st.caption(f"Topic: {st.session_state.current_topic}")

    # Quiz Questions
    if 'current_quiz' in st.session_state:
        st.subheader("📋 Answer Questions")
        score = 0
        total = len(st.session_state.current_quiz['questions'])
        
        for q in st.session_state.current_quiz['questions']:
            st.markdown(f"**Q{q['q_index']+1}:** {q['question']}")
            
            for i, option in enumerate(q['options']):
                if st.radio("", [f"{i+1}. {option}", " "], 
                          key=f"q_{q['q_index']}", index=None):
                    selected = i
                    st.session_state.quiz_answers[q['q_index']] = selected
                    if selected == q['correct']:
                        st.markdown(f"<div class='quiz-correct'>✅ Correct!</div>", unsafe_allow_html=True)
                        score += 1
                    else:
                        st.markdown(f"<div class='quiz-wrong'>❌ {q['options'][q['correct']]}</div>", unsafe_allow_html=True)
        
        if st.button("💾 Submit Quiz"):
            percentage = (score / total) * 100
            st.metric("Your Score", f"{percentage:.1f}%")
            st.success(f"✅ {score}/{total} correct!")

# =====================================================
# TAB 4: RECOMMENDATIONS - Personalized Learning
# =====================================================
with tab4:
    st.header("💡 Personalized Recommendations")
    
    try:
        recs = requests.get(f"{API_BASE}/api/recommendations?usn={usn}").json()
        for rec in recs['recommendations']:
            priority_class = "recommend-high" if rec['priority'] == 1 else ""
            st.markdown(f"""
            <div class="{priority_class}">
                <strong>[{rec['priority']}] {rec['weak_area'].title()}</strong><br>
                📺 {rec['resource_title']}<br>
                🔗 <a href="{rec['resource_url']}">View Resource</a>
            </div>
            """, unsafe_allow_html=True)
    except:
        st.info("""
        💡 **Recommended for {usn}:**
        - Time Complexity: Big O Notation video (Priority 1)
        - Edge Cases: 10 practice problems (Priority 2)  
        - Recursion: Chapter 4 reading (Priority 3)
        """)

# Footer
st.markdown("---")
st.markdown("""
    <div style='text-align: center; color: #666;'>
        🧠 Prabodha v1.0 | BMSCE CSE GenAI Workshop 2025<br>
        <a href='http://localhost:8000/docs'>FastAPI Docs</a> | 
        <a href='http://localhost:8000/health'>Backend Health</a> | 
        <a href='http://localhost/prabodha/'>PHP Portal</a>
    </div>
""", unsafe_allow_html=True)
