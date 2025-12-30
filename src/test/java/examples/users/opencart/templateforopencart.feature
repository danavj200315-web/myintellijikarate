Feature: template for opencart
  Scenario: perform the following tasks on opencart
    # perform api login
    * def createSession = call read('classpath:examples/users/opencart/openkart.feature@createSession')
    * def token = createSession.response.api_token
    # add product
  * def addProductToCart = call read('classpath:examples/users/opencart/openkart.feature@addProductToCart'){token:'#(token)'}
    # get product details
    * def retrieveProductDetails = call read('classpath:examples/users/opencart/openkart.feature@retrieveProductDetails'){token:'#(token)'}
    * def cart_id = retrieveProductDetails.response.products[0].cart_id
    # edit product quantity
  * def editProductQuantity = call read('classpath:examples/users/opencart/openkart.feature@editProductQuantity'){token:'#(token)',cart_id:'#(cart_id)'}
    # verify product quantity is changed
  * def ensureQuantityEdited = call read('classpath:examples/users/opencart/openkart.feature@ensureQuantityEdited'){token:'#(token)'}
    # remove the product from the cart
  * def removeProductFromCart = call read('classpath:examples/users/opencart/openkart.feature@removeProductFromCart'){token:'#(token)',cart_id:'#(cart_id)'}