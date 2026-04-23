package com.bloodbank.model;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "blood_stock")
public class BloodStock {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    @ManyToOne
    @JoinColumn(name = "blood_type_id")
    private BloodType bloodType;
    
    @Column(name = "quantity_units")
    private int quantityUnits;
    
    @Column(name = "min_threshold")
    private int minThreshold = 10;
    
    @Column(name = "last_updated")
    private LocalDateTime lastUpdated;
    
    public BloodStock() {}
    
    public BloodStock(BloodType bloodType, int quantityUnits) {
        this.bloodType = bloodType;
        this.quantityUnits = quantityUnits;
        this.lastUpdated = LocalDateTime.now();
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public BloodType getBloodType() { return bloodType; }
    public void setBloodType(BloodType bloodType) { this.bloodType = bloodType; }
    public int getQuantityUnits() { return quantityUnits; }
    public void setQuantityUnits(int quantityUnits) {
        this.quantityUnits = quantityUnits;
        this.lastUpdated = LocalDateTime.now();
    }
    public int getMinThreshold() { return minThreshold; }
    public void setMinThreshold(int minThreshold) { this.minThreshold = minThreshold; }
    public LocalDateTime getLastUpdated() { return lastUpdated; }
    public void setLastUpdated(LocalDateTime lastUpdated) { this.lastUpdated = lastUpdated; }
    
    public boolean isLowStock() {
        return quantityUnits <= minThreshold;
    }
    
    public boolean isCritical() {
        return quantityUnits == 0;
    }
    public String getStatus() {
        if (isCritical()) return "CRITICAL";
        if (isLowStock()) return "LOW";
        return "NORMAL";
    }
}