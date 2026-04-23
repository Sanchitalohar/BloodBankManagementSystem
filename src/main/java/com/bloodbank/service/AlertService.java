package com.bloodbank.service;

import com.bloodbank.model.BloodStock;
import com.bloodbank.model.Donor;
import com.bloodbank.model.HospitalRequest;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

@Service
public class AlertService {
    
    private final ExecutorService emailExecutor = Executors.newFixedThreadPool(5);
    private final ExecutorService smsExecutor = Executors.newFixedThreadPool(5);
    
    public void sendLowStockAlert(BloodStock stock) {
        emailExecutor.submit(() -> {
            String message = String.format(
                "⚠️ LOW STOCK ALERT: Blood type %s has only %d units remaining. Threshold: %d units",
                stock.getBloodType().getType(),
                stock.getQuantityUnits(),
                stock.getMinThreshold()
            );
            sendEmailAlert("admin@bloodbank.com", "Low Stock Alert", message);
            System.out.println("[ALERT] " + message + " at " + LocalDateTime.now());
        });
    }
    
    public void sendCriticalAlert(BloodStock stock) {
        emailExecutor.submit(() -> {
            String message = String.format(
                "🔴 CRITICAL ALERT: Blood type %s is OUT OF STOCK! Immediate action required!",
                stock.getBloodType().getType()
            );
            sendEmailAlert("admin@bloodbank.com", "CRITICAL Stock Alert", message);
            sendEmailAlert("manager@bloodbank.com", "CRITICAL Stock Alert", message);
            System.out.println("[CRITICAL] " + message + " at " + LocalDateTime.now());
        });
    }
    
    public void notifyUrgentRequest(HospitalRequest request, Donor donor) {
        smsExecutor.submit(() -> {
            String message = String.format(
                "URGENT: Blood donation needed for %s blood type at %s. Please visit blood bank.",
                request.getBloodType().getType(),
                request.getHospitalName()
            );
            sendSMS(donor.getPhone(), message);
            System.out.println("[SMS] Notified " + donor.getName() + " at " + donor.getPhone());
        });
    }
    
    private void sendEmailAlert(String to, String subject, String message) {
        // Simulate email sending
        System.out.println("[EMAIL] To: " + to + " | Subject: " + subject + " | Message: " + message);
        // In production, use JavaMailSender
    }
    
    private void sendSMS(String phone, String message) {
        // Simulate SMS sending
        System.out.println("[SMS] To: " + phone + " | Message: " + message);
        // In production, use SMS gateway API
    }
}