package com.example.Parking.Dto;

import jakarta.persistence.Column;

public class CancelRequest {


    private String slotCode;
    private String entryCode;

    public CancelRequest(String slotCode, String entryCode) {
        this.slotCode = slotCode;
        this.entryCode = entryCode;
    }

    public CancelRequest() {

    }

    public String getSlotCode() {
        return slotCode;
    }

    public void setSlotCode(String slotCode) {
        this.slotCode = slotCode;
    }

    public String getEntryCode() {
        return entryCode;
    }

    public void setEntryCode(String entryCode) {
        this.entryCode = entryCode;
    }
}
