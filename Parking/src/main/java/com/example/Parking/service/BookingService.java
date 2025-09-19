package com.example.Parking.service;

import com.example.Parking.Dto.BookingRequest;
import com.example.Parking.model.ParkingMasterSlot;
import com.example.Parking.model.ParkingSlot;
import com.example.Parking.repository.ParkingMasterSlotRepository;
import com.example.Parking.repository.slotRepo;
import com.example.Parking.service.BookingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class  BookingService {

    @Autowired
    private ParkingMasterSlotRepository masterRepo;

    @Autowired
    private slotRepo slotRepo;


    public Page<ParkingMasterSlot> getAvailableSlots(String campus, LocalDate bookingDate, LocalTime startTime, LocalTime endTime, int page, int size) {
        LocalDateTime startDateTime = LocalDateTime.of(bookingDate, startTime);
        LocalDateTime endDateTime = LocalDateTime.of(bookingDate, endTime);

        Pageable pageable = PageRequest.of(page, size); // Use Spring Data pagination

        Page<ParkingMasterSlot> pagedAllSlots = masterRepo.findByCampusAndIsActive(campus, 1, pageable);
        List<String> bookedSlotCodes = slotRepo.findBookedSlotCodes(campus, bookingDate, startDateTime, endDateTime);

        List<ParkingMasterSlot> filteredSlots = pagedAllSlots.getContent().stream()
                .filter(slot -> !bookedSlotCodes.contains(slot.getSlotCode()))
                .toList();

        return new PageImpl<>(filteredSlots, pageable, pagedAllSlots.getTotalElements());
    }



    public ParkingSlot bookSlot(BookingRequest request) {
        LocalDateTime start = LocalDateTime.of(request.getBookingDate(), request.getStartTime()); //combing date and time
        LocalDateTime end = LocalDateTime.of(request.getBookingDate(), request.getEndTime());


        if (!end.isAfter(start)) {
            throw new IllegalArgumentException("End time must be after start time");
        }

        //Check if slot is already booked for this time
        List<ParkingSlot> overlappingBookings = slotRepo.findOverlappingBookings(
                request.getCampus(),
                request.getSlotCode(),
                request.getBookingDate(),
                start,
                end
        );

        if (!overlappingBookings.isEmpty()) {
            throw new IllegalStateException("Slot is already booked for the selected time range");
        }

        //Generate entry code
        String entryCode = UUID.randomUUID().toString().substring(0, 6).toUpperCase();

        //Create booking
        ParkingSlot slot = new ParkingSlot();
        slot.setCampus(request.getCampus());
        slot.setSlotCode(request.getSlotCode());
        slot.setEmployeeId(request.getEmployeeId());
        slot.setBookingDate(request.getBookingDate());
        slot.setEmail(request.getEmail());
        slot.setStartTime(start);
        slot.setEndTime(end);
        slot.setEntryCode(entryCode);
        slot.setBooked(true);
        slot.setIsActive(false);
        slot.setReminderSent(false);
        slot.setValidated(false);// slot in use

        //Update master slot to inactive
        ParkingMasterSlot masterSlot = masterRepo.findBySlotCode(request.getSlotCode());
        if (masterSlot != null) {
            masterSlot.setIsActive(0);
            masterRepo.save(masterSlot);
        }

        return slotRepo.save(slot);
    }


//    public ParkingSlot releaseSlot(String entryCode) {
//        ParkingSlot slot = slotRepo.findByEntryCode(entryCode);
//        if (slot == null) {
//            throw new RuntimeException("Invalid entry code");
//        }
//
//        // Get slotCode before deleting
//        String slotCode = slot.getSlotCode();
//
//        // Delete the booking
//        slotRepo.delete(slot);
//
//        // Reactivate master slot
//        ParkingMasterSlot masterSlot = masterRepo.findBySlotCode(slotCode);
//        if (masterSlot != null) {
//            masterSlot.setIsActive(1);  // 1 = active
//            masterRepo.save(masterSlot);
//        }
//
//        return slot;  // return deleted slot info for confirmation
//    }

//
//    public void addSlot(ParkingMasterSlot slot) {
//        slot.setIsActive(1);
//        masterRepo.save(slot);
//    }

    public void addSlots(List<ParkingMasterSlot> slots) {
        for (ParkingMasterSlot slot : slots) {
            slot.setIsActive(1); // force active status
        }
        masterRepo.saveAll(slots);
    }

//    public boolean validateEntry(String entryCode) {
//        ParkingSlot slot = slotRepo.findByEntryCode(entryCode);
//        String slotCode = slot.getEntryCode();
//
//        return slot != null && slot.getIsActive()==false;
//    }
}
