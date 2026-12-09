Feature: Validar el servicio de ordenes

  Background:
    * url 'https://simple-books-api.click/'
    * def requestBody =
    """
    {
      "bookId": 1,
      "customerName": "#(nombre)"
    }
    """
    * configure headers =
    """
    {
      Authorization: '#("Bearer " + token)',
      Content-Type: 'application/json'
    }
    """

  @EnviarOrden
  Scenario: Enviar orden
      Given path 'orders'
      And request requestBody
      When method post
      Then status 201
      Then match response.created == true

      * def orderId = response.orderId

  Scenario: Consultar orden
      * def orden = call read('@EnviarOrden')
      Given path 'orders', orden.orderId
      When method get
      Then status 200
      And match response.customerName == nombre
      And match response.id == orden.orderId

  Scenario: Editar orden
    * def orden = call read('@EnviarOrden')
    Given path 'orders', orden.orderId
    And request
    """
    {
      "customerName": "kevin"
    }
    """
    When method patch
    Then status 204

    Given path 'orders', orden.orderId
    When method get
    Then status 200
    And match response.customerName == 'kevin'

  Scenario: Eliminar orden
    * def orden = call read('@EnviarOrden')
    Given path 'orders', orden.orderId
    When method delete
    Then status 204

    Given path 'orders', orden.orderId
    When method get
    Then status 404

