Feature: template to perform actions on employee
  Background:
    # read the paylos
    * def requestBody = read('classpath:examples/users/employee.json')

    Scenario:create,get ,delete
      ## update the name and role in payload
    * set requestBody.name = Name
      * set requestBody.role = Role
      # create the employee
      * def createEmp = call read('classpath:examples/users/employeedemo/common.feature@createEmp'){requestBody:'#(requestBody)'}
      # capture the id
      * def createdId = createEmp.response.id
      # get employee by id
      * def getEmp = call read('classpath:examples/users/employeedemo/common.feature@getEmp'){Id:'#(createdId)'}
      # update employee by id using put method
      * def updateEmp = call read('classpath:examples/users/employeedemo/common.feature@updateEmp'){Id:'#(createdId)',requestBody:'#(requestBody)'}
      # delete employee by id
      * def deleteEmp = call read('classpath:examples/users/employeedemo/common.feature@deleteEmp'){Id:'#(createdId)'}
      # ensure the the employee is deleted by using get method by id
      * def ensureEmp = call read('classpath:examples/users/employeedemo/common.feature@ensureEmp'){Id:'#(createdId)'}


