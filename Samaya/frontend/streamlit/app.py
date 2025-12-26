"""
Samaya - Intelligent Timetable & Resource Management System
Streamlit Dashboard (Faculty/HOD/Student Views)
FastAPI Backend: http://localhost:8000

============================================================
TEST SAMAYA STREAMLIT UI:

cd Samaya

# Terminal 1: Backend
uvicorn api.main:app --reload

# Terminal 2: Frontend  
streamlit run frontend/streamlit/app.py

Visit: http://localhost:8501 → Full Samaya Dashboard with:
✅ Live room occupancy pie chart
✅ Timetable generation form
✅ Room booking interface
✅ Role-based profile
✅ Backend health metrics
✅ Real-time auto-refresh

Samaya UI Features:
📊 Dashboard: Health + Occupancy charts
📅 Timetables: Generate + List view
🏛️ Rooms: Live status + Booking form
👤 Profile: Role-based quick actions
🎨 Responsive: Tabs + Metrics + Plotly
============================================================
"""

import streamlit as st
import requests
import pandas as pd
from datetime import datetime
import plotly.express as px
import plotly.graph_objects as go

# Page config
st.set_page_config(
    page_title="🕐 Samaya - CSE Timetable System",
    page_icon="🕐",
    layout="wide",
    initial_sidebar_state="expanded"
)

# Custom CSS
st.markdown("""
    <style>
    .main-header { font-size: 3rem; color: #1f77b4; margin-bottom: 2rem; }
    .metric-card { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); 
                   color: white; padding: 1.5rem; border-radius: 15px; }
    .status-good { color: #10b981; }
    .status-warning { color: #f59e0b; }
    .status-danger { color: #ef4444; }
    </style>
""", unsafe_allow_html=True)

# API Base URL
API_BASE = "http://localhost:8000"

# Sidebar - Role Selection + Navigation
st.sidebar.title("🕐 Samaya")
role = st.sidebar.selectbox("Select Role", ["HOD", "Faculty", "Student", "Lab Staff"])
user_id = st.sidebar.text_input("USN/EmpID", value="1BM21CS001" if role == "Student" else "CSE001")

# Navigation Tabs
tab1, tab2, tab3, tab4 = st.tabs(["📊 Dashboard", "📅 Timetables", "🏛️ Rooms", "👤 Profile"])

# =====================================================
# TAB 1: DASHBOARD
# =====================================================
with tab1:
    st.markdown('<h1 class="main-header">Dashboard</h1>', unsafe_allow_html=True)
    
    # Health Check + Metrics Row
    col1, col2, col3, col4 = st.columns(4)
    
    try:
        health = requests.get(f"{API_BASE}/health", timeout=5).json()
        with col1:
            st.markdown(f"""
            <div class="metric-card">
                <h3>{health['services']['mysql'].split()[0]}</h3>
                <p>MySQL Status</p>
            </div>
            """, unsafe_allow_html=True)
        
        with col2:
            st.metric("Timetables", len(health.get('endpoints', {}).get('timetables', [])))
        
        with col3:
            rooms = requests.get(f"{API_BASE}/api/rooms").json()
            available_rooms = len([r for r in rooms['rooms'] if r['status'] == 'available'])
            st.metric("Rooms Free", f"{available_rooms}/4")
        
        with col4:
            st.metric("Last Sync", datetime.now().strftime("%H:%M:%S"))
            
    except:
        st.error("❌ Backend not running! Start: `uvicorn api.main:app --reload`")
    
    # Quick Stats
    col1, col2 = st.columns(2)
    with col1:
        st.subheader("🛡️ Room Occupancy")
        rooms_data = requests.get(f"{API_BASE}/api/rooms").json()
        df_rooms = pd.DataFrame(rooms_data['rooms'])
        fig = px.pie(df_rooms, names='code', values='occupancy', 
                    title="Live Room Status")
        st.plotly_chart(fig, use_container_width=True)
    
    with col2:
        st.subheader("📚 Active Timetables")
        timetables = requests.get(f"{API_BASE}/api/timetables?semester=3").json()
        st.dataframe(pd.DataFrame(timetables['timetables']), use_container_width=True)

