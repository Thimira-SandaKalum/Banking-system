package lk.jiat.system.core.service;

import jakarta.ejb.Remote;

@Remote
public interface InterestService {
    void calculateInterest();
}
