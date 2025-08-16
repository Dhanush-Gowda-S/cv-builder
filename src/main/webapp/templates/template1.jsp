<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Professional Resume - ${resume.fullName}</title>
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        /* Template-specific styles */
        .resume-template1 {
            font-family: 'Georgia', serif;
            line-height: 1.6;
            color: #333;
            max-width: 800px;
            margin: 0 auto;
            padding: 30px;
            background: #fff;
        }
        .template1-header {
            border-bottom: 3px solid #2c3e50;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }
        .template1-name {
            color: #2c3e50;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 5px;
            text-transform: uppercase;
        }
        .template1-title {
            color: #3498db;
            font-size: 18px;
            font-weight: 400;
        }
        .template1-section {
            margin-bottom: 25px;
        }
        .template1-section-title {
            color: #2c3e50;
            border-bottom: 2px solid #3498db;
            padding-bottom: 5px;
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 15px;
            text-transform: uppercase;
        }
        .template1-item {
            margin-bottom: 20px;
        }
        .template1-item-title {
            font-weight: 700;
            font-size: 16px;
            margin-bottom: 5px;
        }
        .template1-item-subtitle {
            font-style: italic;
            color: #555;
            margin-bottom: 5px;
        }
        .template1-item-dates {
            color: #777;
            font-size: 14px;
            margin-bottom: 10px;
        }
        .template1-contact-info {
            margin-top: 10px;
        }
        .template1-contact-info p {
            margin-bottom: 5px;
        }
        .template1-skills {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }
        .template1-skill {
            background: #f0f0f0;
            padding: 5px 10px;
            border-radius: 3px;
            font-size: 14px;
        }
        @media print {
            body {
                background: none;
            }
            .no-print {
                display: none;
            }
            .resume-template1 {
                box-shadow: none;
                padding: 0;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="resume-template1">
            <!-- Header Section -->
            <div class="template1-header">
                <h1 class="template1-name">${resume.fullName}</h1>
                <h2 class="template1-title">${resume.profession}</h2>
                
                <div class="template1-contact-info">
                    <c:if test="${not empty resume.email}">
                        <p>Email: ${resume.email}</p>
                    </c:if>
                    <c:if test="${not empty resume.phone}">
                        <p>Phone: ${resume.phone}</p>
                    </c:if>
                    <c:if test="${not empty resume.address}">
                        <p>Address: ${resume.address}</p>
                    </c:if>
                </div>
            </div>
            
            <!-- Summary Section -->
            <c:if test="${not empty resume.summary}">
                <div class="template1-section">
                    <h3 class="template1-section-title">Professional Summary</h3>
                    <p>${resume.summary}</p>
                </div>
            </c:if>
            
            <!-- Experience Section -->
            <c:if test="${not empty resume.experienceList}">
                <div class="template1-section">
                    <h3 class="template1-section-title">Work Experience</h3>
                    <c:forEach var="exp" items="${resume.experienceList}">
                        <div class="template1-item">
                            <div class="template1-item-title">${exp.jobTitle}</div>
                            <div class="template1-item-subtitle">${exp.employer}</div>
                            <div class="template1-item-dates">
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
                <div class="template1-section">
                    <h3 class="template1-section-title">Education</h3>
                    <c:forEach var="edu" items="${resume.educationList}">
                        <div class="template1-item">
                            <div class="template1-item-title">${edu.degree}</div>
                            <div class="template1-item-subtitle">${edu.institution}</div>
                            <div class="template1-item-dates">${edu.year}</div>
                            <c:if test="${not empty edu.description}">
                                <p>${edu.description}</p>
                            </c:if>
                        </div>
                    </c:forEach>
                </div>
            </c:if>
            
            <!-- Skills Section -->
            <c:if test="${not empty resume.skills}">
                <div class="template1-section">
                    <h3 class="template1-section-title">Skills</h3>
                    <div class="template1-skills">
                        <c:forEach var="skill" items="${resume.skills}">
                            <div class="template1-skill">
                                ${skill.skillName} (${skill.proficiency}%)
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