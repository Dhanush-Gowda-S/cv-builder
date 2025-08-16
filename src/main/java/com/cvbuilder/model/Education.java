package com.cvbuilder.model;

import java.util.Objects;

public class Education {
    private int id;
    private int resumeId;
    private String degree;
    private String institution;
    private String year;
    private String description;

    // Default constructor
    public Education() {
    }

    // Parameterized constructor
    public Education(int resumeId, String degree, String institution, String year, String description) {
        this.resumeId = resumeId;
        this.degree = degree;
        this.institution = institution;
        this.year = year;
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

    public String getDegree() {
        return degree;
    }

    public void setDegree(String degree) {
        this.degree = degree;
    }

    public String getInstitution() {
        return institution;
    }

    public void setInstitution(String institution) {
        this.institution = institution;
    }

    public String getYear() {
        return year;
    }

    public void setYear(String year) {
        this.year = year;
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
        Education education = (Education) o;
        return id == education.id && 
               resumeId == education.resumeId && 
               Objects.equals(degree, education.degree) && 
               Objects.equals(institution, education.institution) && 
               Objects.equals(year, education.year) && 
               Objects.equals(description, education.description);
    }

    // hashCode() method
    @Override
    public int hashCode() {
        return Objects.hash(id, resumeId, degree, institution, year, description);
    }

    // toString() method
    @Override
    public String toString() {
        return "Education{" +
                "id=" + id +
                ", resumeId=" + resumeId +
                ", degree='" + degree + '\'' +
                ", institution='" + institution + '\'' +
                ", year='" + year + '\'' +
                ", description='" + description + '\'' +
                '}';
    }
}