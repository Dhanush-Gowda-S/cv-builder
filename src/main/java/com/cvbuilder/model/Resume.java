package com.cvbuilder.model;

import java.sql.Timestamp;
import java.util.List;

public class Resume {
    private int id;
    private int userId;
    private int templateId;
    private String fullName;
    private String profession;
    private String email;
    private String phone;
    private String address;
    private String summary;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private List<Education> educationList;
    private List<Experience> experienceList;
    private List<Skill> skills;

    // Default constructor
    public Resume() {
    }

    // Constructor for creating new resume
    public Resume(int userId, int templateId) {
        this.userId = userId;
        this.templateId = templateId;
        this.fullName = "";
        this.profession = "";
        this.email = "";
        this.phone = "";
        this.address = "";
        this.summary = "";
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getTemplateId() {
        return templateId;
    }

    public void setTemplateId(int templateId) {
        this.templateId = templateId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getProfession() {
        return profession;
    }

    public void setProfession(String profession) {
        this.profession = profession;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getSummary() {
        return summary;
    }

    public void setSummary(String summary) {
        this.summary = summary;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public Timestamp getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }

    public List<Education> getEducationList() {
        return educationList;
    }

    public void setEducationList(List<Education> educationList) {
        this.educationList = educationList;
    }

    public List<Experience> getExperienceList() {
        return experienceList;
    }

    public void setExperienceList(List<Experience> experienceList) {
        this.experienceList = experienceList;
    }

    public List<Skill> getSkills() {
        return skills;
    }

    public void setSkills(List<Skill> skills) {
        this.skills = skills;
    }

    // Utility methods
    public boolean hasEducation() {
        return educationList != null && !educationList.isEmpty();
    }

    public boolean hasExperience() {
        return experienceList != null && !experienceList.isEmpty();
    }

    public boolean hasSkills() {
        return skills != null && !skills.isEmpty();
    }

    public String getFormattedPhone() {
        if (phone == null || phone.isEmpty()) {
            return "";
        }
        
        // Remove all non-digit characters
        String digitsOnly = phone.replaceAll("[^0-9]", "");
        
        // Handle Indian phone numbers (assumes 91 is country code)
        if (digitsOnly.length() >= 12 && digitsOnly.startsWith("91")) {
            return "+" + digitsOnly.substring(0, 2) + " " + digitsOnly.substring(2);
        }
        // Handle 10-digit numbers by adding +91
        else if (digitsOnly.length() == 10) {
            return "+91 " + digitsOnly;
        }
        // Return original if format doesn't match
        return phone;
    }

    @Override
    public String toString() {
        return "Resume{" +
               "id=" + id +
               ", userId=" + userId +
               ", templateId=" + templateId +
               ", fullName='" + fullName + '\'' +
               ", profession='" + profession + '\'' +
               ", email='" + email + '\'' +
               ", phone='" + phone + '\'' +
               ", address='" + address + '\'' +
               '}';
    }
}