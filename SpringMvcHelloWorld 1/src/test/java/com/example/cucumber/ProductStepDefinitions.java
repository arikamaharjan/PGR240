package com.example.cucumber;

import com.fasterxml.jackson.databind.ObjectMapper;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

public class ProductStepDefinitions {

    private static final String BASE_URL = "http://localhost:8080/SpringMvcHelloWorld";
    private static final String USERNAME = "admin";
    private static final String PASSWORD = "password123";

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper();

    private String jwtToken;
    private HttpResponse<String> lastResponse;
    private Map<String, Object> lastResponseBody;
    private Long lastProductId;

    @Before
    public void setUp() throws IOException, InterruptedException {
        if (jwtToken != null) return;
        String loginPayload = objectMapper.writeValueAsString(
                Map.of("username", USERNAME, "password", PASSWORD));
        HttpRequest req = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/auth/login"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(loginPayload))
                .build();
        HttpResponse<String> res = httpClient.send(req, HttpResponse.BodyHandlers.ofString());
        @SuppressWarnings("unchecked")
        Map<String, Object> body = objectMapper.readValue(res.body(),
                objectMapper.getTypeFactory().constructMapType(Map.class, String.class, Object.class));
        jwtToken = (String) body.get("token");
        assertNotNull(jwtToken, "Failed to obtain JWT token. Is the server running?");
    }

    @Given("the product API is available")
    public void theProductApiIsAvailable() {
        assertNotNull(jwtToken, "JWT token should be available");
    }

    @When("I add a product with the following data:")
    public void iAddAProductWithTheFollowingData(DataTable dataTable)
            throws IOException, InterruptedException {

        Map<String, String> row = dataTable.asMaps().get(0);

        java.util.HashMap<String, Object> payload = new java.util.HashMap<>();
        payload.put("name",     clean(row.getOrDefault("name", "")));
        payload.put("title",    clean(row.getOrDefault("title", "")));
        payload.put("notes",    clean(row.getOrDefault("notes", "")));
        payload.put("imageUrl", row.getOrDefault("imageUrl", ""));

        String priceStr = row.getOrDefault("price", "").trim();
        payload.put("price", priceStr.isEmpty() ? null : Double.parseDouble(priceStr));

        String json = objectMapper.writeValueAsString(payload);
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/products"))
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + jwtToken)
                .POST(HttpRequest.BodyPublishers.ofString(json))
                .build();

        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
        lastResponseBody = parseBody(lastResponse.body());

        if (lastResponse.statusCode() == 200 && lastResponseBody.containsKey("product")) {
            @SuppressWarnings("unchecked")
            Map<String, Object> product = (Map<String, Object>) lastResponseBody.get("product");
            if (product != null && product.containsKey("id")) {
                lastProductId = ((Number) product.get("id")).longValue();
            }
        }
    }

    @Then("the product should be created successfully")
    public void theProductShouldBeCreatedSuccessfully() {
        assertEquals(200, lastResponse.statusCode(),
                "Expected 200 but got " + lastResponse.statusCode() + ". Body: " + lastResponse.body());
        assertEquals("success", lastResponseBody.get("status"));
    }

    @Then("the product creation should fail with validation errors")
    public void theProductCreationShouldFailWithValidationErrors() {
        assertEquals(400, lastResponse.statusCode(),
                "Expected 400 but got " + lastResponse.statusCode() + ". Body: " + lastResponse.body());
        assertEquals("error", lastResponseBody.get("status"));
    }

    @And("the response should contain the product name {string}")
    public void theResponseShouldContainTheProductName(String expectedName) {
        @SuppressWarnings("unchecked")
        Map<String, Object> product = (Map<String, Object>) lastResponseBody.get("product");
        assertNotNull(product, "Response should contain a 'product' object");
        assertEquals(expectedName, product.get("name"));
    }

    @And("the product error response should contain a message for field {string}")
    public void theProductErrorResponseShouldContainAMessageForField(String fieldName) {
        @SuppressWarnings("unchecked")
        Map<String, String> errors = (Map<String, String>) lastResponseBody.get("errors");
        assertNotNull(errors, "Response should contain an 'errors' map");
        assertTrue(errors.containsKey(fieldName),
                "Errors should include '" + fieldName + "', but got: " + errors.keySet());
    }

    @And("I delete the last created product")
    public void iDeleteTheLastCreatedProduct() throws IOException, InterruptedException {
        assertNotNull(lastProductId, "No product ID available to delete");
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/products/" + lastProductId))
                .header("Authorization", "Bearer " + jwtToken)
                .DELETE()
                .build();
        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
        lastResponseBody = parseBody(lastResponse.body());
    }

    @When("I try to delete product with id {long}")
    public void iTryToDeleteProductWithId(long id) throws IOException, InterruptedException {
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/products/" + id))
                .header("Authorization", "Bearer " + jwtToken)
                .DELETE()
                .build();
        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
        lastResponseBody = parseBody(lastResponse.body());
    }

    @Then("the product should be deleted successfully")
    public void theProductShouldBeDeletedSuccessfully() {
        assertEquals(200, lastResponse.statusCode(),
                "Expected 200 but got " + lastResponse.statusCode() + ". Body: " + lastResponse.body());
        assertEquals("success", lastResponseBody.get("status"));
    }

    @Then("the product delete should fail with not found error")
    public void theProductDeleteShouldFailWithNotFoundError() {
        assertEquals(404, lastResponse.statusCode(),
                "Expected 404 but got " + lastResponse.statusCode() + ". Body: " + lastResponse.body());
        assertEquals("error", lastResponseBody.get("status"));
    }

    private String clean(String value) {
        return "[empty]".equals(value) ? "" : value;
    }

    @SuppressWarnings("unchecked")
    private Map<String, Object> parseBody(String body) throws IOException {
        assertFalse(body == null || body.isBlank(),
                "Server returned empty body. Status: " + lastResponse.statusCode());
        return objectMapper.readValue(body,
                objectMapper.getTypeFactory().constructMapType(Map.class, String.class, Object.class));
    }
}