package com.example.Parking.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

@Service
public class EmailService {

    @Autowired
    private JavaMailSender mailSender;

    @Value("${spring.mail.username}")
    private String senderEmail;

    public void sendReminder(String to, String slotCode, LocalDateTime startTime) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(to);
        message.setFrom(senderEmail);
        message.setSubject("Parking Slot Reminder");
        message.setText("Reminder: Your parking slot " + slotCode +
                " starts at " + startTime +
                ". Please validate within 5 minutes of arrival.");
        mailSender.send(message);
    }


}
