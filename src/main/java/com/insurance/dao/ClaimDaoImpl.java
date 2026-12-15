package com.insurance.dao;

import com.insurance.model.InsuranceClaim;
import java.sql.Date;
import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository
public class ClaimDaoImpl implements ClaimDao {
    private final JdbcTemplate jdbcTemplate;

    public ClaimDaoImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<InsuranceClaim> rowMapper = (rs, rowNum) -> {
        InsuranceClaim claim = new InsuranceClaim();
        claim.setClaimId(rs.getInt("claim_id"));
        claim.setPolicyNumber(rs.getString("policy_number"));
        claim.setCustomerName(rs.getString("customer_name"));
        claim.setClaimType(rs.getString("claim_type"));
        claim.setClaimAmount(rs.getBigDecimal("claim_amount"));
        Date date = rs.getDate("incident_date");
        claim.setIncidentDate(date == null ? null : date.toLocalDate());
        claim.setDescription(rs.getString("description"));
        claim.setClaimStatus(rs.getString("claim_status"));
        return claim;
    };

    @Override
    public int save(InsuranceClaim c) {
        String sql = "INSERT INTO insurance_claim " +
                "(policy_number, customer_name, claim_type, claim_amount, incident_date, description, claim_status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";
        return jdbcTemplate.update(sql, c.getPolicyNumber(), c.getCustomerName(), c.getClaimType(),
                c.getClaimAmount(), Date.valueOf(c.getIncidentDate()), c.getDescription(), "Pending");
    }

    @Override
    public List<InsuranceClaim> findAll() {
        return jdbcTemplate.query("SELECT * FROM insurance_claim ORDER BY claim_id DESC", rowMapper);
    }

    @Override
    public InsuranceClaim findById(int id) {
        List<InsuranceClaim> rows = jdbcTemplate.query(
                "SELECT * FROM insurance_claim WHERE claim_id = ?", rowMapper, id);
        return rows.isEmpty() ? null : rows.get(0);
    }

    @Override
    public List<InsuranceClaim> search(String keyword) {
        String value = "%" + keyword.trim() + "%";
        return jdbcTemplate.query(
                "SELECT * FROM insurance_claim WHERE CAST(claim_id AS CHAR) LIKE ? OR policy_number LIKE ? " +
                "OR customer_name LIKE ? ORDER BY claim_id DESC",
                rowMapper, value, value, value);
    }

    @Override
    public int update(InsuranceClaim c) {
        String sql = "UPDATE insurance_claim SET policy_number=?, customer_name=?, claim_type=?, " +
                "claim_amount=?, incident_date=?, description=?, claim_status=? WHERE claim_id=?";
        return jdbcTemplate.update(sql, c.getPolicyNumber(), c.getCustomerName(), c.getClaimType(),
                c.getClaimAmount(), Date.valueOf(c.getIncidentDate()), c.getDescription(),
                c.getClaimStatus(), c.getClaimId());
    }

    @Override
    public int deleteById(int id) {
        return jdbcTemplate.update("DELETE FROM insurance_claim WHERE claim_id = ?", id);
    }
}
