Feature: Product Management
  As an admin of HISSI
  I want to manage beauty products
  So that I can add and remove products from the catalogue

  Scenario: Successfully add a new product
    Given the product API is available
    When I add a product with the following data:
      | name       | title           | price | notes              | imageUrl                    |
      | Glow Serum | Vitamin C Serum | 1500  | Great for glowing  | https://example.com/img.jpg |
    Then the product should be created successfully
    And the response should contain the product name "Glow Serum"

  Scenario: Fail to add product with missing name
    Given the product API is available
    When I add a product with the following data:
      | name | title           | price | notes             | imageUrl |
      |      | Vitamin C Serum | 1500  | Great for glowing |          |
    Then the product creation should fail with validation errors
    And the product error response should contain a message for field "name"

  Scenario: Fail to add product with missing title
    Given the product API is available
    When I add a product with the following data:
      | name       | title | price | notes             | imageUrl |
      | Glow Serum |       | 1500  | Great for glowing |          |
    Then the product creation should fail with validation errors
    And the product error response should contain a message for field "title"

  Scenario: Fail to add product with missing notes
    Given the product API is available
    When I add a product with the following data:
      | name       | title           | price | notes | imageUrl |
      | Glow Serum | Vitamin C Serum | 1500  |       |          |
    Then the product creation should fail with validation errors
    And the product error response should contain a message for field "notes"

  Scenario: Successfully delete a product
    Given the product API is available
    When I add a product with the following data:
      | name        | title      | price | notes      | imageUrl |
      | Delete Test | Test Title | 100   | Test notes |          |
    Then the product should be created successfully
    And I delete the last created product
    Then the product should be deleted successfully

  Scenario: Fail to delete a non-existent product
    Given the product API is available
    When I try to delete product with id 999999
    Then the product delete should fail with not found error