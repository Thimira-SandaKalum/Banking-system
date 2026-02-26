package lk.jiat.system.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.system.core.entity.Transaction;
import lk.jiat.system.core.service.TransactionService;

@Stateless
public class TransactionServiceBean implements TransactionService {
    @PersistenceContext
    private EntityManager em;

    @Override
    public void createTransaction(Transaction transaction) {
        em.persist(transaction);
    }
}
