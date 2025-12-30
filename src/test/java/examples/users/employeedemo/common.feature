Feature: all the gherkin syntax for crud
  Background:
    * url 'http://localhost:3000/'
  @createEmp
  Scenario:createEmp
    Given path 'Employee'
    And request requestBody
    When method post
    Then status 201
    * print response
  @getEmp
  Scenario:getEmp
    Given path 'Employee',Id

    When method get
    Then status 200
    * print response
    @updateEmp
      Scenario:updateEmp
      Given path 'Employee',Id
      * set requestBody.role = 'automation'
      And request requestBody
      When method put
      Then status 200
      * match response.role == 'automation'
      * print response

    @deleteEmp
    Scenario:deleteEmp
      Given path 'Employee',Id

      When method delete
      Then status 200
      * print response
      @ensureEmp
      Scenario:ensureEmp
        Given path 'Employee',Id

        When method get
        Then status 404
        * print response


