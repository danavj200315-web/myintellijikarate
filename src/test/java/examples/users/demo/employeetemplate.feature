Feature: call the all crud operations
  Background:
    * def requestBody = read('classpath:examples/users/employee.json')
    * set requestBody.name = name
    * set requestBody.role = role

    Scenario: perform the actions
      # create the employee

   *  def createEmp = call read('classpath:examples/users/demo/employeecommon.feature@createEmp'){requestBody:'#(requestBody)'}
      * def createdId = createEmp.response.id

      #retrive the created employee
  * def getEmp = call read('classpath:examples/users/demo/employeecommon.feature@getEmp'){Id:'#(createdId)'}
      * match createdId == getEmp.response.id
      # update the employee detail(name)
  *  set requestBody.name = 'dj'
      * def updateEmp = call read('classpath:examples/users/demo/employeecommon.feature@updateEmp'){requestBody:'#(requestBody)',Id:'#(createdId)'}
      * match updateEmp.response.name == 'dj'
      # delete the employee detail
  * def deleteEmp = call read('classpath:examples/users/demo/employeecommon.feature@deleteEmp'){Id:'#(createdId)'}
      # retrive the deleted employee
  * def callEmp = call read('classpath:examples/users/demo/employeecommon.feature@callEmp'){Id:'#(createdId)'}

