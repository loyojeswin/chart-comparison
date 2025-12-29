package com.chartcomparison.pixijs.controller;

import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.io.IOException;
import java.nio.charset.StandardCharsets;

@Controller
public class ChartController {

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @GetMapping("/api/data/sample")
    @ResponseBody
    public ResponseEntity<String> getSampleData() throws IOException {
        Resource resource = new ClassPathResource("static/data/sales-data-sample.json");
        String content = new String(resource.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        return ResponseEntity.ok()
                .contentType(MediaType.APPLICATION_JSON)
                .body(content);
    }

    @GetMapping("/api/data/medium")
    @ResponseBody
    public ResponseEntity<String> getMediumData() throws IOException {
        Resource resource = new ClassPathResource("static/data/sales-data-medium.json");
        String content = new String(resource.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        return ResponseEntity.ok()
                .contentType(MediaType.APPLICATION_JSON)
                .body(content);
    }

    @GetMapping("/api/data/large")
    @ResponseBody
    public ResponseEntity<String> getLargeData() throws IOException {
        Resource resource = new ClassPathResource("static/data/sales-data-large.json");
        String content = new String(resource.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        return ResponseEntity.ok()
                .contentType(MediaType.APPLICATION_JSON)
                .body(content);
    }

    // Keep backward compatibility
    @GetMapping("/api/data/full")
    @ResponseBody
    public ResponseEntity<String> getFullData() throws IOException {
        Resource resource = new ClassPathResource("static/data/sales-data-large.json");
        String content = new String(resource.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        return ResponseEntity.ok()
                .contentType(MediaType.APPLICATION_JSON)
                .body(content);
    }
}
