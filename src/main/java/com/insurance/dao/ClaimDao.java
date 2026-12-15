package com.insurance.dao;

import com.insurance.model.InsuranceClaim;
import java.util.List;

public interface ClaimDao {
    int save(InsuranceClaim claim);
    List<InsuranceClaim> findAll();
    InsuranceClaim findById(int claimId);
    List<InsuranceClaim> search(String keyword);
    int update(InsuranceClaim claim);
    int deleteById(int claimId);
}
