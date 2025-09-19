package com.example.Parking.model;

import jakarta.persistence.*;

@Entity
@Table(name = "parking_master_slot")
public class ParkingMasterSlot {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String campus;

    private String block;

    @Column(name = "slot_code")
    private String slotCode;

    @Column(name = "is_active")
    private int isActive; // 1 for active, 0 for inactive

    // Getters and setters

    public ParkingMasterSlot() {
        this.isActive = isActive;
    }

    public ParkingMasterSlot(int isActive) {
        this.isActive = isActive;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getCampus() {
        return campus;
    }

    public void setCampus(String campus) {
        this.campus = campus;
    }

    public String getBlock() {
        return block;
    }

    public void setBlock(String block) {
        this.block = block;
    }

    public String getSlotCode() {
        return slotCode;
    }

    public void setSlotCode(String slotCode) {
        this.slotCode = slotCode;
    }

    public int getIsActive() {
        return isActive;
    }

    public void setIsActive(int isActive) {
        this.isActive = isActive;
    }



}
