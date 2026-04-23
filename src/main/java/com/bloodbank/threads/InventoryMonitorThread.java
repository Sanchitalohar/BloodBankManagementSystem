package com.bloodbank.threads;

import com.bloodbank.dao.BloodStockDAO;
import com.bloodbank.model.BloodStock;
import com.bloodbank.service.AlertService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import javax.annotation.PostConstruct;
import javax.annotation.PreDestroy;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

@Component
public class InventoryMonitorThread {
    
    @Autowired
    private BloodStockDAO bloodStockDAO;
    
    @Autowired
    private AlertService alertService;
    
    private ScheduledExecutorService scheduler;
    
    @PostConstruct
    public void startMonitoring() {
        scheduler = Executors.newScheduledThreadPool(2);
        scheduler.scheduleAtFixedRate(() -> {
            try {
                List<BloodStock> inventory = bloodStockDAO.findAll();
                for (BloodStock stock : inventory) {
                    if (stock.isCritical()) {
                        alertService.sendCriticalAlert(stock);
                    } else if (stock.isLowStock()) {
                        alertService.sendLowStockAlert(stock);
                    }
                }
                System.out.println("[MONITOR] Inventory checked at " + new java.util.Date());
            } catch (Exception e) {
                System.err.println("Error in inventory monitoring: " + e.getMessage());
            }
        }, 0, 30, TimeUnit.SECONDS);
        
        System.out.println("Inventory Monitor Thread Started");
    }
    
    @PreDestroy
    public void stopMonitoring() {
        if (scheduler != null) {
            scheduler.shutdown();
        }
        System.out.println("Inventory Monitor Thread Stopped");
    }
}