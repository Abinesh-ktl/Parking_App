package com.example.Parking.controller;

import com.example.Parking.model.ParkingMasterSlot;
import com.example.Parking.model.ParkingSlot;
import com.example.Parking.service.AdminService;
import com.example.Parking.service.BookingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;


import java.util.List;

@Controller
public class AdminController {

    private static final Logger logger = LogManager.getLogger(AdminController.class);

    @Autowired
    private AdminService adminService;

    @GetMapping("/validateEntry")
    public String checkEntry() {
        return "validateEntry";
    }


    @GetMapping("/validateExist")
    public String showCancelBookingPage() {
        return "validateExist";
    }
    @GetMapping("/addSlotsPage")
    public String showAddSlotsPage() {
        return "addSlots";
    }

    @GetMapping("/deleteSlot")
    public String deleteSlot() {
        return "deleteSlot";
    }
    @GetMapping("/makeSlotAvailable")
    public String makeSlotAvailable() {
        return "makeSlotAvailable";
    }

    @PostMapping("/validateEntry")
    public String validateEntry(@RequestParam String entryCode, Model model) {
        boolean isValid =  adminService.validateEntry(entryCode);
        if (isValid) {
            model.addAttribute("message", "Entry code is valid. Allow vehicle entry.");
            model.addAttribute("messageType", "success");  // success or error
        } else {
            logger.warn("Invalid or already active entry code: {}", entryCode);
            model.addAttribute("message", "Invalid entry code or already active.");
            model.addAttribute("messageType", "error");
        }
        return "validateEntry";
    }

    @PostMapping("/validateExist")
    public String releaseSlot(@RequestParam String entryCode, Model model) {
        ParkingSlot released =  adminService.releaseSlot(entryCode);

        if (released != null) {
            model.addAttribute("message", "Slot released successfully!");
            model.addAttribute("messageType", "success");
        } else {
            logger.warn("Invalid or already active entry code: {}", entryCode);
            model.addAttribute("message", "Invalid entry code!");
            model.addAttribute("messageType", "error");
        }

        return "validateExist"; // forward back to same JSP with message
    }


    @PostMapping("/addSlot")
    public String addSlot(@ModelAttribute ParkingMasterSlot slot) {
        adminService.addSlot(slot);
        return "addSlotSuccess";
    }

    @PostMapping("/deleteSlot")
    public String deleteSlot(@ModelAttribute ParkingMasterSlot slot, Model model) {
        adminService.deleteSlot(slot);
        model.addAttribute("slot", slot);
        return "deleteConfirmation";
    }

    @PostMapping("/makeSlotAvailable")
    public String makeSlotAvailable(@ModelAttribute ParkingMasterSlot slot, Model model) {
        adminService.makeSlotAvailable(slot);
        model.addAttribute("slot", slot);
        return "AvailableConfirmation";
    }


    @GetMapping("/allAvailableSlot")
    public String allAvailableSlot(@ModelAttribute ParkingMasterSlot slot, Model model) {
        logger.info("Fetching all available slots");
        List<ParkingMasterSlot> availableSlots = adminService.allAvailableSlot(slot);
        model.addAttribute("availableSlots", availableSlots);
        return "allAvailableSlot"; // JSP name
    }







}
