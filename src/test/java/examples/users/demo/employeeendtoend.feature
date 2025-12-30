Feature: validate end to end
  Scenario Outline: call template to perform crud
    * def Name = '<name>'
    * def role = '<role>'
    * def callcrud = call read('classpath:examples/users/demo/employeetemplate.feature'){name:'#(Name)',role:'#(role)'}

    Examples:
    |read('classpath:examples/users/demo/Emloyee.csv')|
