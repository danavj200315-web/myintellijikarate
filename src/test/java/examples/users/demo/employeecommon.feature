Feature:syntax to perform crud
  Background:
    * url 'http://localhost:3000/'

    @createEmp
    Scenario: createEmployee
      Given path 'Employee'
      And request requestBody
      When method post
      Then status 201
      And print response
    @getEmp
    Scenario: getEmployee
      Given path 'Employee',Id
      When method get
      Then status 200
      And print response
    @updateEmp
    Scenario:updateEmp
      Given path 'Employee',Id
      And request requestBody
      When method put
      Then status 200
      And print response
    @deleteEmp
    Scenario:deleteEmp
      Given path 'Employee',Id
      When method delete
      Then status 200
      And print response
     @callEmp
     Scenario:callEmp to ensure employee is deleted
       Given path 'Employee',Id
       When method get
       Then status 404
       And print response