# =====================================================
# TAB 2: TIMETABLE GENERATION
# =====================================================
with tab2:
    st.header("🤖 Generate Timetable")
    
    col1, col2 = st.columns(2)
    with col1:
        semester = st.selectbox("Semester", [3, 5, 7])
        courses = st.multiselect("Courses", 
            ["CS301", "CS303", "CS305", "CS401", "CS403"], default=["CS301", "CS303"])
    
    with col2:
        if st.button("🚀 Generate Timetable", type="primary"):
            try:
                response = requests.post(f"{API_BASE}/api/timetables/generate", 
                    json={"semester": semester, "courses": courses}).json()
                st.success(f"✅ {response['message']}")
                st.balloons()
            except:
                st.error("Backend error!")
    
    # Timetable List
    st.subheader("📋 Existing Timetables")
    try:
        tt_data = requests.get(f"{API_BASE}/api/timetables?semester={semester}").json()
        if tt_data['timetables']:
            df_tt = pd.DataFrame(tt_data['timetables'])
            st.dataframe(df_tt, use_container_width=True)
        else:
            st.info("No timetables found. Generate one above! 👆")
    except:
        st.warning("Connect backend first")

# =====================================================
# TAB 3: ROOM BOOKING
# =====================================================
with tab3:
    st.header("🏛️ Room Booking & Occupancy")
    
    # Live Room Status
    try:
        rooms = requests.get(f"{API_BASE}/api/rooms").json()
        df_rooms = pd.DataFrame(rooms['rooms'])
        
        st.subheader("🔴 Live Occupancy")
        for _, room in df_rooms.iterrows():
            status_emoji = "🟢" if room['status'] == 'available' else "🔴"
            st.metric(f"{status_emoji} {room['code']}", 
                     f"{room['occupancy']} ({room['status']})")
        
        # Booking Form
        st.subheader("📅 Book Room")
        col1, col2, col3, col4 = st.columns(4)
        with col1:
            room_code = st.selectbox("Room", [r['code'] for r in rooms['rooms']])
        with col2:
            day = st.selectbox("Day", ["Mon", "Tue", "Wed", "Thu", "Fri"])
        with col3:
            slot_start = st.selectbox("Start", ["10:00", "14:00", "16:00"])
        with col4:
            purpose = st.text_input("Purpose", "Lab Session")
        
        if st.button("✅ Confirm Booking", type="primary"):
            try:
                booking = requests.post(f"{API_BASE}/api/rooms/book", 
                    json={
                        "room_code": room_code,
                        "slot_start": slot_start,
                        "slot_end": "12:00" if slot_start == "10:00" else "16:00",
                        "day": day,
                        "purpose": purpose
                    }).json()
                st.success(f"✅ Booking Confirmed! ID: {booking['booking_id']}")
            except:
                st.error("Booking failed!")
                
    except:
        st.error("Cannot fetch room data")

# =====================================================
# TAB 4: USER PROFILE
# =====================================================
with tab4:
    st.header("👤 My Profile")
    
    try:
        user = requests.get(f"{API_BASE}/api/users/{user_id}").json()
        st.subheader(f"Welcome, {user['name']}!")
        
        col1, col2 = st.columns(2)
        with col1:
            st.metric("Role", user['role'])
            if user.get('semester'):
                st.metric("Semester", user['semester'])
            else:
                st.metric("Specialization", user.get('specialization', 'N/A'))
        
        with col2:
            st.subheader("Quick Actions")
            col_a, col_b = st.columns(2)
            with col_a:
                if st.button("📥 Download Schedule"):
                    st.info("📄 PDF/ICS export (Phase II)")
            with col_b:
                if st.button("🔔 Notifications"):
                    st.info("No notifications")
                    
    except:
        st.error(f"User {user_id} not found")

# Footer
st.markdown("---")
st.markdown("""
    <div style='text-align: center; color: #666;'>
        🕐 Samaya v1.0 | BMSCE CSE GenAI Workshop 2025<br>
        <a href='http://localhost:8000/docs'>FastAPI Docs</a> | 
        <a href='http://localhost:8000/health'>Backend Health</a> | 
        <a href='http://localhost/samaya/'>PHP Portal</a>
    </div>
""", unsafe_allow_html=True)

# Auto-refresh rooms every 30s
st.autorefresh(interval=30)
