package com.example.Parking.repository;


import com.example.Parking.Dto.HistoryResponse;
import com.example.Parking.model.ParkingSlot;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

@Repository
public interface slotRepo extends JpaRepository<ParkingSlot, Long> {

    @Query("SELECT s.slotCode FROM ParkingSlot s " +
            "WHERE s.campus = :campus AND s.bookingDate = :bookingDate " +
            "AND NOT (s.endTime <= :startTime OR s.startTime >= :endTime)")
    List<String> findBookedSlotCodes(@Param("campus") String campus,
                                     @Param("bookingDate") LocalDate bookingDate,
                                     @Param("startTime") LocalDateTime startTime,
                                     @Param("endTime") LocalDateTime endTime);


    ParkingSlot findByEntryCode(String entryCode);

    @Query("SELECT s FROM ParkingSlot s WHERE " +
            "s.campus = :campus AND " +
            "s.slotCode = :slotCode AND " +
            "s.bookingDate = :bookingDate AND " +
            "((:startTime < s.endTime) AND (:endTime > s.startTime))")
    List<ParkingSlot> findOverlappingBookings(
            @Param("campus") String campus,
            @Param("slotCode") String slotCode,
            @Param("bookingDate") LocalDate bookingDate,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime
    );

    void deleteByentryCode(String entryCode);

    @Query("SELECT new com.example.Parking.Dto.HistoryResponse(p.campus, p.slotCode, p.bookingDate, p.startTime, p.endTime) " +
            "FROM ParkingSlot p WHERE p.employeeId = :empId")
    List<HistoryResponse> findBookingHistoryByEmployeeId(@Param("empId") String empId);


    @Modifying
    @Query("DELETE FROM ParkingSlot p WHERE p.entryCode = :entryCode AND p.slotCode = :slotCode")
    void deleteByEntryCodeAndSlotCode(@Param("entryCode") String entryCode, @Param("slotCode") String slotCode);
}

