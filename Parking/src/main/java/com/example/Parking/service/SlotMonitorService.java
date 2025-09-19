package com.example.Parking.service;


import com.example.Parking.model.ParkingMasterSlot;
import com.example.Parking.model.ParkingSlot;
import com.example.Parking.repository.ParkingMasterSlotRepository;
import com.example.Parking.repository.slotRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class SlotMonitorService {


    @Autowired
    private EmailService emailService;
    @Autowired
    private slotRepo slotRepo;
    @Autowired
    private ParkingMasterSlotRepository masterSlotRepository;


    @Scheduled(fixedRate = 300000) // 5 min
    public void checkvalidate()
    {
        LocalDateTime now=LocalDateTime.now();
        List<ParkingSlot> bookings= slotRepo.findAll();
        for(ParkingSlot booking :bookings)
        {
            if(!booking.isValidated())
            {
                LocalDateTime startTime=booking.getStartTime();

                if(now.isAfter(startTime.plusMinutes(5)))
                {
                    ParkingMasterSlot slot=masterSlotRepository.findBySlotCode(booking.getSlotCode());
                    if(slot!=null)
                    {
                        slot.setIsActive(1);
                        masterSlotRepository.save(slot);
                    }
                    slotRepo.delete(booking);

                }
            }
        }

    }
    @Scheduled(fixedRate = 60000) // check every minute
    public void sendReminders() {
        LocalDateTime now = LocalDateTime.now();
        List<ParkingSlot> bookings = slotRepo.findAll();

        for (ParkingSlot booking : bookings) {
            if (!booking.isValidated()) {
                long minutesUntilStart = java.time.Duration.between(now, booking.getStartTime()).toMinutes();

                if (minutesUntilStart < 10 && !booking.isReminderSent()) {

                    if (booking.getEmail() != null) {
                        emailService.sendReminder(
                                booking.getEmail(),
                                booking.getSlotCode(),
                                booking.getStartTime()
                        );
                    }


                    booking.setReminderSent(true);
                    slotRepo.save(booking);
                }
            }
        }
    }




}
