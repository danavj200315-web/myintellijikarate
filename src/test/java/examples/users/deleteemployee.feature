Feature: delete the employee
  Background:
    * url 'http://localhost:3000/'
  Scenario: delete the employee
    Given path 'Employee',id
    When method delete
    Then status 200
    And print response


