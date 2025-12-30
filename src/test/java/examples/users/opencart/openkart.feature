Feature:perform post in openkart and get the api token
  Background: 
    * url 'http://localhost:8080/opencart'
    * def query = {route:'api/login'}
    * def addProduct_query = {route:'api/cart/add'}
    * def retrieveProductDetails_query = {route:'api/cart/products'}
    * def editProductQuantity_query = {route:'api/cart/edit'}
    * def deleteProductInCart_query = {route:'api/cart/remove'}


    @createSession
    Scenario: perform post operation ,login and capture the api token
      # create sesion
      Given path 'upload/index.php'
      And params query
      And form field username = 'demodj'
    And form field key = 'joUzqelHznRTSyJueGLnMgjwzZwGY2A0tyjqHhPSZDBD7sfoetr7cSJI2DGjPLwI1dwf3dE7eLzihZRSdYd0lrwdJGUzhXWxyCa2BGdOoj2bgxXHQHMkXW0GYZfLJUS2wr1PsQtKH7BXJUfADYXgSSfnCweMruR2nWNYaNeJnZ6Ycmqr08zyrUPSbqnkMytGreZbfhdzjY2Pmrs3VgqDo10tfw1EQKVtfUEXnlYgLCYG8eNwnSBPRZCsAoFifHmQ'
      When method post
      Then status 200
      And print response
      * def token = response.api_token


      * print 'API TOKEN:', token

     @addProductToCart
      Scenario: add the product to cart by product id ,quantity,and capture api token as api key
      # add product to cart
      Given path 'upload/index.php'
      And params addProduct_query
      And param api_token = token
      And form field product_id = '40'
      And form field quantity = '2'

      When method post
      Then status 200
      And print response
       @retrieveProductDetails
       Scenario: get the product details and capture the cart_id
      # get the product

      Given path 'upload/index.php'
      And params retrieveProductDetails_query
      And param api_token = token
      And header Authorization = token
      And form field product_id = '40'
      When method get
      Then status 200
      * def cart_id = response.products[0].cart_id
         @editProductQuantity
         Scenario: edit the quantity in cart
     # edit product quantity in cart 
      Given path 'upload/index.php'
      And params editProductQuantity_query
      And param api_token = token
      And form field key = cart_id
      And form field quantity = 5
      When method post
      Then status 200
     @ensureQuantityEdited
           Scenario: make sure that product quantity is updated in cart
                # ensure product quantity is changed
      Given path 'upload/index.php'
      And params retrieveProductDetails_query
      And param api_token = token
      And header Authorization = token
      And form field product_id = '40'
      When method get
      Then status 200
      And match response.products[0].quantity == '5'
       @removeProductFromCart
       Scenario: remove the product from the cart
      # remove product from cart
      Given path 'upload/index.php'
      And  params deleteProductInCart_query 
      And param api_token = token
      And form field key = cart_id
      When method post
      Then status 200
      And print response
