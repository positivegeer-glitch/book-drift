package com.fuzzes.bookshare;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableScheduling
@MapperScan("com.fuzzes.bookshare.mapper")
public class CommunityBookShareApplication {

    public static void main(String[] args) {
        SpringApplication.run(CommunityBookShareApplication.class, args);
    }
}
