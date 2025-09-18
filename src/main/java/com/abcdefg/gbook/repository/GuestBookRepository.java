package com.abcdefg.gbook.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.abcdefg.gbook.entity.GuestBook;

public interface GuestBookRepository extends JpaRepository<GuestBook, Integer>{

}
