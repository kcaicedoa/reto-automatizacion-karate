
Feature: Validar estado del servicio

    Background:
      * url 'https://simple-books-api.click/'

      Scenario: Estado correcto del servicio
        Given path 'status'
        When method get
        Then status 200
        And match response.status == "OK"
