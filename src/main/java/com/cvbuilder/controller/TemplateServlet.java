package com.cvbuilder.controller;

import com.cvbuilder.dao.ResumeDAO;
import com.cvbuilder.model.Resume;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/template")
public class TemplateServlet extends HttpServlet {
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

        if ("select".equals(action)) {
            // Show template selection page for a new resume
            request.getRequestDispatcher("select-template.jsp").forward(request, response);
        } 
        else if ("change".equals(action)) {
            // Change template for an existing resume
            int resumeId = Integer.parseInt(request.getParameter("resumeId"));
            Resume resume = ResumeDAO.getResumeById(resumeId, userId);
            
            if (resume != null) {
                request.setAttribute("resume", resume);
                request.getRequestDispatcher("change-template.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Resume not found or access denied");
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
            }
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

        if ("save".equals(action)) {
            // Save template selection for a new resume
            int templateId = Integer.parseInt(request.getParameter("templateId"));
            
            // Create a new empty resume with selected template
            Resume resume = new Resume();
            resume.setUserId(userId);
            resume.setTemplateId(templateId);
            
            // Set default values
            resume.setFullName("Your Name");
            resume.setProfession("Your Profession");
            
            int resumeId = ResumeDAO.saveResume(resume);
            
            if (resumeId > 0) {
                response.sendRedirect("edit-resume.jsp?id=" + resumeId);
            } else {
                request.setAttribute("error", "Failed to create resume");
                request.getRequestDispatcher("select-template.jsp").forward(request, response);
            }
        } 
        else if ("update".equals(action)) {
            // Update template for existing resume
            int resumeId = Integer.parseInt(request.getParameter("resumeId"));
            int templateId = Integer.parseInt(request.getParameter("templateId"));
            
            boolean success = ResumeDAO.updateTemplate(resumeId, userId, templateId);
            
            if (success) {
                session.setAttribute("success", "Template updated successfully");
                response.sendRedirect("resume?action=view&id=" + resumeId);
            } else {
                request.setAttribute("error", "Failed to update template");
                request.getRequestDispatcher("change-template.jsp").forward(request, response);
            }
        }
    }
}