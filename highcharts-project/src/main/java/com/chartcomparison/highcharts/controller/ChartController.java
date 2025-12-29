package com.chartcomparison.highcharts.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.io.IOException;
import java.io.InputStream;
import java.util.List;
import java.util.Map;

@Controller
public class ChartController {

    private final ObjectMapper objectMapper = new ObjectMapper();

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @GetMapping("/api/data/sample")
    @ResponseBody
    public List<Map<String, Object>> getSampleData() throws IOException {
        return loadDataFromFile("static/data/sales-data-sample.json");
    }

    @GetMapping("/api/data/medium")
    @ResponseBody
    public List<Map<String, Object>> getMediumData() throws IOException {
        return loadDataFromFile("static/data/sales-data-medium.json");
    }

    @GetMapping("/api/data/large")
    @ResponseBody
    public List<Map<String, Object>> getLargeData() throws IOException {
        return loadDataFromFile("static/data/sales-data-large.json");
    }

    // Keep backward compatibility
    @GetMapping("/api/data/full")
    @ResponseBody
    public List<Map<String, Object>> getFullData() throws IOException {
        return loadDataFromFile("static/data/sales-data-medium.json");
    }

    @SuppressWarnings("unchecked")
    private List<Map<String, Object>> loadDataFromFile(String filePath) throws IOException {
        ClassPathResource resource = new ClassPathResource(filePath);
        try (InputStream inputStream = resource.getInputStream()) {
            return objectMapper.readValue(inputStream, List.class);
        }
    }
}
