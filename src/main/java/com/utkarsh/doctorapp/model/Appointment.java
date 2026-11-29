package com.utkarsh.doctorapp.model;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;

public class Appointment {
    private long id, patientId, doctorId, slotId;
    private String patientName, patientEmail, doctorName, specialization, status;
    private Date slotDate;
    private Time startTime, endTime;
    private BigDecimal fee;
    private Timestamp bookedAt;

    public long getId() { return id; } public void setId(long v) { id=v; }
    public long getPatientId() { return patientId; } public void setPatientId(long v) { patientId=v; }
    public long getDoctorId() { return doctorId; } public void setDoctorId(long v) { doctorId=v; }
    public long getSlotId() { return slotId; } public void setSlotId(long v) { slotId=v; }
    public String getPatientName() { return patientName; } public void setPatientName(String v) { patientName=v; }
    public String getPatientEmail() { return patientEmail; } public void setPatientEmail(String v) { patientEmail=v; }
    public String getDoctorName() { return doctorName; } public void setDoctorName(String v) { doctorName=v; }
    public String getSpecialization() { return specialization; } public void setSpecialization(String v) { specialization=v; }
    public String getStatus() { return status; } public void setStatus(String v) { status=v; }
    public Date getSlotDate() { return slotDate; } public void setSlotDate(Date v) { slotDate=v; }
    public Time getStartTime() { return startTime; } public void setStartTime(Time v) { startTime=v; }
    public Time getEndTime() { return endTime; } public void setEndTime(Time v) { endTime=v; }
    public BigDecimal getFee() { return fee; } public void setFee(BigDecimal v) { fee=v; }
    public Timestamp getBookedAt() { return bookedAt; } public void setBookedAt(Timestamp v) { bookedAt=v; }
}