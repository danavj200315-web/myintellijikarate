Feature: Sample test
  Background:
    * url 'http://localhost:3000/'
    * def requestBody =  read('classpath:examples/users/employee.json')
Scenario: get the employee details
  Given path 'Employee'
  And params {"id":"1","name":"danav"}
   When  method Get
  Then status 200
  And print response

  Scenario Outline: create the employee
    Given path 'Employee'
    And request   requestBody
    And requestBody.name = '<Name>'
    And requestBody.role = '<role>'
    When method Post
    Then status 201
    And print response
    * def createdId = response.id
    * def deleteUser = call read("classpath:examples/users/deleteemployee.feature"){id:'#(createdId)'}
    * def ensureDeleted = call read("classpath:examples/users/ensureDeleted.feature"){id:'#(createdId)'}
    Examples:
    |Name|role|
    |abc |dev |
    |xyx |ui d|





