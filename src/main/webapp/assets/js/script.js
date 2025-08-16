// Online CV Builder - Main JavaScript File
document.addEventListener('DOMContentLoaded', function() {
    // Initialize all components
    initFormValidations();
    initTemplateSelection();
    initDynamicFormFields();
    initPrintButton();
    initMobileMenu();
});

// ==================== FORM VALIDATION ====================
function initFormValidations() {
    // Registration Form Validation
    const registerForm = document.getElementById('registerForm');
    if (registerForm) {
        registerForm.addEventListener('submit', function(e) {
            const password = document.getElementById('password');
            const confirmPassword = document.getElementById('confirmPassword');
            
            if (password.value !== confirmPassword.value) {
                e.preventDefault();
                showAlert('Passwords do not match!', 'danger');
                confirmPassword.focus();
            }
            
            if (password.value.length < 8) {
                e.preventDefault();
                showAlert('Password must be at least 8 characters!', 'danger');
                password.focus();
            }
        });
    }

    // Login Form Validation
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        loginForm.addEventListener('submit', function(e) {
            const username = document.getElementById('username');
            const password = document.getElementById('password');
            
            if (username.value.trim() === '' || password.value.trim() === '') {
                e.preventDefault();
                showAlert('Please fill in all fields!', 'danger');
            }
        });
    }
}

// ==================== TEMPLATE SELECTION ====================
function initTemplateSelection() {
    const templateCards = document.querySelectorAll('.template-card');
    
    templateCards.forEach(function(card) {
        card.addEventListener('click', function() {
            // Remove selected class from all cards
            templateCards.forEach(function(c) {
                c.classList.remove('selected');
            });
            
            // Add selected class to clicked card
            this.classList.add('selected');
            
            // Update hidden input value
            const templateId = this.getAttribute('data-template-id');
            document.getElementById('templateId').value = templateId;
        });
    });
}

// ==================== DYNAMIC FORM FIELDS ====================
function initDynamicFormFields() {
    // Add Education Field
    const addEducationBtn = document.getElementById('addEducation');
    if (addEducationBtn) {
        addEducationBtn.addEventListener('click', function() {
            const container = document.getElementById('educationContainer');
            const html = `
                <div class="education-item mb-3 p-3 border rounded">
                    <button type="button" class="btn btn-sm btn-danger float-end remove-field">×</button>
                    <div class="mb-3">
                        <label class="form-label">Degree</label>
                        <input type="text" name="degree" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Institution</label>
                        <input type="text" name="institution" class="form-control" required>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Year</label>
                            <input type="text" name="year" class="form-control" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Description (Optional)</label>
                            <input type="text" name="eduDescription" class="form-control">
                        </div>
                    </div>
                </div>
            `;
            container.insertAdjacentHTML('beforeend', html);
        });
    }

    // Add Experience Field
    const addExperienceBtn = document.getElementById('addExperience');
    if (addExperienceBtn) {
        addExperienceBtn.addEventListener('click', function() {
            const container = document.getElementById('experienceContainer');
            const html = `
                <div class="experience-item mb-3 p-3 border rounded">
                    <button type="button" class="btn btn-sm btn-danger float-end remove-field">×</button>
                    <div class="mb-3">
                        <label class="form-label">Job Title</label>
                        <input type="text" name="jobTitle" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Employer</label>
                        <input type="text" name="employer" class="form-control" required>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Start Date</label>
                            <input type="text" name="startDate" class="form-control" placeholder="MM/YYYY" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">End Date</label>
                            <input type="text" name="endDate" class="form-control" placeholder="MM/YYYY or Present">
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <textarea name="expDescription" class="form-control" rows="3"></textarea>
                    </div>
                </div>
            `;
            container.insertAdjacentHTML('beforeend', html);
        });
    }

    // Add Skill Field
    const addSkillBtn = document.getElementById('addSkill');
    if (addSkillBtn) {
        addSkillBtn.addEventListener('click', function() {
            const container = document.getElementById('skillsContainer');
            const html = `
                <div class="skill-item mb-3 p-3 border rounded">
                    <button type="button" class="btn btn-sm btn-danger float-end remove-field">×</button>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Skill Name</label>
                            <input type="text" name="skillName" class="form-control" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Proficiency (0-100)</label>
                            <input type="number" name="proficiency" class="form-control" min="0" max="100" required>
                        </div>
                    </div>
                </div>
            `;
            container.insertAdjacentHTML('beforeend', html);
        });
    }

    // Remove Field Handler
    document.addEventListener('click', function(e) {
        if (e.target.classList.contains('remove-field')) {
            const parentDiv = e.target.closest('.education-item, .experience-item, .skill-item');
            if (parentDiv) {
                parentDiv.remove();
            }
        }
    });
}

// ==================== PRINT FUNCTIONALITY ====================
function initPrintButton() {
    const printBtn = document.getElementById('printBtn');
    if (printBtn) {
        printBtn.addEventListener('click', function() {
            window.print();
        });
    }
}

// ==================== MOBILE MENU ====================
function initMobileMenu() {
    const mobileMenuBtn = document.getElementById('mobileMenuBtn');
    const mobileMenu = document.getElementById('mobileMenu');
    
    if (mobileMenuBtn && mobileMenu) {
        mobileMenuBtn.addEventListener('click', function() {
            mobileMenu.classList.toggle('show');
        });
    }
}

// ==================== UTILITY FUNCTIONS ====================
function showAlert(message, type) {
    const alertContainer = document.getElementById('alertContainer') || document.body;
    const alertHtml = `
        <div class="alert alert-${type} alert-dismissible fade show" role="alert">
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    `;
    
    alertContainer.insertAdjacentHTML('afterbegin', alertHtml);
    
    // Auto-remove after 5 seconds
    setTimeout(function() {
        const alert = document.querySelector('.alert');
        if (alert) {
            alert.remove();
        }
    }, 5000);
}