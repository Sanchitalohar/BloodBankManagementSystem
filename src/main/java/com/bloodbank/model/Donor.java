package com.bloodbank.model;

import javax.persistence.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "donors")
public class Donor {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    @Column(nullable = false)
    private String name;
    
    @ManyToOne
    @JoinColumn(name = "blood_type_id")
    private BloodType bloodType;
    
    private String phone;
    private String email;
    
    @Column(name = "last_donation_date")
    private LocalDate lastDonationDate;
    
    @Column(name = "is_eligible")
    private boolean eligible = true;
    
    @OneToMany(mappedBy = "donor", cascade = CascadeType.ALL)
    private List<Appointment> appointments = new ArrayList<>();
    
    public Donor() {}
    
    public Donor(String name, BloodType bloodType, String phone, String email) {
        this.name = name;
        this.bloodType = bloodType;
        this.phone = phone;
        this.email = email;
    }
    
    // Getters
    public int getId() { return id; }
    public String getName() { return name; }
    public BloodType getBloodType() { return bloodType; }
    public String getPhone() { return phone; }
    public String getEmail() { return email; }
    public LocalDate getLastDonationDate() { return lastDonationDate; }
    public boolean isEligible() { return eligible; }
    public List<Appointment> getAppointments() { return appointments; }
    
    // Setters
    public void setId(int id) { this.id = id; }
    public void setName(String name) { this.name = name; }
    public void setBloodType(BloodType bloodType) { this.bloodType = bloodType; }
    public void setPhone(String phone) { this.phone = phone; }
    public void setEmail(String email) { this.email = email; }
    
    public void setLastDonationDate(LocalDate lastDonationDate) {
        this.lastDonationDate = lastDonationDate;
        if (lastDonationDate != null) {
            this.eligible = lastDonationDate.plusDays(90).isBefore(LocalDate.now());
        }
    }
    
    public void setEligible(boolean eligible) { this.eligible = eligible; }
    public void setAppointments(List<Appointment> appointments) { this.appointments = appointments; }
}