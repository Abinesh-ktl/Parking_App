package com.example.Parking.service;

import com.example.Parking.Dto.CancelRequest;
import com.example.Parking.Dto.HistoryResponse;
import com.example.Parking.model.ParkingMasterSlot;
import com.example.Parking.model.ParkingSlot;
import com.example.Parking.repository.ParkingMasterSlotRepository;
import com.example.Parking.repository.slotRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
@Service
public class UserPageService {


    @Autowired
    private slotRepo repo;
    @Autowired
    private ParkingMasterSlotRepository repository;
    public List<HistoryResponse> getHistory(String empId) {

      return repo.findBookingHistoryByEmployeeId(empId);

    }



    @Transactional
    public void cancelBooking(CancelRequest request) {

        ParkingMasterSlot slot = repository.findBySlotCode(request.getSlotCode());
        if (slot != null) {
            slot.setIsActive(1); // assuming 1 = active, 0 = inactive
            repository.save(slot);
        } else {
            throw new RuntimeException("Slot not found for code: " + request.getSlotCode());
        }

        // Delete the booking
        repo.deleteByEntryCodeAndSlotCode(request.getEntryCode(), request.getSlotCode());
    }
}
