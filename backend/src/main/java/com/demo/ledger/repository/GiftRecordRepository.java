package com.demo.ledger.repository;

import com.demo.ledger.entity.GiftRecord;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.time.LocalDate;
import java.util.List;

public interface GiftRecordRepository extends JpaRepository<GiftRecord, Long> {

    Page<GiftRecord> findByRecordDateBetween(LocalDate start, LocalDate end, Pageable pageable);

    List<GiftRecord> findByRecordDateBetween(LocalDate start, LocalDate end);

    Page<GiftRecord> findByNameContaining(String name, Pageable pageable);

    Page<GiftRecord> findByType(String type, Pageable pageable);
}
