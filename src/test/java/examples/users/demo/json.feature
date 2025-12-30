Feature: json feature testing
  Scenario: json reader
    * def jsonObject =
    """
    [
    {
    "name":"danav",
    "age":22,
    "role":"testengineer"
    },
    {
    "name":"dxyc",
    "age":25,
    "role":"developer"
    }
    ]
   """

    * print jsonObject
    * print jsonObject[0].name
    * print jsonObject[1].role
    * match jsonObject[1].role == "developer"