package com.cvbuilder.dao;

import com.cvbuilder.model.Resume;
import com.cvbuilder.model.Education;
import com.cvbuilder.model.Experience;
import com.cvbuilder.model.Skill;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ResumeDAO {

    public static List<Resume> getResumesByUserId(int userId) {
        List<Resume> resumes = new ArrayList<>();
        String sql = "SELECT * FROM resumes WHERE user_id = ? ORDER BY updated_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Resume resume = new Resume();
                resume.setId(rs.getInt("id"));
                resume.setUserId(rs.getInt("user_id"));
                resume.setTemplateId(rs.getInt("template_id"));
                resume.setFullName(rs.getString("full_name"));
                resume.setProfession(rs.getString("profession"));
                resume.setEmail(rs.getString("email"));
                resume.setPhone(rs.getString("phone"));
                resume.setAddress(rs.getString("address"));
                resume.setSummary(rs.getString("summary"));
                resume.setCreatedAt(rs.getTimestamp("created_at"));
                resume.setUpdatedAt(rs.getTimestamp("updated_at"));
                
                resumes.add(resume);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return resumes;
    }

    public static Resume getResumeById(int resumeId, int userId) {
        Resume resume = null;
        String sql = "SELECT * FROM resumes WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, resumeId);
            stmt.setInt(2, userId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                resume = new Resume();
                resume.setId(rs.getInt("id"));
                resume.setUserId(rs.getInt("user_id"));
                resume.setTemplateId(rs.getInt("template_id"));
                resume.setFullName(rs.getString("full_name"));
                resume.setProfession(rs.getString("profession"));
                resume.setEmail(rs.getString("email"));
                resume.setPhone(rs.getString("phone"));
                resume.setAddress(rs.getString("address"));
                resume.setSummary(rs.getString("summary"));
                resume.setCreatedAt(rs.getTimestamp("created_at"));
                resume.setUpdatedAt(rs.getTimestamp("updated_at"));
                
                // Load education entries
                resume.setEducationList(getEducationByResumeId(resumeId));
                
                // Load experience entries
                resume.setExperienceList(getExperienceByResumeId(resumeId));
                
                // Load skills
                resume.setSkills(getSkillsByResumeId(resumeId));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return resume;
    }

    public static int saveResume(Resume resume) {
        String sql = "INSERT INTO resumes (user_id, template_id, full_name, profession, email, phone, address, summary) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        int generatedId = -1;
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setInt(1, resume.getUserId());
            stmt.setInt(2, resume.getTemplateId());
            stmt.setString(3, resume.getFullName());
            stmt.setString(4, resume.getProfession());
            stmt.setString(5, resume.getEmail());
            stmt.setString(6, resume.getPhone());
            stmt.setString(7, resume.getAddress());
            stmt.setString(8, resume.getSummary());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        generatedId = rs.getInt(1);
                        
                        // Save education entries
                        saveEducationList(generatedId, resume.getEducationList());
                        
                        // Save experience entries
                        saveExperienceList(generatedId, resume.getExperienceList());
                        
                        // Save skills
                        saveSkillList(generatedId, resume.getSkills());
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return generatedId;
    }

    public static boolean updateResume(Resume resume) {
        String sql = "UPDATE resumes SET template_id = ?, full_name = ?, profession = ?, email = ?, phone = ?, " +
                     "address = ?, summary = ? WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, resume.getTemplateId());
            stmt.setString(2, resume.getFullName());
            stmt.setString(3, resume.getProfession());
            stmt.setString(4, resume.getEmail());
            stmt.setString(5, resume.getPhone());
            stmt.setString(6, resume.getAddress());
            stmt.setString(7, resume.getSummary());
            stmt.setInt(8, resume.getId());
            stmt.setInt(9, resume.getUserId());
            
            // Update resume basic info
            boolean success = stmt.executeUpdate() > 0;
            
            if (success) {
                // Delete existing related records
                deleteResumeRelations(resume.getId());
                
                // Save new relations
                saveEducationList(resume.getId(), resume.getEducationList());
                saveExperienceList(resume.getId(), resume.getExperienceList());
                saveSkillList(resume.getId(), resume.getSkills());
            }
            
            return success;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean deleteResume(int resumeId, int userId) {
        String sql = "DELETE FROM resumes WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, resumeId);
            stmt.setInt(2, userId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Helper methods for related entities
    private static List<Education> getEducationByResumeId(int resumeId) throws SQLException {
        List<Education> educationList = new ArrayList<>();
        String sql = "SELECT * FROM education WHERE resume_id = ? ORDER BY year DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, resumeId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Education edu = new Education();
                edu.setId(rs.getInt("id"));
                edu.setResumeId(rs.getInt("resume_id"));
                edu.setDegree(rs.getString("degree"));
                edu.setInstitution(rs.getString("institution"));
                edu.setYear(rs.getString("year"));
                edu.setDescription(rs.getString("description"));
                
                educationList.add(edu);
            }
        }
        return educationList;
    }

    private static List<Experience> getExperienceByResumeId(int resumeId) throws SQLException {
        List<Experience> experienceList = new ArrayList<>();
        String sql = "SELECT * FROM experience WHERE resume_id = ? ORDER BY start_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, resumeId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Experience exp = new Experience();
                exp.setId(rs.getInt("id"));
                exp.setResumeId(rs.getInt("resume_id"));
                exp.setJobTitle(rs.getString("job_title"));
                exp.setEmployer(rs.getString("employer"));
                exp.setStartDate(rs.getString("start_date"));
                exp.setEndDate(rs.getString("end_date"));
                exp.setDescription(rs.getString("description"));
                
                experienceList.add(exp);
            }
        }
        return experienceList;
    }

    private static List<Skill> getSkillsByResumeId(int resumeId) throws SQLException {
        List<Skill> skills = new ArrayList<>();
        String sql = "SELECT * FROM skills WHERE resume_id = ? ORDER BY skill_name";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, resumeId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Skill skill = new Skill();
                skill.setId(rs.getInt("id"));
                skill.setResumeId(rs.getInt("resume_id"));
                skill.setSkillName(rs.getString("skill_name"));
                skill.setProficiency(rs.getInt("proficiency"));
                
                skills.add(skill);
            }
        }
        return skills;
    }

    private static void saveEducationList(int resumeId, List<Education> educationList) throws SQLException {
        String sql = "INSERT INTO education (resume_id, degree, institution, year, description) " +
                     "VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            for (Education edu : educationList) {
                stmt.setInt(1, resumeId);
                stmt.setString(2, edu.getDegree());
                stmt.setString(3, edu.getInstitution());
                stmt.setString(4, edu.getYear());
                stmt.setString(5, edu.getDescription());
                stmt.addBatch();
            }
            stmt.executeBatch();
        }
    }

    private static void saveExperienceList(int resumeId, List<Experience> experienceList) throws SQLException {
        String sql = "INSERT INTO experience (resume_id, job_title, employer, start_date, end_date, description) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            for (Experience exp : experienceList) {
                stmt.setInt(1, resumeId);
                stmt.setString(2, exp.getJobTitle());
                stmt.setString(3, exp.getEmployer());
                stmt.setString(4, exp.getStartDate());
                stmt.setString(5, exp.getEndDate());
                stmt.setString(6, exp.getDescription());
                stmt.addBatch();
            }
            stmt.executeBatch();
        }
    }

    private static void saveSkillList(int resumeId, List<Skill> skills) throws SQLException {
        String sql = "INSERT INTO skills (resume_id, skill_name, proficiency) VALUES (?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            for (Skill skill : skills) {
                stmt.setInt(1, resumeId);
                stmt.setString(2, skill.getSkillName());
                stmt.setInt(3, skill.getProficiency());
                stmt.addBatch();
            }
            stmt.executeBatch();
        }
    }

    private static void deleteResumeRelations(int resumeId) throws SQLException {
        String[] tables = {"education", "experience", "skills"};
        
        try (Connection conn = DBConnection.getConnection()) {
            for (String table : tables) {
                String sql = "DELETE FROM " + table + " WHERE resume_id = ?";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setInt(1, resumeId);
                    stmt.executeUpdate();
                }
            }
        }
    }

    public static boolean updateTemplate(int resumeId, int userId, int templateId) {
        String sql = "UPDATE resumes SET template_id = ? WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, templateId);
            stmt.setInt(2, resumeId);
            stmt.setInt(3, userId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}