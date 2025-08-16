package com.cvbuilder.model;

import java.util.Objects;

public class Skill {
    private int id;
    private int resumeId;
    private String skillName;
    private int proficiency; // Scale of 1-100 or 1-5 depending on your UI

    // Default constructor
    public Skill() {
    }

    // Parameterized constructor
    public Skill(int resumeId, String skillName, int proficiency) {
        this.resumeId = resumeId;
        this.skillName = skillName;
        this.proficiency = proficiency;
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

    public String getSkillName() {
        return skillName;
    }

    public void setSkillName(String skillName) {
        this.skillName = skillName;
    }

    public int getProficiency() {
        return proficiency;
    }

    public void setProficiency(int proficiency) {
        // Ensure proficiency stays within bounds
        this.proficiency = Math.max(0, Math.min(100, proficiency));
    }

    // equals() method
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Skill skill = (Skill) o;
        return id == skill.id &&
               resumeId == skill.resumeId &&
               proficiency == skill.proficiency &&
               Objects.equals(skillName, skill.skillName);
    }

    // hashCode() method
    @Override
    public int hashCode() {
        return Objects.hash(id, resumeId, skillName, proficiency);
    }

    // toString() method
    @Override
    public String toString() {
        return "Skill{" +
               "id=" + id +
               ", resumeId=" + resumeId +
               ", skillName='" + skillName + '\'' +
               ", proficiency=" + proficiency +
               '}';
    }

    // Business logic methods
    public String getProficiencyLevel() {
        if (proficiency >= 80) return "Expert";
        if (proficiency >= 60) return "Advanced";
        if (proficiency >= 40) return "Intermediate";
        if (proficiency >= 20) return "Beginner";
        return "Novice";
    }

    public int getStarRating(int maxStars) {
        if (maxStars <= 0) return 0;
        return (int) Math.round((proficiency / 100.0) * maxStars);
    }
}