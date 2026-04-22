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

public class EmployeeFormStepDefinitions {

    private static final String BASE_URL = "http://localhost:8080/SpringMvcHelloWorld";
    private static final String TEST_USERNAME = "admin";
    private static final String TEST_PASSWORD = "password123";

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper();

    private String jwtToken;
    private HttpResponse<String> lastResponse;
    private Map<String, Object> lastResponseBody;
    private Long lastRegisteredEmployeeId;

    @Before
    public void setUp() throws IOException, InterruptedException {
        if (jwtToken != null) return;

        String loginPayload = objectMapper.writeValueAsString(
                Map.of("username", TEST_USERNAME, "password", TEST_PASSWORD));

        HttpRequest loginRequest = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/auth/login"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(loginPayload))
                .build();

        HttpResponse<String> loginResponse = httpClient.send(
                loginRequest, HttpResponse.BodyHandlers.ofString());

        @SuppressWarnings("unchecked")
        Map<String, Object> loginBody = objectMapper.readValue(loginResponse.body(),
                objectMapper.getTypeFactory().constructMapType(
                        Map.class, String.class, Object.class));

        jwtToken = (String) loginBody.get("token");
        assertNotNull(jwtToken, "Failed to obtain JWT token. Is the server running?");
    }

    @Given("the employee registration API is available")
    public void theEmployeeRegistrationApiIsAvailable() {
        assertNotNull(jwtToken, "JWT token should be available after setup");
    }

    @When("I fill in the employee form with the following data:")
    public void iFillInTheEmployeeFormWithTheFollowingData(DataTable dataTable)
            throws IOException, InterruptedException {

        Map<String, String> formData = dataTable.asMaps().get(0);

        java.util.HashMap<String, String> payload = new java.util.HashMap<>();
        payload.put("name",          formData.getOrDefault("name", ""));
        payload.put("email",         formData.getOrDefault("email", ""));
        payload.put("contactNumber", formData.getOrDefault("contactNumber", ""));
        payload.put("position",      formData.getOrDefault("position", ""));

        // Replace [empty] placeholder with actual empty string
        payload.replaceAll((k, v) -> "[empty]".equals(v) ? "" : v);

        String jsonPayload = objectMapper.writeValueAsString(payload);

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/employees"))
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + jwtToken)
                .POST(HttpRequest.BodyPublishers.ofString(jsonPayload))
                .build();

        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());

        String responseBody = lastResponse.body();
        assertNotNull(responseBody, "Response body was null");
        assertFalse(responseBody.isBlank(),
                "Server returned empty body. Status: " + lastResponse.statusCode());

        lastResponseBody = objectMapper.readValue(responseBody,
                objectMapper.getTypeFactory().constructMapType(
                        Map.class, String.class, Object.class));

        // Save the employee ID if registration succeeded, for use in delete steps
        if (lastResponse.statusCode() == 200 && lastResponseBody.containsKey("employee")) {
            @SuppressWarnings("unchecked")
            Map<String, Object> employee = (Map<String, Object>) lastResponseBody.get("employee");
            if (employee != null && employee.containsKey("id")) {
                lastRegisteredEmployeeId = ((Number) employee.get("id")).longValue();
            }
        }
    }

    @And("I delete the last registered employee")
    public void iDeleteTheLastRegisteredEmployee() throws IOException, InterruptedException {
        assertNotNull(lastRegisteredEmployeeId, "No employee ID available to delete");

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/employees/" + lastRegisteredEmployeeId))
                .header("Authorization", "Bearer " + jwtToken)
                .DELETE()
                .build();

        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());

        String responseBody = lastResponse.body();
        assertNotNull(responseBody, "Response body was null");
        assertFalse(responseBody.isBlank(),
                "Server returned empty body on delete. Status: " + lastResponse.statusCode());

        lastResponseBody = objectMapper.readValue(responseBody,
                objectMapper.getTypeFactory().constructMapType(
                        Map.class, String.class, Object.class));
    }

    @When("I try to delete employee with id {long}")
    public void iTryToDeleteEmployeeWithId(long id) throws IOException, InterruptedException {
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/employees/" + id))
                .header("Authorization", "Bearer " + jwtToken)
                .DELETE()
                .build();

        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());

        String responseBody = lastResponse.body();
        assertNotNull(responseBody, "Response body was null");
        assertFalse(responseBody.isBlank(),
                "Server returned empty body on delete. Status: " + lastResponse.statusCode());

        lastResponseBody = objectMapper.readValue(responseBody,
                objectMapper.getTypeFactory().constructMapType(
                        Map.class, String.class, Object.class));
    }

    @Then("the employee should be deleted successfully")
    public void theEmployeeShouldBeDeletedSuccessfully() {
        assertEquals(200, lastResponse.statusCode(),
                "Expected HTTP 200 but got " + lastResponse.statusCode() +
                ". Body: " + lastResponse.body());
        assertEquals("success", lastResponseBody.get("status"));
    }

    @Then("the delete should fail with not found error")
    public void theDeleteShouldFailWithNotFoundError() {
        assertEquals(404, lastResponse.statusCode(),
                "Expected HTTP 404 but got " + lastResponse.statusCode() +
                ". Body: " + lastResponse.body());
        assertEquals("error", lastResponseBody.get("status"));
    }

    @Then("the employee should be registered successfully")
    public void theEmployeeShouldBeRegisteredSuccessfully() {
        assertEquals(200, lastResponse.statusCode(),
                "Expected HTTP 200 but got " + lastResponse.statusCode() +
                ". Body: " + lastResponse.body());
        assertEquals("success", lastResponseBody.get("status"));
    }

    @Then("the registration should fail with validation errors")
    public void theRegistrationShouldFailWithValidationErrors() {
        assertEquals(400, lastResponse.statusCode(),
                "Expected HTTP 400 but got " + lastResponse.statusCode() +
                ". Body: " + lastResponse.body());
        assertEquals("error", lastResponseBody.get("status"));
    }

    @And("the response should contain the employee name {string}")
    public void theResponseShouldContainTheEmployeeName(String expectedName) {
        @SuppressWarnings("unchecked")
        Map<String, Object> employee = (Map<String, Object>) lastResponseBody.get("employee");
        assertNotNull(employee, "Response should contain an 'employee' object");
        assertEquals(expectedName, employee.get("name"));
    }

    @And("the error response should contain a message for field {string}")
    public void theErrorResponseShouldContainAMessageForField(String fieldName) {
        @SuppressWarnings("unchecked")
        Map<String, String> errors = (Map<String, String>) lastResponseBody.get("errors");
        assertNotNull(errors, "Response should contain an 'errors' map");
        assertTrue(errors.containsKey(fieldName),
                "Errors should include field '" + fieldName + "', but got: " + errors.keySet());
    }
}