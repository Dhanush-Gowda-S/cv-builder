package com.cvbuilder.model;

import java.util.Objects;

public class Experience {
    private int id;
    private int resumeId;
    private String jobTitle;
    private String employer;
    private String startDate;
    private String endDate;
    private String description;

    // Default constructor
    public Experience() {
    }

    // Parameterized constructor
    public Experience(int resumeId, String jobTitle, String employer, 
                     String startDate, String endDate, String description) {
        this.resumeId = resumeId;
        this.jobTitle = jobTitle;
        this.employer = employer;
        this.startDate = startDate;
        this.endDate = endDate;
        this.description = description;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getResumeId() {
        return resumeId;
    }

    public void setResumeId(int resumeId) {
        this.resumeId = resumeId;
    }

    public String getJobTitle() {
        return jobTitle;
    }

    public void setJobTitle(String jobTitle) {
        this.jobTitle = jobTitle;
    }

    public String getEmployer() {
        return employer;
    }

    public void setEmployer(String employer) {
        this.employer = employer;
    }

    public String getStartDate() {
        return startDate;
    }

    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    public String getEndDate() {
        return endDate;
    }

    public void setEndDate(String endDate) {
        this.endDate = endDate;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    // equals() method
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Experience that = (Experience) o;
        return id == that.id &&
               resumeId == that.resumeId &&
               Objects.equals(jobTitle, that.jobTitle) &&
               Objects.equals(employer, that.employer) &&
               Objects.equals(startDate, that.startDate) &&
               Objects.equals(endDate, that.endDate) &&
               Objects.equals(description, that.description);
    }

    // hashCode() method
    @Override
    public int hashCode() {
        return Objects.hash(id, resumeId, jobTitle, employer, startDate, endDate, description);
    }

    // toString() method
    @Override
    public String toString() {
        return "Experience{" +
               "id=" + id +
               ", resumeId=" + resumeId +
               ", jobTitle='" + jobTitle + '\'' +
               ", employer='" + employer + '\'' +
               ", startDate='" + startDate + '\'' +
               ", endDate='" + endDate + '\'' +
               ", description='" + description + '\'' +
               '}';
    }

    // Business logic methods
    public String getDuration() {
        if (startDate == null || startDate.isEmpty()) {
            return "Present";
        }
        if (endDate == null || endDate.isEmpty()) {
            return startDate + " - Present";
        }
        return startDate + " - " + endDate;
    }

    public boolean isCurrent() {
        return endDate == null || endDate.isEmpty() || endDate.equalsIgnoreCase("Present");
    }
}