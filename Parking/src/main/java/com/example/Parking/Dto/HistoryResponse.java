package com.example.Parking.Dto;

import java.time.LocalDate;
import java.time.LocalDateTime;

public class HistoryResponse {

    private String campus;
    private String slotCode;
    private LocalDate bookingDate;
    private LocalDateTime startTime;
    private LocalDateTime endTime;

    public HistoryResponse(String campus, String slotCode, LocalDate bookingDate, LocalDateTime startTime, LocalDateTime endTime) {
        this.campus = campus;
        this.slotCode = slotCode;
        this.bookingDate = bookingDate;
        this.startTime = startTime;
        this.endTime = endTime;
    }

    public String getCampus() {
        return campus;
    }

    public void setCampus(String campus) {
        this.campus = campus;
    }

    public String getSlotCode() {
        return slotCode;
    }

    public void setSlotCode(String slotCode) {
        this.slotCode = slotCode;
    }

    public LocalDate getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(LocalDate bookingDate) {
        this.bookingDate = bookingDate;
    }

    public LocalDateTime getStartTime() {
        return startTime;
    }

    public void setStartTime(LocalDateTime startTime) {
        this.startTime = startTime;
    }

    public LocalDateTime getEndTime() {
        return endTime;
    }

    public void setEndTime(LocalDateTime endTime) {
        this.endTime = endTime;
    }
}
