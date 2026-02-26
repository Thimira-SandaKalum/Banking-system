package lk.jiat.system.core.service;

import jakarta.ejb.Remote;

import java.time.LocalDateTime;

@Remote
public interface fundTransferService {
    void normalFundTransfer(String sourceAccountNo, String destinationAccountNo, double amount);
    void scheduleFundTransfer(String sourceAccountNo, String destinationAccountNo, double amount, LocalDateTime dateTime);
}
