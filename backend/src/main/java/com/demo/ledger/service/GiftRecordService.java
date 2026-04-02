package com.demo.ledger.service;

import com.demo.ledger.entity.GiftRecord;
import com.demo.ledger.repository.GiftRecordRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Service
public class GiftRecordService {

    private final GiftRecordRepository repository;

    public GiftRecordService(GiftRecordRepository repository) {
        this.repository = repository;
    }

    public Page<GiftRecord> findAll(int page, int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by(Sort.Direction.DESC, "recordDate"));
        return repository.findAll(pageable);
    }

    public Page<GiftRecord> search(String name, String type, LocalDate startDate, LocalDate endDate, int page, int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by(Sort.Direction.DESC, "recordDate"));
        if (name != null && !name.trim().isEmpty()) {
            return repository.findByNameContaining(name.trim(), pageable);
        }
        if (type != null && !type.trim().isEmpty()) {
            return repository.findByType(type.trim(), pageable);
        }
        if (startDate != null && endDate != null) {
            return repository.findByRecordDateBetween(startDate, endDate, pageable);
        }
        return repository.findAll(pageable);
    }

    public GiftRecord findById(Long id) {
        return repository.findById(id).orElse(null);
    }

    public GiftRecord save(GiftRecord record) {
        return repository.save(record);
    }

    public void deleteById(Long id) {
        repository.deleteById(id);
    }

    public BigDecimal getSummary(LocalDate startDate, LocalDate endDate) {
        if (startDate == null || endDate == null) {
            return BigDecimal.ZERO;
        }
        List<GiftRecord> records = repository.findByRecordDateBetween(startDate, endDate);
        BigDecimal income = records.stream()
                .filter(r -> "income".equals(r.getType()))
                .map(GiftRecord::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal expense = records.stream()
                .filter(r -> "expense".equals(r.getType()))
                .map(GiftRecord::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        return income.subtract(expense);
    }
}
