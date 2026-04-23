package com.bloodbank.model;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "hospital_requests")
public class HospitalRequest {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    @Column(name = "hospital_name")
    private String hospitalName;
    
    @ManyToOne
    @JoinColumn(name = "blood_type_id")
    private BloodType bloodType;
    
    private int quantity;
    
    @Enumerated(EnumType.STRING)
    private UrgencyLevel urgencyLevel;
    
    @Column(name = "request_time")
    private LocalDateTime requestTime = LocalDateTime.now();
    
    @Enumerated(EnumType.STRING)
    private RequestStatus status = RequestStatus.PENDING;
    
    public enum UrgencyLevel {
        URGENT, HIGH, NORMAL
    }
    
    public enum RequestStatus {
        PENDING, PROCESSING, FULFILLED, CANCELLED
    }
    
    public HospitalRequest() {}
    
    public HospitalRequest(String hospitalName, BloodType bloodType, int quantity, UrgencyLevel urgencyLevel) {
        this.hospitalName = hospitalName;
        this.bloodType = bloodType;
        this.quantity = quantity;
        this.urgencyLevel = urgencyLevel;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getHospitalName() { return hospitalName; }
    public void setHospitalName(String hospitalName) { this.hospitalName = hospitalName; }
    public BloodType getBloodType() { return bloodType; }
    public void setBloodType(BloodType bloodType) { this.bloodType = bloodType; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public UrgencyLevel getUrgencyLevel() { return urgencyLevel; }
    public void setUrgencyLevel(UrgencyLevel urgencyLevel) { this.urgencyLevel = urgencyLevel; }
    public LocalDateTime getRequestTime() { return requestTime; }
    public void setRequestTime(LocalDateTime requestTime) { this.requestTime = requestTime; }
    public RequestStatus getStatus() { return status; }
    public void setStatus(RequestStatus status) { this.status = status; }
    
    public boolean isUrgent() {
        return urgencyLevel == UrgencyLevel.URGENT;
    }
}