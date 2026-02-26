package lk.jiat.system.core.service;

import jakarta.ejb.Remote;
import lk.jiat.system.core.model.ScheduleInfo;

import java.time.LocalDateTime;

@Remote
public interface ScheduleTransferService {
    ScheduleInfo scheduleTransfer(String sourceAccountNo, String destinationAccountNo, double amount, LocalDateTime scheduleTime);
}
