package com.bloodbank.threads;

import com.bloodbank.dao.DonorDAO;
import com.bloodbank.dao.HospitalRequestDAO;
import com.bloodbank.model.Donor;
import com.bloodbank.model.HospitalRequest;
import com.bloodbank.model.HospitalRequest.RequestStatus;
import com.bloodbank.service.AlertService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import javax.annotation.PostConstruct;
import javax.annotation.PreDestroy;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.LinkedBlockingQueue;

@Component
public class UrgentRequestProcessor {
    
    @Autowired
    private HospitalRequestDAO requestDAO;
    
    @Autowired
    private DonorDAO donorDAO;
    
    @Autowired
    private AlertService alertService;
    
    private final BlockingQueue<HospitalRequest> urgentQueue = new LinkedBlockingQueue<>();
    private ExecutorService consumers;
    private volatile boolean running = true;
    
    @PostConstruct
    public void startProcessors() {
        consumers = Executors.newFixedThreadPool(3);
        
        // Start 3 consumer threads
        for (int i = 0; i < 3; i++) {
            consumers.submit(() -> {
                while (running) {
                    try {
                        HospitalRequest request = urgentQueue.take();
                        processUrgentRequest(request);
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                        break;
                    }
                }
            });
        }
        
        System.out.println("Urgent Request Processor Started with 3 threads");
    }
    
    public void addUrgentRequest(HospitalRequest request) {
        if (request.isUrgent()) {
            urgentQueue.offer(request);
            System.out.println("[QUEUE] Urgent request added: " + request.getId());
        }
    }
    
    private void processUrgentRequest(HospitalRequest request) {
        System.out.println("[PROCESSING] Urgent request " + request.getId() + 
                           " for " + request.getBloodType().getType() + 
                           " blood at " + request.getHospitalName());
        
        // Update status to processing
        request.setStatus(RequestStatus.PROCESSING);
        requestDAO.update(request);
        
        // Find eligible donors with matching blood type
        java.util.List<Donor> donors = donorDAO.findByBloodType(request.getBloodType());
        
        // Notify donors in parallel
        donors.parallelStream().limit(10).forEach(donor -> {
            alertService.notifyUrgentRequest(request, donor);
        });
        
        System.out.println("[COMPLETED] Notified " + Math.min(donors.size(), 10) + 
                           " donors for request " + request.getId());
    }
    
    @PreDestroy
    public void stopProcessors() {
        running = false;
        if (consumers != null) {
            consumers.shutdownNow();
        }
        System.out.println("Urgent Request Processor Stopped");
    }
}