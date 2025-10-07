package com.sygroup.gmc.achievement;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;

@SpringBootApplication(scanBasePackages = {"com.sygroup.gmc"})
@EnableDiscoveryClient
@MapperScan("com.sygroup.gmc.achievement.mapper")
public class AchievementApplication {
    
    public static void main(String[] args) {
        SpringApplication.run(AchievementApplication.class, args);
    }
}