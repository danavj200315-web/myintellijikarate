Feature: template feature file

  Background:

    Scenario: create pet
      * def createPet = call read('file:src/test/java/examples/users/petstore.feature@createPet')
      * print createPet.response

      Scenario: get pet
        * def getPet = call read('file:examples/users/petstore.feature@getPet')
        * print getPet.response

        Scenario: update pet
          * def updatePet = call read('file:examples/users/petstore.feature@updatePet')
          * print updatePet.response

          Scenario: delete pet
            * def deletePet = call read('file:examples/users/petstore.feature@deletePet')
            * print deletePet.response
            Scenario:
              * def ensureGetPet = call read('file:examples/users/petstore.feature@ensureGetPet')
              * print ensureGetPet.response
