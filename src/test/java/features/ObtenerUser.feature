@UserAll @ObtenerUser
Feature: Obtener User en PetStore

  Como usuario de la API de PetStore
  Quiero obtener información de usuarios
  Para consultar y verificar los datos de usuarios registrados

  @CP03_User
  Scenario Outline: Obtener un usuario exitosamente por username
    Given el actor establece el endpoint de usuario
    When el actor obtiene el usuario por username "<username>"
    Then el código de respuesta debe ser 200
    And la respuesta debe contener el username "<username>"
    And la respuesta debe contener el firstName "<firstName>"
    And la respuesta debe contener el lastName "<lastName>"
    And la respuesta debe contener el email "<email>"

    Examples:
      | username    | firstName | lastName | email                   |
      | user_ok_1   | Carlos    | Gomez    | carlos.gomez@test.com   |
      | user_ok_2   | Maria     | Lopez    | maria.lopez@test.com    |
      | user_ok_3   | Pedro     | Sanchez  | pedro.sanchez@test.com  |

  @CP04_User_Error
  Scenario Outline: Intentar obtener un usuario que no existe
    When el actor obtiene el usuario por username "<username>"
    Then el código de respuesta debe ser 404
    And la respuesta debe contener el mensaje de error "User not found"

    Examples:
      | username        |
      | user_inexistente |
      | usuario_falso   |
      | test_no_existe  |
      | admin_fake      |