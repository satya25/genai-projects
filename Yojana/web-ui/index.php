<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BMS College of Engineering - Yojana (Question Bank)</title>
    
    <!-- Bootstrap 5.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome 6 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #1e3a8a;
            --secondary: #3b82f6;
            --accent: #10b981;
        }
        body { font-family: 'Poppins', sans-serif; }
        .hero-section {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            min-height: 60vh;
            color: white;
            position: relative;
            overflow: hidden;
        }
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('https://images.unsplash.com/photo-1524178232363-5495a6493792?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80') center/cover;
            opacity: 0.3;
            z-index: 1;
        }
        .hero-content { position: relative; z-index: 2; }
        .feature-card { transition: all 0.3s ease; }
        .feature-card:hover { transform: translateY(-10px); box-shadow: 0 20px 40px rgba(0,0,0,0.1); }
        .btn-modern { border-radius: 50px; padding: 12px 30px; font-weight: 500; }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold fs-4" href="#">
                <i class="fas fa-book-open me-2"></i>
                BMSCE Yojana
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="#features">Features</a></li>
                    <li class="nav-item"><a class="nav-link" href="#demo">Live Demo</a></li>
                    <li class="nav-item"><a class="nav-link" href="#tech">Technology</a></li>
                    <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section d-flex align-items-center text-white">
        <div class="container hero-content">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <h1 class="display-4 fw-bold mb-4 animate__animated animate__fadeInUp">
                        Yojana - AI Question Bank
                    </h1>
                    <p class="lead mb-4 animate__animated animate__fadeInUp animate__delay-1s">
                        Automated Question Paper Generation & Blueprint Compliance for BMS College of Engineering
                    </p>
                    <div class="animate__animated animate__fadeInUp animate__delay-2s">
                        <a href="#demo" class="btn btn-light btn-lg btn-modern me-3">
                            <i class="fas fa-rocket me-2"></i>Live Demo
                        </a>
                        <a href="#features" class="btn btn-outline-light btn-lg btn-modern">
                            <i class="fas fa-info-circle me-2"></i>Learn More
                        </a>
                    </div>
                </div>
                <div class="col-lg-6 text-center animate__animated animate__zoomIn animate__delay-3s">
                    <i class="fas fa-book-open fa-10x text-white opacity-75"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="py-5">
        <div class="container">
            <div class="row text-center mb-5">
                <div class="col-lg-8 mx-auto">
                    <h2 class="display-5 fw-bold mb-3">Key Features</h2>
                    <p class="lead text-muted">50+ CS301 Questions | 3 Validated Blueprints | Perfect Compliance</p>
                </div>
            </div>
            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 border-0 shadow-sm">
                        <div class="card-body text-center p-5">
                            <div class="bg-success bg-opacity-10 rounded-circle mx-auto mb-4 p-4" style="width: 80px; height: 80px;">
                                <i class="fas fa-file-alt text-success fa-2x"></i>
                            </div>
                            <h5 class="card-title fw-bold">50+ Question Bank</h5>
                            <p class="card-text text-muted">CS301: Arrays(15), Trees(12), Stacks(10) | Easy/Medium/Hard</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 border-0 shadow-sm">
                        <div class="card-body text-center p-5">
                            <div class="bg-primary bg-opacity-10 rounded-circle mx-auto mb-4 p-4" style="width: 80px; height: 80px;">
                                <i class="fas fa-drafting-compass text-primary fa-2x"></i>
                            </div>
                            <h5 class="card-title fw-bold">Exam Blueprints</h5>
                            <p class="card-text text-muted">BP_CS301_MID1: A(5×2), B(3×5), C(1×10) = 35 marks</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 border-0 shadow-sm">
                        <div class="card-body text-center p-5">
                            <div class="bg-warning bg-opacity-10 rounded-circle mx-auto mb-4 p-4" style="width: 80px; height: 80px;">
                                <i class="fas fa-check-double text-warning fa-2x"></i>
                            </div>
                            <h5 class="card-title fw-bold">Perfect Compliance</h5>
                            <p class="card-text text-muted">Sets A,B,C generated | 100% blueprint match</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 border-0 shadow-sm">
                        <div class="card-body text-center p-5">
                            <div class="bg-info bg-opacity-10 rounded-circle mx-auto mb-4 p-4" style="width: 80px; height: 80px;">
                                <i class="fas fa-brain text-info fa-2x"></i>
                            </div>
                            <h5 class="card-title fw-bold">AI Question Selector</h5>
                            <p class="card-text text-muted">40% Easy, 40% Medium, 20% Hard | Bloom's level balanced</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 border-0 shadow-sm">
                        <div class="card-body text-center p-5">
                            <div class="bg-danger bg-opacity-10 rounded-circle mx-auto mb-4 p-4" style="width: 80px; height: 80px;">
                                <i class="fas fa-file-pdf text-danger fa-2x"></i>
                            </div>
                            <h5 class="card-title fw-bold">PDF Export</h5>
                            <p class="card-text text-muted">PAPER_CS301_MID1_SETA.pdf | Dr. Rao approved</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card h-100 border-0 shadow-sm">
                        <div class="card-body text-center p-5">
                            <div class="bg-secondary bg-opacity-10 rounded-circle mx-auto mb-4 p-4" style="width: 80px; height: 80px;">
                                <i class="fas fa-tachometer-alt text-secondary fa-2x"></i>
                            </div>
                            <h5 class="card-title fw-bold">Live Dashboard</h5>
                            <p class="card-text text-muted">Streamlit question filters + blueprint validator</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Demo Section -->
    <section id="demo" class="py-5 bg-light">
        <div class="container">
            <div class="row text-center mb-5">
                <div class="col-lg-8 mx-auto">
                    <h2 class="display-5 fw-bold mb-3">Live Demo</h2>
                    <p class="lead text-muted">Generate Question Papers Instantly</p>
                </div>
            </div>
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="card border-0 shadow-lg">
                        <div class="card-body p-5 text-center">
                            <i class="fas fa-play-circle fa-7x text-primary mb-4"></i>
                            <h3 class="mb-3">Yojana Live Demo</h3>
                            <p class="lead text-muted mb-4">
                                CS301 Mid1: Sets A,B,C ready | 35 marks<br>
                                Q_CS301_006: "Reverse array" (5 marks, Medium)
                            </p>
                            <div class="d-flex flex-column flex-sm-row gap-3 justify-content-center">
                                <a href="http://localhost:8000/docs" target="_blank" class="btn btn-primary btn-lg btn-modern">
                                    <i class="fas fa-terminal me-2"></i>FastAPI Docs
                                </a>
                                <a href="http://localhost:8501" target="_blank" class="btn btn-success btn-lg btn-modern">
                                    <i class="fab fa-react me-2"></i>Streamlit Question Bank
                                </a>
                            </div>
                            <div class="mt-4 small text-muted">
                                💡 Terminal 1: <code>cd Yojana && uvicorn api.main:app --reload</code><br>
                                💡 Terminal 2: <code>cd Yojana && streamlit run frontend/streamlit/app.py</code>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-white py-5 mt-5">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 mb-4">
                    <h5 class="fw-bold mb-3">
                        <i class="fas fa-university me-2"></i>
                        BMS College of Engineering
                    </h5>
                    <p class="text-muted">Basavanagudi, Bengaluru<br>AI-Powered Academic Excellence</p>
                </div>
                <div class="col-lg-4 mb-4">
                    <h6 class="fw-bold mb-3">GenAI Workshop</h6>
                    <ul class="list-unstyled">
                        <li><a href="http://localhost/bms-samaya" class="text-muted text-decoration-none">Samaya</a></li>
                        <li><a href="http://localhost/bms-anvesha" class="text-muted text-decoration-none">Anvesha</a></li>
                        <li><a href="http://localhost/bms-viveka" class="text-muted text-decoration-none">Viveka</a></li>
                        <li><a href="http://localhost/bms-sangrah" class="text-muted text-decoration-none">Sangrah</a></li>
                        <li><a href="http://localhost/bms-yojana" class="text-muted text-decoration-none">Yojana</a></li>
                    </ul>
                </div>
                <div class="col-lg-4 mb-4">
                    <h6 class="fw-bold mb-3">Contact</h6>
                    <p class="text-muted">
                        <i class="fas fa-envelope me-2"></i>workshop@bmsce.ac.in<br>
                        <i class="fas fa-phone me-2"></i>+91 80 2660 2210
                    </p>
                </div>
            </div>
            <hr class="my-4">
            <div class="text-center">
                <p class="mb-0 text-muted">&copy; 2025 BMS College of Engineering. GenAI Workshop Series.</p>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Animate.css -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.js"></script>
    <script>
        // Smooth scrolling
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                document.querySelector(this.getAttribute('href')).scrollIntoView({
                    behavior: 'smooth'
                });
            });
        });
    </script>
</body>
</html>
