package com.bloodbank.controller;

import com.bloodbank.dao.BloodStockDAO;
import com.bloodbank.dao.DonorDAO;
import com.bloodbank.dao.HospitalRequestDAO;
import com.bloodbank.model.BloodStock;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class DashboardController {
    
    @Autowired
    private BloodStockDAO bloodStockDAO;
    
    @Autowired
    private DonorDAO donorDAO;
    
    @Autowired
    private HospitalRequestDAO requestDAO;
    
    @GetMapping("/dashboard")
    public String showDashboard(Model model, HttpSession session) {
        // Check if user is logged in
        if(session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        model.addAttribute("username", session.getAttribute("username"));
        model.addAttribute("role", session.getAttribute("role"));
        
        List<BloodStock> inventory = bloodStockDAO.findAll();
        model.addAttribute("inventory", inventory);
        model.addAttribute("totalDonors", donorDAO.findAll().size());
        model.addAttribute("pendingRequests", requestDAO.findPendingRequests().size());
        model.addAttribute("lowStockCount", bloodStockDAO.findLowStock().size());
        return "dashboard";
    }
    
    @GetMapping("/")
    public String home(HttpSession session) {
        if(session.getAttribute("loggedInUser") != null) {
            return "redirect:/dashboard";
        }
        return "redirect:/login";
    }
}