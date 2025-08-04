Feature: Lista Blanca

  Background:
    * url urlBase

  @createWithList
  Scenario Outline: Lista Blanca
    Given path '/user/createWithList'
    * def json = read('classpath:resources/request/createWithList.json')
    * set json.name = '<username>'
    * set json.name = '<firstName>'
    * set json.name = '<lastName>'
    * set json.name = '<email>'
    * set json.name = '<password>'
    And request json
    When method post
    Then status 200
    And match response.name == '< "message": "ok">'
    And print 'WithList creada: ', response.name

    Examples:
    | username | firstName | lastName | email | password |
    | Victor  | Victor | Sanchez | demo2@demo.com | 15487 |
    | Frank | Frank | Carrion |demo@demo.com | 25187 |
