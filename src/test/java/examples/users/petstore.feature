Feature:  pet details
  Background:
    * url 'https://petstore.swagger.io/v2'



  Scenario:  create pet
    Given path 'pet'
    And  request
      """{
  "id": 0,
  "category": {
    "id": 0,
    "name": "string"
  },
  "name": "dogsd",
  "photoUrls": [
    "string"
  ],
  "tags": [
    {
      "id": 0,
      "name": "string"
    }
  ],
  "status": "available"
}"""
    When method post
    Then status 200
    And print response

        # extract the id
    * def dynamicId = response.id
    *  print 'createdId',dynamicId

  # get the pet by id

      Given path 'pet',dynamicId
      When  method get
      Then status 200
      And match dynamicId == response.id
      And print response
    #modify the pet by id
  Given path 'pet'
    And request
    """{
   "id":dynamicId,
  "category": {
  "id": 0,
  "name": "string"
  },
  "name": "jdk",
  "photoUrls": [
  "string"
  ],
  "tags": [
  {
  "id": 0,
  "name": "string"
  }
  ],
  "status": "available"
  }
  """


    When method put
    Then status 500
    And print response

    #delete the created pet

   Given path 'pet',dynamicId
    When method delete
    Then status 200
    And print response

    # get deleted pet

   Given  path 'pet',dynamicId
    When method get
    Then status 404
    And print response






   
    

