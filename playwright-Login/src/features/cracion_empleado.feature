Feature: Login

@Login
Scenario: Logeo de estudiante valido
    Given que estoy en la página de OrangeHRM 
    When ingreso mis credenciales username "estudiante" y password "Password123"
    Then el inicio de sesión es Invalido