package com.utkarsh.doctorapp.model;

import java.math.BigDecimal;

public class Doctor {
    private long id;
    private String fullName, specialization, qualification, bio;
    private BigDecimal consultationFee;
    private boolean active;

    public Doctor(long id, String fullName, String specialization, String qualification, BigDecimal consultationFee, String bio) {
        this(id, fullName, specialization, qualification, consultationFee, bio, true);
    }
    public Doctor(long id, String fullName, String specialization, String qualification, BigDecimal consultationFee, String bio, boolean active) {
        this.id = id; this.fullName = fullName; this.specialization = specialization;
        this.qualification = qualification; this.consultationFee = consultationFee; this.bio = bio; this.active = active;
    }
    public long getId() { return id; }
    public String getFullName() { return fullName; }

    /** Returns up to two initials, ignoring common titles such as Dr. */
    public String getInitials() {
        if (fullName == null || fullName.isBlank()) {
            return "DR";
        }

        String name = fullName.trim().replaceFirst("(?i)^dr\\.?\\s*", "");
        String[] parts = name.split("\\s+");
        StringBuilder initials = new StringBuilder();

        for (String part : parts) {
            if (!part.isBlank()) {
                initials.append(Character.toUpperCase(part.charAt(0)));
                if (initials.length() == 2) {
                    break;
                }
            }
        }

        return initials.length() == 0 ? "DR" : initials.toString();
    }
    public String getSpecialization() { return specialization; }
    public String getQualification() { return qualification; }
    public BigDecimal getConsultationFee() { return consultationFee; }
    public String getBio() { return bio; }
    public boolean isActive() { return active; }
}
