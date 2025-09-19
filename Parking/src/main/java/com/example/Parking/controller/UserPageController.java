package com.example.Parking.controller;

import com.example.Parking.Dto.BookingRequest;
import com.example.Parking.Dto.CancelRequest;
import com.example.Parking.Dto.HistoryResponse;
import com.example.Parking.model.ParkingSlot;
import com.example.Parking.service.UserPageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
@Controller
public class UserPageController {

    @GetMapping("/cancelBookingPage")
    public String showCancelBookingPage() {
        return "cancelBookingPage";
    }

    @Autowired
    private UserPageService userPageService;
    @GetMapping("/history")
    public String getBookingHistory(@RequestParam String emp_id, Model model) {
        List<HistoryResponse> historyList = userPageService.getHistory(emp_id);
        model.addAttribute("history", historyList);
        return "history";
    }

    @PostMapping("/cancelBooking")
    public String cancelBooking(@ModelAttribute CancelRequest request, Model model) {
        userPageService.cancelBooking(request);
        model.addAttribute("message", "Booking cancelled successfully.");
        return "employeeDashboard";
    }


}





