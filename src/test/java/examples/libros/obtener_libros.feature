
Feature: Validar los servicios de obtener libros (Lista completa y por id)

    Background:
    * url 'https://simple-books-api.click/'


  @ObtenerLista
  Scenario: Obtener una lista de libros
    Given path 'books'
    When method get
    Then status 200
    And match response[0].name == "The Russian"

    * def id = response[0].id

    Scenario: Obtener información libro
      * def resultado = call read('@ObtenerLista')
      * def id = resultado.response[0].id
      Given path 'books', id
      When method get
      Then status 200
      And match response.name == "The Russian"