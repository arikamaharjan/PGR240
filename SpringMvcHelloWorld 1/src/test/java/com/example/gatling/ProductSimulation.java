package com.example.gatling;

import java.util.Iterator;
import java.util.Map;

import io.gatling.javaapi.core.*;
import io.gatling.javaapi.http.*;

import static io.gatling.javaapi.core.CoreDsl.*;
import static io.gatling.javaapi.http.HttpDsl.*;

public class ProductSimulation extends Simulation {

    private static final String[][] PRODUCT_DATA = {
            {"Glow Serum",     "Vitamin C Serum",     "1500", "Great for glowing skin",    "https://example.com/1.jpg"},
            {"Matte Lipstick", "Long Lasting Red",    "800",  "Smooth matte finish",       "https://example.com/2.jpg"},
            {"Sunscreen SPF50","Daily UV Protection", "1200", "Lightweight formula",       "https://example.com/3.jpg"},
            {"Sheet Mask",     "Hydrating Mask",      "300",  "Instant glow in 20 mins",   "https://example.com/4.jpg"},
            {"Foundation",     "Full Coverage Base",  "2000", "Natural skin finish",       "https://example.com/5.jpg"},
            {"Moisturizer",    "Deep Hydration Cream","950",  "24hr moisture lock",        "https://example.com/6.jpg"},
            {"Setting Spray",  "All Day Hold Spray",  "700",  "Locks makeup for 12 hours", "https://example.com/7.jpg"},
            {"Lip Gloss",      "Shiny Pink Gloss",    "450",  "Non-sticky formula",        "https://example.com/8.jpg"},
            {"Eye Cream",      "Anti-Dark Circle",    "1800", "Reduces puffiness",         "https://example.com/9.jpg"},
            {"Face Mist",      "Rose Water Mist",     "600",  "Refreshing all day",        "https://example.com/10.jpg"},
    };

    HttpProtocolBuilder httpProtocol = http
            .baseUrl("http://localhost:8080/SpringMvcHelloWorld")
            .acceptHeader("application/json")
            .contentTypeHeader("application/json");

    Iterator<Map<String, Object>> productFeeder = new Iterator<>() {
        private int index = 0;
        @Override public boolean hasNext() { return true; }
        @Override
        public Map<String, Object> next() {
            String[] row = PRODUCT_DATA[index % PRODUCT_DATA.length];
            index++;
            return Map.of(
                    "pName",     row[0],
                    "pTitle",    row[1],
                    "pPrice",    row[2],
                    "pNotes",    row[3],
                    "pImageUrl", row[4]
            );
        }
    };

    ScenarioBuilder productScenario = scenario("Add Products")
            .exec(
                    http("Login to Get JWT")
                            .post("/api/auth/login")
                            .header("Content-Type", "application/json")
                            .body(StringBody("{\"username\":\"admin\",\"password\":\"password123\"}"))
                            .check(status().is(200))
                            .check(jsonPath("$.token").saveAs("jwtToken"))
            )
            .exitHereIfFailed()
            .feed(productFeeder)
            .exec(
                    http("Create Product")
                            .post("/api/products")
                            .header("Authorization", "Bearer #{jwtToken}")
                            .body(StringBody(
                                    "{\"name\":\"#{pName}\"," +
                                    "\"title\":\"#{pTitle}\"," +
                                    "\"price\":#{pPrice}," +
                                    "\"notes\":\"#{pNotes}\"," +
                                    "\"imageUrl\":\"#{pImageUrl}\"}"
                            ))
                            .check(status().in(200, 201))
            );

    {
        setUp(
                productScenario.injectOpen(rampUsers(10).during(10))
        ).protocols(httpProtocol)
         .assertions(
                 global().responseTime().max().lt(5000),
                 global().successfulRequests().percent().gt(95.0)
         );
    }
}