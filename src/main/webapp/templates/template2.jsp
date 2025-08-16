<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Modern Resume - ${resume.fullName}</title>
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        /* Modern Template Styles */
        .resume-template2 {
            font-family: 'Helvetica Neue', Arial, sans-serif;
            max-width: 800px;
            margin: 0 auto;
            padding: 40px;
            background: #fff;
            color: #333;
            line-height: 1.6;
        }
        
        .template2-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 40px;
            border-bottom: 1px solid #e0e0e0;
            padding-bottom: 20px;
        }
        
        .template2-name-title {
            flex: 2;
        }
        
        .template2-name {
            font-size: 32px;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 5px;
        }
        
        .template2-title {
            font-size: 18px;
            color: #7f8c8d;
            font-weight: 400;
        }
        
        .template2-contact {
            flex: 1;
            text-align: right;
        }
        
        .template2-contact p {
            margin: 5px 0;
            color: #34495e;
        }
        
        .template2-section {
            margin-bottom: 30px;
        }
        
        .template2-section-title {
            font-size: 20px;
            font-weight: 600;
            color: #3498db;
            margin-bottom: 15px;
            padding-bottom: 5px;
            border-bottom: 2px solid #3498db;
        }
        
        .template2-item {
            margin-bottom: 20px;
            position: relative;
            padding-left: 20px;
        }
        
        .template2-item:before {
            content: "";
            position: absolute;
            left: 0;
            top: 8px;
            width: 10px;
            height: 10px;
            background: #3498db;
            border-radius: 50%;
        }
        
        .template2-item-title {
            font-weight: 600;
            font-size: 18px;
            color: #2c3e50;
            margin-bottom: 5px;
        }
        
        .template2-item-subtitle {
            font-style: italic;
            color: #7f8c8d;
            margin-bottom: 5px;
        }
        
        .template2-item-dates {
            color: #95a5a6;
            font-size: 14px;
            margin-bottom: 10px;
        }
        
        .template2-skills {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }
        
        .template2-skill {
            background: #ecf0f1;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 14px;
        }
        
        .template2-summary {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 30px;
        }
        
        @media print {
            body {
                background: none;
            }
            .no-print {
                display: none;
            }
            .resume-template2 {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="resume-template2">
            <!-- Header Section -->
            <div class="template2-header">
                <div class="template2-name-title">
                    <h1 class="template2-name">${resume.fullName}</h1>
                    <h2 class="template2-title">${resume.profession}</h2>
                </div>
                <div class="template2-contact">
                    <c:if test="${not empty resume.email}">
                        <p>${resume.email}</p>
                    </c:if>
                    <c:if test="${not empty resume.phone}">
                        <p>${resume.phone}</p>
                    </c:if>
                    <c:if test="${not empty resume.address}">
                        <p>${resume.address}</p>
                    </c:if>
                </div>
            </div>
            
            <!-- Summary Section -->
            <c:if test="${not empty resume.summary}">
                <div class="template2-section template2-summary">
                    <p>${resume.summary}</p>
                </div>
            </c:if>
            
            <!-- Experience Section -->
            <c:if test="${not empty resume.experienceList}">
                <div class="template2-section">
                    <h3 class="template2-section-title">EXPERIENCE</h3>
                    <c:forEach var="exp" items="${resume.experienceList}">
                        <div class="template2-item">
                            <div class="template2-item-title">${exp.jobTitle}</div>
                            <div class="template2-item-subtitle">${exp.employer}</div>
                            <div class="template2-item-dates">
                                ${exp.startDate} - ${empty exp.endDate ? 'Present' : exp.endDate}
                            </div>
                            <c:if test="${not empty exp.description}">
                                <p>${exp.description}</p>
                            </c:if>
                        </div>
                    </c:forEach>
                </div>
            </c:if>
            
            <!-- Education Section -->
            <c:if test="${not empty resume.educationList}">
                <div class="template2-section">
                    <h3 class="template2-section-title">EDUCATION</h3>
                    <c:forEach var="edu" items="${resume.educationList}">
                        <div class="template2-item">
                            <div class="template2-item-title">${edu.degree}</div>
                            <div class="template2-item-subtitle">${edu.institution}</div>
                            <div class="template2-item-dates">${edu.year}</div>
                            <c:if test="${not empty edu.description}">
                                <p>${edu.description}</p>
                            </c:if>
                        </div>
                    </c:forEach>
                </div>
            </c:if>
            
            <!-- Skills Section -->
            <c:if test="${not empty resume.skills}">
                <div class="template2-section">
                    <h3 class="template2-section-title">SKILLS</h3>
                    <div class="template2-skills">
                        <c:forEach var="skill" items="${resume.skills}">
                            <div class="template2-skill">
                                ${skill.skillName}
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:if>
            
            <!-- Action Buttons -->
            <div class="mt-4 no-print">
                <a href="edit-resume.jsp?id=${resume.id}" class="btn btn-primary me-2">Edit Resume</a>
                <button onclick="window.print()" class="btn btn-secondary me-2">Print Resume</button>
                <a href="resume?action=download&id=${resume.id}" class="btn btn-success">Download PDF</a>
            </div>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
</body>
</html>