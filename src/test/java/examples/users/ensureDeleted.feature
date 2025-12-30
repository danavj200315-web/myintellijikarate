Feature:ensure that the employee is deleted succesfully
  Background:
    * url 'http://localhost:3000/'
  Scenario: try to get the deleted  employee
    Given path 'Employee',id
    When method get
    Then status 404
    And print response
