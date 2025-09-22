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

    Examples:
      | username    |
      | user_ok_1   |
      | user_ok_2   |
      | user_ok_3   |

  @CP04_User_Error
  Scenario Outline: Intentar obtener un usuario que no existe
    Given el actor establece el endpoint de usuario
    When el actor obtiene el usuario por username "<username>"
    Then el código de respuesta debe ser 404

    Examples:
      | username        |
      | user_inexistente |
      | usuario_falso   |
      | test_no_existe  |
      | admin_fake      |