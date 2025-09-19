package com.example.Parking.controller;

import com.example.Parking.Dto.BookingRequest;
import com.example.Parking.model.ParkingMasterSlot;
import com.example.Parking.model.ParkingSlot;
import com.example.Parking.model.User;
import com.example.Parking.repository.UserRepository;
import com.example.Parking.service.BookingService;
import com.example.Parking.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;



import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

@Controller
public class BookingController {

    private static final Logger logger = LogManager.getLogger(BookingController.class);

    @Autowired
    private BookingService bookingService;

    @GetMapping("/searchSlot")
    public String searchSlotPage() {
        return "searchSlot";
    }

    @GetMapping("/available")
    public String getAvailableSlots(@RequestParam(required = false) String campus,
                                    @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
                                    @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime startTime,
                                    @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime endTime,
                                    @RequestParam(defaultValue = "0") int page,
                                    @RequestParam(defaultValue = "20") int size,
                                    Model model) {

        if (date != null && startTime != null && endTime != null) {
            if (date.isBefore(LocalDate.now())) {
                model.addAttribute("error", "Cannot book for a past date.");
            } else if (date.isEqual(LocalDate.now()) && startTime.isBefore(LocalTime.now())) {
                model.addAttribute("error", "Start time cannot be in the past.");
            } else if (endTime.isBefore(startTime) || endTime.equals(startTime)) {
                model.addAttribute("error", "End time must be after Start time.");
            } else {
                Page<ParkingMasterSlot> availableSlots = bookingService.getAvailableSlots(
                        campus, date, startTime, endTime, page, size
                );

                model.addAttribute("availableSlots", availableSlots.getContent()); // list to show
                model.addAttribute("currentPage", page);
                model.addAttribute("totalPages", availableSlots.getTotalPages());
            }
        }

        model.addAttribute("campus", campus);
        model.addAttribute("date", date);
        model.addAttribute("startTime", startTime);
        model.addAttribute("endTime", endTime);
        model.addAttribute("today", LocalDate.now());
        model.addAttribute("currentTime", LocalTime.now());

        return "available";
    }



    @PostMapping("/bookSlot")
    public String bookSlot(@RequestParam String slotCode,
                           @RequestParam String campus,
                           @RequestParam("bookingDate") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate bookingDate,
                           @RequestParam("startTime") @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime startTime,
                           @RequestParam("endTime") @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime endTime,
                           HttpServletRequest request,
                           Model model) {

        User user = (User) request.getSession().getAttribute("user");

        // Handle null (if session expired or not logged in)
        if (user == null) {
            model.addAttribute("error", "Session expired. Please log in again.");
            return "login";
        }


        BookingRequest bookingRequest = new BookingRequest();
        bookingRequest.setSlotCode(slotCode);
        bookingRequest.setCampus(campus);
        bookingRequest.setBookingDate(bookingDate);
        bookingRequest.setStartTime(startTime);
        bookingRequest.setEndTime(endTime);
        bookingRequest.setEmployeeId(user.getEmp_id());
        bookingRequest.setEmail(user.getEmail());

        logger.info("User {} attempting to book slot {} at campus {} on {}", user.getEmp_id(), slotCode, campus, bookingDate);

        ParkingSlot bookedSlot = bookingService.bookSlot(bookingRequest);

        logger.info("Slot {} booked successfully for user {} with entry code {}", slotCode, user.getEmp_id(), bookedSlot.getEntryCode());

        model.addAttribute("entryCode", bookedSlot.getEntryCode());
        model.addAttribute("slotCode", bookedSlot.getSlotCode());

        return "bookingSuccess";
    }


//    @PostMapping("/release")
//    public ResponseEntity<ParkingSlot> releaseSlot(@RequestParam String entryCode) {
//        ParkingSlot released = bookingService.releaseSlot(entryCode);
//        return ResponseEntity.ok(released);
//    }
//
    @PostMapping("/addSlots")
    public ResponseEntity<String> addSlots(@RequestBody List<ParkingMasterSlot> slots) {
        bookingService.addSlots(slots);
        return ResponseEntity.ok("All slots added successfully");
    }
}
