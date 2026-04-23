package com.bloodbank.model;

import javax.persistence.*;

@Entity
@Table(name = "blood_types")
public class BloodType {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    @Column(unique = true, nullable = false, length = 3)
    private String type;
    
    public BloodType() {}
    
    public BloodType(String type) {
        this.type = type;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    
    @Override
    public String toString() {
        return type;
    }
}