package com.bloodbank.controller;

import com.bloodbank.dao.BloodStockDAO;
import com.bloodbank.dao.BloodTypeDAO;
import com.bloodbank.dao.HospitalRequestDAO;
import com.bloodbank.model.BloodType;
import com.bloodbank.model.HospitalRequest;
import com.bloodbank.model.HospitalRequest.RequestStatus;
import com.bloodbank.model.HospitalRequest.UrgencyLevel;
import com.bloodbank.threads.UrgentRequestProcessor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/requests")
public class RequestController {
    
    @Autowired
    private HospitalRequestDAO requestDAO;
    
    @Autowired
    private BloodTypeDAO bloodTypeDAO;
    
    @Autowired
    private BloodStockDAO bloodStockDAO;
    
    @Autowired
    private UrgentRequestProcessor urgentProcessor;
    
    @GetMapping
    public String viewRequests(Model model) {
        List<HospitalRequest> requests = requestDAO.findAll();
        List<BloodType> bloodTypes = bloodTypeDAO.findAll();
        
        System.out.println("=== DEBUG ===");
        System.out.println("Requests found: " + (requests != null ? requests.size() : 0));
        System.out.println("Blood types found: " + (bloodTypes != null ? bloodTypes.size() : 0));
        
        model.addAttribute("requests", requests);
        model.addAttribute("bloodTypes", bloodTypes);
        return "requests";
    }
    
    @PostMapping("/create")
    public String createRequest(@RequestParam String hospitalName,
                                @RequestParam int bloodTypeId,
                                @RequestParam int quantity,
                                @RequestParam String urgencyLevel) {
        
        System.out.println("=== CREATE REQUEST ===");
        System.out.println("Hospital: " + hospitalName);
        System.out.println("BloodTypeId: " + bloodTypeId);
        System.out.println("Quantity: " + quantity);
        System.out.println("Urgency: " + urgencyLevel);
        
        BloodType bloodType = bloodTypeDAO.findById(bloodTypeId);
        if (bloodType == null) {
            System.out.println("ERROR: Blood type not found!");
            return "redirect:/requests";
        }
        
        HospitalRequest request = new HospitalRequest();
        request.setHospitalName(hospitalName);
        request.setBloodType(bloodType);
        request.setQuantity(quantity);
        request.setUrgencyLevel(UrgencyLevel.valueOf(urgencyLevel));
        request.setStatus(RequestStatus.PENDING);
        
        requestDAO.save(request);
        System.out.println("Request saved with ID: " + request.getId());
        
        // If urgent, add to queue
        if (request.isUrgent()) {
            urgentProcessor.addUrgentRequest(request);
        }
        
        return "redirect:/requests";
    }
    
    @PostMapping("/fulfill")
    @ResponseBody
    public String fulfillRequest(@RequestParam int id) {
        System.out.println("=== FULFILL REQUEST ===");
        System.out.println("Request ID: " + id);
        
        HospitalRequest request = requestDAO.findById(id);
        if (request == null) {
            System.out.println("ERROR: Request not found!");
            return "failed";
        }
        
        if (request.getStatus() != RequestStatus.PENDING) {
            System.out.println("ERROR: Request is not pending! Status: " + request.getStatus());
            return "failed";
        }
        
        // Check if enough stock is available
        String bloodType = request.getBloodType().getType();
        int currentStock = bloodStockDAO.findByBloodType(bloodType).getQuantityUnits();
        
        System.out.println("Blood Type: " + bloodType);
        System.out.println("Requested Quantity: " + request.getQuantity());
        System.out.println("Current Stock: " + currentStock);
        
        if (currentStock >= request.getQuantity()) {
            // Deduct stock
            boolean success = bloodStockDAO.deductStock(bloodType, request.getQuantity());
            if (success) {
                request.setStatus(RequestStatus.FULFILLED);
                requestDAO.update(request);
                System.out.println("SUCCESS: Request fulfilled!");
                return "success";
            } else {
                System.out.println("ERROR: Failed to deduct stock");
                return "failed";
            }
        } else {
            System.out.println("ERROR: Insufficient stock! Need: " + request.getQuantity() + ", Available: " + currentStock);
            return "failed";
        }
    }
    
    @PostMapping("/cancel")
    @ResponseBody
    public String cancelRequest(@RequestParam int id) {
        System.out.println("=== CANCEL REQUEST ===");
        System.out.println("Request ID: " + id);
        
        HospitalRequest request = requestDAO.findById(id);
        if (request == null) {
            System.out.println("ERROR: Request not found!");
            return "failed";
        }
        
        if (request.getStatus() != RequestStatus.PENDING) {
            System.out.println("ERROR: Request is not pending! Status: " + request.getStatus());
            return "failed";
        }
        
        request.setStatus(RequestStatus.CANCELLED);
        requestDAO.update(request);
        System.out.println("SUCCESS: Request cancelled!");
        return "success";
    }
}