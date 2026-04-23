package com.bloodbank.controller;

import com.bloodbank.dao.BloodStockDAO;
import com.bloodbank.model.BloodStock;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/inventory")
public class InventoryController {
    
    @Autowired
    private BloodStockDAO bloodStockDAO;
    
    @GetMapping
    public String viewInventory(Model model) {
        List<BloodStock> inventory = bloodStockDAO.findAll();
        model.addAttribute("inventory", inventory);
        return "inventory";
    }
    
    // FIXED: This handles both adding and removing stock
    @PostMapping("/update")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> updateStock(
            @RequestParam String bloodType, 
            @RequestParam int quantity) {
        
        Map<String, Object> response = new HashMap<>();
        
        BloodStock stock = bloodStockDAO.findByBloodType(bloodType);
        
        if (stock == null) {
            response.put("success", false);
            response.put("message", "Blood type not found");
            return ResponseEntity.ok(response);
        }
        
        int newQuantity = stock.getQuantityUnits() + quantity;
        
        // Check if removing more than available
        if (quantity < 0 && newQuantity < 0) {
            response.put("success", false);
            response.put("message", "Cannot remove more than available stock!");
            return ResponseEntity.ok(response);
        }
        
        // Update stock
        stock.setQuantityUnits(newQuantity);
        bloodStockDAO.update(stock);
        
        response.put("success", true);
        response.put("message", "Stock updated successfully");
        response.put("newQuantity", newQuantity);
        
        System.out.println("Inventory update: " + bloodType + " " + 
            (quantity > 0 ? "+" : "") + quantity + " = " + newQuantity);
        
        return ResponseEntity.ok(response);
    }
    
    @GetMapping("/api/status")
    @ResponseBody
    public ResponseEntity<List<BloodStock>> getStockStatus() {
        return ResponseEntity.ok(bloodStockDAO.findAll());
    }
}