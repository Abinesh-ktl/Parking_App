package com.example.Parking.repository;

import com.example.Parking.model.ParkingMasterSlot;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

@Repository
public interface ParkingMasterSlotRepository extends JpaRepository<ParkingMasterSlot, Long> {
    List<ParkingMasterSlot> findByCampusAndIsActive(String campus, int isActive);


    Page<ParkingMasterSlot> findByCampusAndIsActive(String campus, int isActive, Pageable pageable);

    ParkingMasterSlot findBySlotCode(String slotCode);


    ParkingMasterSlot findByIsActive(int i);

    List<ParkingMasterSlot> findByCampus(String campus);
}

