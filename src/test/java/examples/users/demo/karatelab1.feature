Feature: Create a demo post

  Scenario: Create post
    Given url 'https://api.restful-api.dev/objects'
    And request
    """
    {
      "name": "Karate Demo Post",
      "data": {
        "type": "blog-post",
        "createdBy": "Karate DSL"
      }
    }
    """
    When method post
    Then status 200
    And print response.id
    And match response.name == 'Karate Demo Post'
    And match response.id == '#string'
    And match response.data.type == 'blog-post'
    And match response.data.createdBy == 'Karate DSL'