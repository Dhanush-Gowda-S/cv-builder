<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>${resume.fullName}'s Resume - Online CV Builder</title>
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        .view-resume-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        .resume-actions {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .resume-frame {
            width: 100%;
            height: 1000px;
            border: 1px solid #ddd;
            border-radius: 8px;
        }
        @media print {
            .no-print {
                display: none !important;
            }
            body {
                background: none !important;
                padding: 0 !important;
                margin: 0 !important;
            }
            .view-resume-container {
                padding: 0 !important;
                max-width: 100% !important;
            }
            .resume-frame {
                border: none !important;
                height: auto !important;
            }
        }
    </style>
</head>
<body>
    <div class="container py-4">
        <div class="view-resume-container">
            <!-- Action Buttons -->
            <div class="resume-actions no-print">
                <a href="dashboard.jsp" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i> Back to Dashboard
                </a>
               <div>
    <a href="edit-resume.jsp?id=${resume.id}" class="btn btn-primary me-2">
        <i class="fas fa-edit me-2"></i> Edit
    </a>
    <button onclick="window.print()" class="btn btn-secondary me-2">
        <i class="fas fa-print me-2"></i> Print
    </button>
    <a href="resume?action=download&id=${resume.id}" class="btn btn-success">
        <i class="fas fa-download me-2"></i> Download PDF
    </a>
</div>

            </div>

            <!-- Resume Display -->
            <c:choose>
                <c:when test="${resume.templateId == 1}">
                    <jsp:include page="/templates/template1.jsp"/>
                </c:when>
                <c:when test="${resume.templateId == 2}">
                    <jsp:include page="/templates/template2.jsp"/>
                </c:when>
                <c:when test="${resume.templateId == 3}">
                    <jsp:include page="/templates/template3.jsp"/>
                </c:when>
                <c:otherwise>
                    <jsp:include page="/templates/template1.jsp"/>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Remove any existing print styles before printing
        window.onbeforeprint = function() {
            document.querySelectorAll('link[rel="stylesheet"]').forEach(link => {
                if (link.href.includes('style.css')) {
                    link.disabled = true;
                }
            });
        };
        
        // Restore styles after printing
        window.onafterprint = function() {
            document.querySelectorAll('link[rel="stylesheet"]').forEach(link => {
                if (link.href.includes('style.css')) {
                    link.disabled = false;
                }
            });
        };
    </script>
</body>
</html>