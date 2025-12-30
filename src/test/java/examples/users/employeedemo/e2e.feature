Feature:validate crud on employee
  Scenario Outline: perform actions on employee
    * def Name = '<Name>'
    * def role = '<role>'
    * def crud = call read('classpath:examples/users/employeedemo/template.feature'){Name:'#(Name)',Role:'#(role)'}


    Examples:
    |Name|role|
    |danav|QA |
    |abc  |dev|