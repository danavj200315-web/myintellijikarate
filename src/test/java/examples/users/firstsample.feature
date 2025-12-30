Feature: perform logic
  Scenario: validation
    * def Firstname = 'abc'
    * def Secondment = 'abc'
    * match Firstname == Secondment
######################################################
      Scenario Outline: example test validation
        * def Name = <Name>
        * def lastname = Name + "hii"
       * karate.log(lastname)

        * print Name
        Examples:
        | Name    |
        |  "danav"  |
        | "jdfuh"   |


