<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Online CV Builder - Create Professional Resumes</title>
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 5rem 0;
            text-align: center;
        }
        .feature-card {
            border: none;
            border-radius: 10px;
            padding: 2rem;
            text-align: center;
            height: 100%;
            transition: transform 0.3s;
        }
        .feature-card:hover {
            transform: translateY(-10px);
        }
        .feature-icon {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            color: #667eea;
        }
        .cta-section {
            background: #f8f9fa;
            padding: 4rem 0;
            text-align: center;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="fas fa-file-alt me-2"></i>CV Builder
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="login.jsp">Login</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="register.jsp">Register</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <h1 class="display-4 fw-bold mb-4">Create Professional Resumes in Minutes</h1>
            <p class="lead mb-5">Build your perfect resume with our easy-to-use online builder and land your dream job</p>
            <a href="register.jsp" class="btn btn-light btn-lg px-4 me-2">Get Started Free</a>
            <a href="login.jsp" class="btn btn-outline-light btn-lg px-4">Login</a>
        </div>
    </section>

    <!-- Features Section -->
    <section class="py-5">
        <div class="container">
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="feature-card shadow">
                        <div class="feature-icon">
                            <i class="fas fa-file-alt"></i>
                        </div>
                        <h3>Multiple Templates</h3>
                        <p>Choose from professionally designed templates that suit your style and industry.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card shadow">
                        <div class="feature-icon">
                            <i class="fas fa-edit"></i>
                        </div>
                        <h3>Easy to Edit</h3>
                        <p>Simple interface makes editing your resume quick and painless with real-time preview.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card shadow">
                        <div class="feature-icon">
                            <i class="fas fa-file-pdf"></i>
                        </div>
                        <h3>Download as PDF</h3>
                        <p>Download your resume as PDF and share it with employers or print it professionally.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials -->
    <section class="py-5 bg-light">
        <div class="container">
            <h2 class="text-center mb-5">What Our Users Say</h2>
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <img src="${pageContext.request.contextPath}/assets/images/user1.jpg" 
                                 class="rounded-circle mb-3" width="100" alt="User">
                            <p class="card-text">"Got my dream job thanks to the professional resume I created here!"</p>
                            <h5 class="card-title">Sarah Johnson</h5>
                            <p class="text-muted">Marketing Manager</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <img src="${pageContext.request.contextPath}/assets/images/user2.jpg" 
                                 class="rounded-circle mb-3" width="100" alt="User">
                            <p class="card-text">"The templates are amazing and saved me so much time in my job search."</p>
                            <h5 class="card-title">Michael Chen</h5>
                            <p class="text-muted">Software Engineer</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <img src="${pageContext.request.contextPath}/assets/images/user3.jpg" 
                                 class="rounded-circle mb-3" width="100" alt="User">
                            <p class="card-text">"Best free resume builder I've found. Highly recommended!"</p>
                            <h5 class="card-title">David Wilson</h5>
                            <p class="text-muted">Financial Analyst</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
        <div class="container">
            <h2 class="mb-4">Ready to Build Your Resume?</h2>
            <p class="lead mb-5">Join thousands of professionals who got hired with resumes created on our platform</p>
            <a href="register.jsp" class="btn btn-primary btn-lg px-4">Create Your Resume Now</a>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-white py-4">
        <div class="container text-center">
            <p>&copy; 2023 Online CV Builder. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>