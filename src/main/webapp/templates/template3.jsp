<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Creative Resume - ${resume.fullName}</title>
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        /* Creative Template Styles */
        .resume-template3 {
            font-family: 'Poppins', sans-serif;
            max-width: 800px;
            margin: 0 auto;
            background: #fff;
            color: #333;
            line-height: 1.6;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .template3-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px;
            text-align: center;
        }
        
        .template3-name {
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 5px;
            letter-spacing: 1px;
        }
        
        .template3-title {
            font-size: 20px;
            font-weight: 300;
            opacity: 0.9;
        }
        
        .template3-content {
            display: grid;
            grid-template-columns: 1fr 2fr;
        }
        
        .template3-sidebar {
            background: #f8f9fa;
            padding: 30px;
        }
        
        .template3-main {
            padding: 30px;
        }
        
        .template3-section {
            margin-bottom: 30px;
        }
        
        .template3-section-title {
            font-size: 18px;
            font-weight: 600;
            color: #764ba2;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
            padding-bottom: 5px;
        }
        
        .template3-section-title:after {
            content: "";
            position: absolute;
            left: 0;
            bottom: 0;
            width: 40px;
            height: 3px;
            background: #667eea;
        }
        
        .template3-item {
            margin-bottom: 20px;
        }
        
        .template3-item-title {
            font-weight: 600;
            font-size: 16px;
            color: #2c3e50;
            margin-bottom: 5px;
        }
        
        .template3-item-subtitle {
            font-size: 14px;
            color: #7f8c8d;
            margin-bottom: 5px;
        }
        
        .template3-item-dates {
            font-size: 13px;
            color: #95a5a6;
            margin-bottom: 10px;
        }
        
        .template3-contact-info p {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }
        
        .template3-contact-info i {
            margin-right: 10px;
            color: #764ba2;
            width: 20px;
            text-align: center;
        }
        
        .template3-skills {
            margin-top: 10px;
        }
        
        .template3-skill {
            margin-bottom: 10px;
        }
        
        .skill-name {
            font-size: 14px;
            margin-bottom: 5px;
        }
        
        .skill-bar {
            height: 6px;
            background: #e0e0e0;
            border-radius: 3px;
            overflow: hidden;
        }
        
        .skill-progress {
            height: 100%;
            background: linear-gradient(to right, #667eea, #764ba2);
            border-radius: 3px;
        }
        
        .template3-actions {
            padding: 20px;
            text-align: center;
            border-top: 1px solid #eee;
        }
        
        @media (max-width: 768px) {
            .template3-content {
                grid-template-columns: 1fr;
            }
        }
        
        @media print {
            .resume-template3 {
                box-shadow: none;
            }
            .no-print {
                display: none;
            }
            .template3-header {
                background: #764ba2 !important;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</head>
<body>
    <div class="resume-template3">
        <!-- Header Section -->
        <div class="template3-header">
            <h1 class="template3-name">${resume.fullName}</h1>
            <h2 class="template3-title">${resume.profession}</h2>
        </div>
        
        <!-- Main Content -->
        <div class="template3-content">
            <!-- Sidebar -->
            <div class="template3-sidebar">
                <!-- Contact Info -->
                <div class="template3-section">
                    <h3 class="template3-section-title">Contact</h3>
                    <div class="template3-contact-info">
                        <c:if test="${not empty resume.email}">
                            <p><i class="fas fa-envelope"></i> ${resume.email}</p>
                        </c:if>
                        <c:if test="${not empty resume.phone}">
                            <p><i class="fas fa-phone"></i> ${resume.phone}</p>
                        </c:if>
                        <c:if test="${not empty resume.address}">
                            <p><i class="fas fa-map-marker-alt"></i> ${resume.address}</p>
                        </c:if>
                    </div>
                </div>
                
                <!-- Skills -->
                <c:if test="${not empty resume.skills}">
                    <div class="template3-section">
                        <h3 class="template3-section-title">Skills</h3>
                        <div class="template3-skills">
                            <c:forEach var="skill" items="${resume.skills}">
                                <div class="template3-skill">
                                    <div class="skill-name">${skill.skillName}</div>
                                    <div class="skill-bar">
                                        <div class="skill-progress" style="width: ${skill.proficiency}%"></div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>
            </div>
            
            <!-- Main Content Area -->
            <div class="template3-main">
                <!-- Summary -->
                <c:if test="${not empty resume.summary}">
                    <div class="template3-section">
                        <h3 class="template3-section-title">About Me</h3>
                        <p>${resume.summary}</p>
                    </div>
                </c:if>
                
                <!-- Experience -->
                <c:if test="${not empty resume.experienceList}">
                    <div class="template3-section">
                        <h3 class="template3-section-title">Experience</h3>
                        <c:forEach var="exp" items="${resume.experienceList}">
                            <div class="template3-item">
                                <div class="template3-item-title">${exp.jobTitle}</div>
                                <div class="template3-item-subtitle">${exp.employer}</div>
                                <div class="template3-item-dates">
                                    ${exp.startDate} - ${empty exp.endDate ? 'Present' : exp.endDate}
                                </div>
                                <c:if test="${not empty exp.description}">
                                    <p>${exp.description}</p>
                                </c:if>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
                
                <!-- Education -->
                <c:if test="${not empty resume.educationList}">
                    <div class="template3-section">
                        <h3 class="template3-section-title">Education</h3>
                        <c:forEach var="edu" items="${resume.educationList}">
                            <div class="template3-item">
                                <div class="template3-item-title">${edu.degree}</div>
                                <div class="template3-item-subtitle">${edu.institution}</div>
                                <div class="template3-item-dates">${edu.year}</div>
                                <c:if test="${not empty edu.description}">
                                    <p>${edu.description}</p>
                                </c:if>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
            </div>
        </div>
        
        <!-- Action Buttons -->
        <div class="template3-actions no-print">
            <a href="edit-resume.jsp?id=${resume.id}" class="btn btn-primary me-2">Edit Resume</a>
            <button onclick="window.print()" class="btn btn-secondary me-2">Print Resume</button>
            <a href="resume?action=download&id=${resume.id}" class="btn btn-success">Download PDF</a>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
</body>
</html>