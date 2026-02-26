package lk.jiat.system.core.service;

import jakarta.ejb.Remote;
import lk.jiat.system.core.entity.Transaction;

@Remote
public interface TransactionService {
    void createTransaction (Transaction transaction);

}
