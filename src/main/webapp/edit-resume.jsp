<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Resume - Online CV Builder</title>
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        .section-card {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 25px;
            background: #fff;
        }
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        .form-label {
            font-weight: 500;
        }
        .template-preview {
            border: 2px solid #ddd;
            border-radius: 5px;
            transition: all 0.3s;
            cursor: pointer;
        }
        .template-preview:hover {
            border-color: #3498db;
        }
        .template-preview.selected {
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.3);
        }
    </style>
</head>
<body>
    <div class="container py-5">
        <div class="row">
            <div class="col-lg-8 mx-auto">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1>Edit Resume</h1>
                    <a href="dashboard.jsp" class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                    </a>
                </div>
                
                <form id="resumeForm" action="resume" method="post">
                    <input type="hidden" name="action" value="${empty resume.id ? 'create' : 'update'}">
                    <input type="hidden" name="resumeId" value="${resume.id}">
                    
                    <!-- Personal Information Section -->
                    <div class="section-card">
                        <div class="section-header">
                            <h3><i class="fas fa-user me-2"></i>Personal Information</h3>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Full Name</label>
                                <input type="text" name="fullName" class="form-control" 
                                       value="${resume.fullName}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Profession</label>
                                <input type="text" name="profession" class="form-control" 
                                       value="${resume.profession}" required>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" name="email" class="form-control" 
                                       value="${resume.email}">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phone</label>
                                <input type="tel" name="phone" class="form-control" 
                                       value="${resume.phone}">
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Address</label>
                            <input type="text" name="address" class="form-control" 
                                   value="${resume.address}">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Summary</label>
                            <textarea name="summary" class="form-control" rows="4">${resume.summary}</textarea>
                        </div>
                    </div>
                    
                    <!-- Template Selection -->
                    <div class="section-card">
                        <div class="section-header">
                            <h3><i class="fas fa-palette me-2"></i>Choose Template</h3>
                        </div>
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <div class="template-preview ${resume.templateId == 1 ? 'selected' : ''}" 
                                     onclick="selectTemplate(1)">
                                    <img src="${pageContext.request.contextPath}/assets/images/template1-preview.jpg" 
                                         class="img-fluid">
                                    <div class="text-center mt-2">Professional</div>
                                    <input type="radio" name="templateId" value="1" 
                                           ${resume.templateId == 1 ? 'checked' : ''} class="d-none">
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="template-preview ${resume.templateId == 2 ? 'selected' : ''}" 
                                     onclick="selectTemplate(2)">
                                    <img src="${pageContext.request.contextPath}/assets/images/template2-preview.jpg" 
                                         class="img-fluid">
                                    <div class="text-center mt-2">Modern</div>
                                    <input type="radio" name="templateId" value="2" 
                                           ${resume.templateId == 2 ? 'checked' : ''} class="d-none">
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="template-preview ${resume.templateId == 3 ? 'selected' : ''}" 
                                     onclick="selectTemplate(3)">
                                    <img src="${pageContext.request.contextPath}/assets/images/template3-preview.jpg" 
                                         class="img-fluid">
                                    <div class="text-center mt-2">Creative</div>
                                    <input type="radio" name="templateId" value="3" 
                                           ${resume.templateId == 3 ? 'checked' : ''} class="d-none">
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Education Section -->
                    <div class="section-card">
                        <div class="section-header">
                            <h3><i class="fas fa-graduation-cap me-2"></i>Education</h3>
                            <button type="button" id="addEducation" class="btn btn-sm btn-primary">
                                <i class="fas fa-plus me-1"></i>Add Education
                            </button>
                        </div>
                        <div id="educationContainer">
                            <c:forEach var="edu" items="${resume.educationList}" varStatus="loop">
                                <div class="education-item mb-3 p-3 border rounded">
                                    <button type="button" class="btn btn-sm btn-danger float-end remove-field">×</button>
                                    <div class="mb-3">
                                        <label class="form-label">Degree</label>
                                        <input type="text" name="degree" class="form-control" 
                                               value="${edu.degree}" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Institution</label>
                                        <input type="text" name="institution" class="form-control" 
                                               value="${edu.institution}" required>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Year</label>
                                            <input type="text" name="year" class="form-control" 
                                                   value="${edu.year}" required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Description (Optional)</label>
                                            <input type="text" name="eduDescription" class="form-control" 
                                                   value="${edu.description}">
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                    
                    <!-- Experience Section -->
                    <div class="section-card">
                        <div class="section-header">
                            <h3><i class="fas fa-briefcase me-2"></i>Experience</h3>
                            <button type="button" id="addExperience" class="btn btn-sm btn-primary">
                                <i class="fas fa-plus me-1"></i>Add Experience
                            </button>
                        </div>
                        <div id="experienceContainer">
                            <c:forEach var="exp" items="${resume.experienceList}" varStatus="loop">
                                <div class="experience-item mb-3 p-3 border rounded">
                                    <button type="button" class="btn btn-sm btn-danger float-end remove-field">×</button>
                                    <div class="mb-3">
                                        <label class="form-label">Job Title</label>
                                        <input type="text" name="jobTitle" class="form-control" 
                                               value="${exp.jobTitle}" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Employer</label>
                                        <input type="text" name="employer" class="form-control" 
                                               value="${exp.employer}" required>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Start Date</label>
                                            <input type="text" name="startDate" class="form-control" 
                                                   value="${exp.startDate}" placeholder="MM/YYYY" required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">End Date</label>
                                            <input type="text" name="endDate" class="form-control" 
                                                   value="${exp.endDate}" placeholder="MM/YYYY or Present">
                                        </div>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Description</label>
                                        <textarea name="expDescription" class="form-control" rows="3">${exp.description}</textarea>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                    
                    <!-- Skills Section -->
                    <div class="section-card">
                        <div class="section-header">
                            <h3><i class="fas fa-tools me-2"></i>Skills</h3>
                            <button type="button" id="addSkill" class="btn btn-sm btn-primary">
                                <i class="fas fa-plus me-1"></i>Add Skill
                            </button>
                        </div>
                        <div id="skillsContainer">
                            <c:forEach var="skill" items="${resume.skills}" varStatus="loop">
                                <div class="skill-item mb-3 p-3 border rounded">
                                    <button type="button" class="btn btn-sm btn-danger float-end remove-field">×</button>
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Skill Name</label>
                                            <input type="text" name="skillName" class="form-control" 
                                                   value="${skill.skillName}" required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Proficiency (0-100)</label>
                                            <input type="number" name="proficiency" class="form-control" 
                                                   min="0" max="100" value="${skill.proficiency}" required>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                    
                    <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                        <button type="button" class="btn btn-secondary me-md-2" onclick="previewResume()">
                            <i class="fas fa-eye me-1"></i>Preview
                        </button>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save me-1"></i>Save Resume
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Preview Modal -->
    <div class="modal fade" id="previewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Resume Preview</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <iframe id="previewFrame" style="width:100%; height:600px; border:none;"></iframe>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" onclick="window.print()">
                        <i class="fas fa-print me-1"></i>Print
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/js/all.min.js"></script>
    <script>
        // Template selection
        function selectTemplate(templateId) {
            document.querySelectorAll('.template-preview').forEach(el => {
                el.classList.remove('selected');
            });
            document.querySelector(`.template-preview[onclick="selectTemplate(${templateId})"]`).classList.add('selected');
            document.querySelector(`input[name="templateId"][value="${templateId}"]`).checked = true;
        }
        
        // Preview functionality
        function previewResume() {
            const form = document.getElementById('resumeForm');
            const formData = new FormData(form);
            
            // Create a temporary form for preview
            const tempForm = document.createElement('form');
            tempForm.method = 'POST';
            tempForm.action = 'resume?action=preview';
            tempForm.style.display = 'none';
            
            // Copy all form data
            formData.forEach((value, key) => {
                const input = document.createElement('input');
                input.type = 'hidden';
                input.name = key;
                input.value = value;
                tempForm.appendChild(input);
            });
            
            document.body.appendChild(tempForm);
            tempForm.submit();
        }
        
        // Initialize dynamic fields from script.js
        document.addEventListener('DOMContentLoaded', function() {
            // This would be handled by the included script.js
        });
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
</body>
</html>