package com.cvbuilder.controller;

import com.cvbuilder.dao.ResumeDAO;
import com.cvbuilder.model.Resume;
import com.cvbuilder.model.Education;
import com.cvbuilder.model.Experience;
import com.cvbuilder.model.Skill;
import com.cvbuilder.util.PDFGenerator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/resume")
public class ResumeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        int userId = (int) session.getAttribute("userId");

        if (action == null) {
            // Show all resumes for the user
            List<Resume> resumes = ResumeDAO.getResumesByUserId(userId);
            request.setAttribute("resumes", resumes);
            request.getRequestDispatcher("dashboard.jsp").forward(request, response);
        } 
        else if ("view".equals(action)) {
            // View a specific resume
            int resumeId = Integer.parseInt(request.getParameter("id"));
            Resume resume = ResumeDAO.getResumeById(resumeId, userId);
            
            if (resume != null) {
                request.setAttribute("resume", resume);
                request.getRequestDispatcher("view-resume.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Resume not found or access denied");
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
            }
        } 
        else if ("download".equals(action)) {
            // Download resume as PDF
            int resumeId = Integer.parseInt(request.getParameter("id"));
            Resume resume = ResumeDAO.getResumeById(resumeId, userId);
            
            if (resume != null) {
                try {
                    ByteArrayOutputStream baos = PDFGenerator.generateResumePDF(resume);
                    
                    // Set response headers
                    response.setContentType("application/pdf");
                    response.setHeader("Content-Disposition", "attachment; filename=resume_" + resumeId + ".pdf");
                    response.setContentLength(baos.size());
                    
                    // Write PDF to response
                    OutputStream os = response.getOutputStream();
                    baos.writeTo(os);
                    os.flush();
                    os.close();
                } catch (Exception e) {
                    e.printStackTrace();
                    request.setAttribute("error", "Error generating PDF");
                    request.getRequestDispatcher("dashboard.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("error", "Resume not found or access denied");
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
            }
        } 
        else if ("delete".equals(action)) {
            // Delete a resume
            int resumeId = Integer.parseInt(request.getParameter("id"));
            boolean success = ResumeDAO.deleteResume(resumeId, userId);
            
            if (success) {
                session.setAttribute("success", "Resume deleted successfully");
            } else {
                session.setAttribute("error", "Failed to delete resume");
            }
            response.sendRedirect("resume");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            // Create new resume
            Resume resume = new Resume();
            resume.setUserId(userId);
            resume.setFullName(request.getParameter("fullName"));
            resume.setProfession(request.getParameter("profession"));
            resume.setEmail(request.getParameter("email"));
            resume.setPhone(request.getParameter("phone"));
            resume.setAddress(request.getParameter("address"));
            resume.setSummary(request.getParameter("summary"));
            resume.setTemplateId(Integer.parseInt(request.getParameter("templateId")));
            
            // Process education entries
            String[] degrees = request.getParameterValues("degree");
            String[] institutions = request.getParameterValues("institution");
            String[] years = request.getParameterValues("year");
            String[] eduDescriptions = request.getParameterValues("eduDescription");
            
            List<Education> educationList = new ArrayList<>();
            if (degrees != null) {
                for (int i = 0; i < degrees.length; i++) {
                    if (degrees[i] != null && !degrees[i].trim().isEmpty()) {
                        Education edu = new Education();
                        edu.setDegree(degrees[i]);
                        edu.setInstitution(institutions[i]);
                        edu.setYear(years[i]);
                        edu.setDescription(eduDescriptions[i]);
                        educationList.add(edu);
                    }
                }
            }
            resume.setEducationList(educationList);
            
            // Process experience entries
            String[] jobTitles = request.getParameterValues("jobTitle");
            String[] employers = request.getParameterValues("employer");
            String[] startDates = request.getParameterValues("startDate");
            String[] endDates = request.getParameterValues("endDate");
            String[] expDescriptions = request.getParameterValues("expDescription");
            
            List<Experience> experienceList = new ArrayList<>();
            if (jobTitles != null) {
                for (int i = 0; i < jobTitles.length; i++) {
                    if (jobTitles[i] != null && !jobTitles[i].trim().isEmpty()) {
                        Experience exp = new Experience();
                        exp.setJobTitle(jobTitles[i]);
                        exp.setEmployer(employers[i]);
                        exp.setStartDate(startDates[i]);
                        exp.setEndDate(endDates[i]);
                        exp.setDescription(expDescriptions[i]);
                        experienceList.add(exp);
                    }
                }
            }
            resume.setExperienceList(experienceList);
            
            // Process skills
            String[] skillNames = request.getParameterValues("skillName");
            String[] proficiencies = request.getParameterValues("proficiency");
            
            List<Skill> skills = new ArrayList<>();
            if (skillNames != null) {
                for (int i = 0; i < skillNames.length; i++) {
                    if (skillNames[i] != null && !skillNames[i].trim().isEmpty()) {
                        Skill skill = new Skill();
                        skill.setSkillName(skillNames[i]);
                        skill.setProficiency(Integer.parseInt(proficiencies[i]));
                        skills.add(skill);
                    }
                }
            }
            resume.setSkills(skills);
            
            // Save resume to database
            int resumeId = ResumeDAO.saveResume(resume);
            
            if (resumeId > 0) {
                session.setAttribute("success", "Resume saved successfully");
                response.sendRedirect("resume?action=view&id=" + resumeId);
            } else {
                request.setAttribute("error", "Failed to save resume");
                request.getRequestDispatcher("edit-resume.jsp").forward(request, response);
            }
        } 
        else if ("update".equals(action)) {
            // Update existing resume
            int resumeId = Integer.parseInt(request.getParameter("resumeId"));
            Resume resume = ResumeDAO.getResumeById(resumeId, userId);
            
            if (resume != null) {
                resume.setFullName(request.getParameter("fullName"));
                resume.setProfession(request.getParameter("profession"));
                resume.setEmail(request.getParameter("email"));
                resume.setPhone(request.getParameter("phone"));
                resume.setAddress(request.getParameter("address"));
                resume.setSummary(request.getParameter("summary"));
                resume.setTemplateId(Integer.parseInt(request.getParameter("templateId")));
                
             // Process education entries
                String[] degrees = request.getParameterValues("degree");
                String[] institutions = request.getParameterValues("institution");
                String[] years = request.getParameterValues("year");
                String[] eduDescriptions = request.getParameterValues("eduDescription");

                List<Education> educationList = new ArrayList<>();
                if (degrees != null) {
                    for (int i = 0; i < degrees.length; i++) {
                        if (degrees[i] != null && !degrees[i].trim().isEmpty()) {
                            Education edu = new Education();
                            edu.setDegree(degrees[i]);
                            edu.setInstitution(institutions[i]);
                            edu.setYear(years[i]);
                            edu.setDescription(eduDescriptions[i]);
                            educationList.add(edu);
                        }
                    }
                }
                resume.setEducationList(educationList);

                // Process experience entries
                String[] jobTitles = request.getParameterValues("jobTitle");
                String[] employers = request.getParameterValues("employer");
                String[] startDates = request.getParameterValues("startDate");
                String[] endDates = request.getParameterValues("endDate");
                String[] expDescriptions = request.getParameterValues("expDescription");

                List<Experience> experienceList = new ArrayList<>();
                if (jobTitles != null) {
                    for (int i = 0; i < jobTitles.length; i++) {
                        if (jobTitles[i] != null && !jobTitles[i].trim().isEmpty()) {
                            Experience exp = new Experience();
                            exp.setJobTitle(jobTitles[i]);
                            exp.setEmployer(employers[i]);
                            exp.setStartDate(startDates[i]);
                            exp.setEndDate(endDates[i]);
                            exp.setDescription(expDescriptions[i]);
                            experienceList.add(exp);
                        }
                    }
                }
                resume.setExperienceList(experienceList);

                // Process skills
                String[] skillNames = request.getParameterValues("skillName");
                String[] proficiencies = request.getParameterValues("proficiency");

                List<Skill> skills = new ArrayList<>();
                if (skillNames != null) {
                    for (int i = 0; i < skillNames.length; i++) {
                        if (skillNames[i] != null && !skillNames[i].trim().isEmpty()) {
                            Skill skill = new Skill();
                            skill.setSkillName(skillNames[i]);
                            skill.setProficiency(Integer.parseInt(proficiencies[i]));
                            skills.add(skill);
                        }
                    }
                }
                resume.setSkills(skills);
                boolean success = ResumeDAO.updateResume(resume);
                
                if (success) {
                    session.setAttribute("success", "Resume updated successfully");
                    response.sendRedirect("resume?action=view&id=" + resumeId);
                } else {
                    request.setAttribute("error", "Failed to update resume");
                    request.getRequestDispatcher("edit-resume.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("error", "Resume not found or access denied");
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
            }
        }
    }
}