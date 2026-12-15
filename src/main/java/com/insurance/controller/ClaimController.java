package com.insurance.controller;

import com.insurance.dao.ClaimDao;
import com.insurance.model.InsuranceClaim;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Set;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/claims")
public class ClaimController {
    private static final Set<String> TYPES =
            Set.of("Accident", "Health", "Vehicle", "Property", "Other");
    private static final Set<String> STATUSES =
            Set.of("Pending", "Under Review", "Approved", "Rejected");

    private final ClaimDao claimDao;

    public ClaimController(ClaimDao claimDao) {
        this.claimDao = claimDao;
    }

    @GetMapping
    public String list(
            @RequestParam(name = "keyword", required = false) String keyword,
            Model model) {
        model.addAttribute("claims",
                keyword == null || keyword.isBlank() ? claimDao.findAll() : claimDao.search(keyword));
        model.addAttribute("keyword", keyword == null ? "" : keyword);
        return "claim-list";
    }

    @GetMapping("/new")
    public String newForm(Model model) {
        model.addAttribute("claim", new InsuranceClaim());
        model.addAttribute("formTitle", "Register New Claim");
        addFormOptions(model);
        return "claim-form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute("claim") InsuranceClaim claim, Model model) {
        String error = validate(claim, false);
        if (error != null) {
            model.addAttribute("errorMessage", error);
            model.addAttribute("formTitle", "Register New Claim");
            addFormOptions(model);
            return "claim-form";
        }
        try {
            claimDao.save(claim);
            return "redirect:/claims?success=created";
        } catch (DuplicateKeyException ex) {
            model.addAttribute("errorMessage", "That policy number already has a claim. Use a different policy number.");
            model.addAttribute("formTitle", "Register New Claim");
            addFormOptions(model);
            return "claim-form";
        }
    }

    @GetMapping("/view/{id}")
    public String view(@PathVariable int id, Model model) {
        InsuranceClaim claim = claimDao.findById(id);
        if (claim == null) return notFound(model);
        model.addAttribute("claim", claim);
        return "claim-details";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable int id, Model model) {
        InsuranceClaim claim = claimDao.findById(id);
        if (claim == null) return notFound(model);
        model.addAttribute("claim", claim);
        model.addAttribute("formTitle", "Update Claim");
        addFormOptions(model);
        return "claim-form";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute("claim") InsuranceClaim claim, Model model) {
        String error = validate(claim, true);
        if (error != null) {
            model.addAttribute("errorMessage", error);
            model.addAttribute("formTitle", "Update Claim");
            addFormOptions(model);
            return "claim-form";
        }
        if (claimDao.findById(claim.getClaimId()) == null) return notFound(model);
        try {
            claimDao.update(claim);
            return "redirect:/claims?success=updated";
        } catch (DuplicateKeyException ex) {
            model.addAttribute("errorMessage", "That policy number is already in use.");
            model.addAttribute("formTitle", "Update Claim");
            addFormOptions(model);
            return "claim-form";
        }
    }

    @PostMapping("/delete/{id}")
    public String delete(@PathVariable int id) {
        claimDao.deleteById(id);
        return "redirect:/claims?success=deleted";
    }

    private String validate(InsuranceClaim c, boolean updating) {
        if (updating && c.getClaimId() == null) return "Claim ID is missing.";
        if (blank(c.getPolicyNumber()) || blank(c.getCustomerName()) ||
                blank(c.getClaimType()) || blank(c.getDescription()) || c.getIncidentDate() == null ||
                c.getClaimAmount() == null) return "Please complete all required fields.";
        if (c.getPolicyNumber().length() > 30 || c.getCustomerName().length() > 100 ||
                c.getDescription().length() > 1000) return "One or more fields exceed the allowed length.";
        if (!TYPES.contains(c.getClaimType())) return "Select a valid claim type.";
        if (c.getClaimAmount().compareTo(BigDecimal.ZERO) <= 0) return "Claim amount must be greater than zero.";
        if (c.getIncidentDate().isAfter(LocalDate.now())) return "Incident date cannot be in the future.";
        if (updating && !STATUSES.contains(c.getClaimStatus())) return "Select a valid claim status.";
        return null;
    }

    private boolean blank(String value) { return value == null || value.trim().isEmpty(); }

    private void addFormOptions(Model model) {
        model.addAttribute("claimTypes", TYPES);
        model.addAttribute("claimStatuses", STATUSES);
    }

    private String notFound(Model model) {
        model.addAttribute("errorMessage", "The requested claim was not found.");
        return "error";
    }
}
