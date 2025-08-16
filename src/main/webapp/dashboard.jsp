<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Online CV Builder</title>
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        .dashboard-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
        }
        .resume-card {
            transition: all 0.3s ease;
            border: none;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        .resume-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 15px rgba(0, 0, 0, 0.1);
        }
        .resume-card-img {
            height: 180px;
            background-size: cover;
            background-position: center;
        }
        .template-1 { background-image: url('${pageContext.request.contextPath}/assets/images/template1-preview.jpg'); }
        .template-2 { background-image: url('${pageContext.request.contextPath}/assets/images/template2-preview.jpg'); }
        .template-3 { background-image: url('${pageContext.request.contextPath}/assets/images/template3-preview.jpg'); }
        .card-actions {
            position: absolute;
            top: 10px;
            right: 10px;
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        .resume-card:hover .card-actions {
            opacity: 1;
        }
        .empty-state {
            text-align: center;
            padding: 4rem;
            background: #f8f9fa;
            border-radius: 10px;
        }
        .stats-card {
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            color: white;
        }
        .stats-card.primary { background: #3498db; }
        .stats-card.success { background: #2ecc71; }
        .stats-card.warning { background: #f39c12; }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="dashboard-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <h1><i class="fas fa-user-circle me-2"></i>Welcome, ${sessionScope.user.username}!</h1>
                    <p class="mb-0">Manage your resumes and create new ones</p>
                </div>
                <div class="col-md-6 text-md-end">
                    <a href="resume?action=create" class="btn btn-light btn-lg">
                        <i class="fas fa-plus me-2"></i>Create New Resume
                    </a>
                </div>
            </div>
        </div>
    </header>

    <!-- Main Content -->
    <div class="container">
        <!-- Stats Cards -->
        <div class="row mb-4">
            <div class="col-md-4">
                <div class="stats-card primary">
                    <h3><i class="fas fa-file-alt me-2"></i> ${resumeCount}</h3>
                    <p class="mb-0">Total Resumes</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card success">
                    <h3><i class="fas fa-eye me-2"></i> ${viewCount}</h3>
                    <p class="mb-0">Total Views</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card warning">
                    <h3><i class="fas fa-download me-2"></i> ${downloadCount}</h3>
                    <p class="mb-0">Total Downloads</p>
                </div>
            </div>
        </div>

        <!-- Resumes List -->
        <div class="row">
            <div class="col-12">
                <h2 class="mb-4"><i class="fas fa-file-signature me-2"></i>My Resumes</h2>
                
                <c:choose>
                    <c:when test="${not empty resumes}">
                        <div class="row">
                            <c:forEach var="resume" items="${resumes}">
                                <div class="col-lg-4 col-md-6">
                                    <div class="resume-card">
                                        <div class="resume-card-img template-${resume.templateId}"></div>
                                        <div class="card-body">
                                            <h5 class="card-title">${resume.fullName}</h5>
                                            <p class="card-text text-muted">${resume.profession}</p>
                                            <p class="card-text">
                                                <small class="text-muted">
                                                    Last updated: ${resume.updatedAt}
                                                </small>
                                            </p>
                                            
                                            <div class="card-actions">
                                                <div class="btn-group btn-group-sm">
                                                    <a href="resume?action=view&id=${resume.id}" 
                                                       class="btn btn-outline-primary" 
                                                       title="View">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                    <a href="resume?action=edit&id=${resume.id}" 
                                                       class="btn btn-outline-success" 
                                                       title="Edit">
                                                        <i class="fas fa-edit"></i>
                                                    </a>
                                                    <a href="resume?action=download&id=${resume.id}" 
                                                       class="btn btn-outline-info" 
                                                       title="Download">
                                                        <i class="fas fa-download"></i>
                                                    </a>
                                                    <button onclick="confirmDelete(${resume.id})" 
                                                            class="btn btn-outline-danger" 
                                                            title="Delete">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <img src="${pageContext.request.contextPath}/assets/images/empty-resumes.svg" 
                                 alt="No resumes" width="200" class="mb-4">
                            <h3>You don't have any resumes yet</h3>
                            <p class="text-muted mb-4">Create your first resume to get started</p>
                            <a href="resume?action=create" class="btn btn-primary btn-lg">
                                <i class="fas fa-plus me-2"></i>Create First Resume
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Confirm Delete</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>Are you sure you want to delete this resume? This action cannot be undone.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <a href="#" id="confirmDeleteBtn" class="btn btn-danger">Delete Resume</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/js/all.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
    <script>
        function confirmDelete(resumeId) {
            const deleteBtn = document.getElementById('confirmDeleteBtn');
            deleteBtn.href = 'resume?action=delete&id=' + resumeId;
            const modal = new bootstrap.Modal(document.getElementById('deleteModal'));
            modal.show();
        }
        
        // Initialize tooltips
        document.addEventListener('DOMContentLoaded', function() {
            const tooltipTriggerList = [].slice.call(document.querySelectorAll('[title]'));
            tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });
        });
    </script>
</body>
</html>