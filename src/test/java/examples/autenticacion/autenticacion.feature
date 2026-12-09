Feature: Autenticacion

  @Autenticacion
  Scenario:

    * def random = java.util.UUID.randomUUID() + ''
    * url 'https://simple-books-api.click/'
    * path 'api-clients/'
    * def requestBody =
       """
       {
        clientName: '#("Cliente " + random)',
        clientEmail: '#("cliente" + random + "@gmail.com")'
       }
      """

    Given request requestBody
    When method post
    Then status 201

    * def token = response.accessToken
    * def nombre = requestBody.clientName
