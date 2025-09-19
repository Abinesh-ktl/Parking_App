package com.example.Parking.service;

import com.example.Parking.model.ParkingMasterSlot;
import com.example.Parking.model.ParkingSlot;
import com.example.Parking.repository.ParkingMasterSlotRepository;
import com.example.Parking.repository.slotRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class AdminService {
    @Autowired
    private ParkingMasterSlotRepository masterRepo;

    @Autowired
    private slotRepo slotRepo;



    public ParkingSlot releaseSlot(String entryCode) {
        ParkingSlot slot = slotRepo.findByEntryCode(entryCode);
        if (slot == null) {
            throw new RuntimeException("Invalid entry code");
        }

        // Get slotCode before deleting
        String slotCode = slot.getSlotCode();

        // Delete the booking
        slotRepo.delete(slot);

        // Reactivate master slot
        ParkingMasterSlot masterSlot = masterRepo.findBySlotCode(slotCode);
        if (masterSlot != null) {
            masterSlot.setIsActive(1);  // 1 = active
            masterRepo.save(masterSlot);
        }

        return slot;
    }


    public void addSlot(ParkingMasterSlot slot) {
        slot.setIsActive(1);
        masterRepo.save(slot);
    }

    public boolean validateEntry(String entryCode) {
//        ParkingSlot slot = slotRepo.findByEntryCode(entryCode);
//        String slotCode = slot.getEntryCode();
//
//        return slot != null && slot.getIsActive()==false;

        Optional<ParkingSlot> bookingopt= Optional.ofNullable(slotRepo.findByEntryCode(entryCode));
        if(bookingopt.isPresent())
        {
            ParkingSlot booking=bookingopt.get();
            booking.setValidated(true);
            slotRepo.save(booking);
            return true;
        }
        else
        {
            return false;
        }

    }

    public void deleteSlot(ParkingMasterSlot slot) {
        ParkingMasterSlot existing = masterRepo.findBySlotCode(slot.getSlotCode());
        if (existing != null) {
            existing.setIsActive(0); // Mark as inactive
            masterRepo.save(existing); // Save changes
        }
    }

    public void makeSlotAvailable(ParkingMasterSlot slot) {
        ParkingMasterSlot existing = masterRepo.findBySlotCode(slot.getSlotCode());
        if (existing != null) {
            existing.setIsActive(1); // Mark as inactive
            masterRepo.save(existing); // Save changes
        }
    }
    public List<ParkingMasterSlot> allAvailableSlot(ParkingMasterSlot slot) {
        if (slot.getIsActive() == -1) {
            // -1 or null means "All"
            return masterRepo.findByCampus(slot.getCampus());
        } else {
            // 0 = inactive, 1 = active
            return masterRepo.findByCampusAndIsActive(slot.getCampus(), slot.getIsActive());
        }
    }




}
