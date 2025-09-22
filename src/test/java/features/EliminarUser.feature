@UserAll @EliminarUser
Feature: Eliminar un usuario en PetStore

  Como usuario de la API de PetStore
  Quiero eliminar un usuario existente
  Para eliminar su registro

  Background:
    Given el actor establece el endpoint de usuario

  @CP01_DeleteUser_Exito
  Scenario Outline: Eliminar un usuario exitosamente
    Given el actor establece el endpoint de usuario
    When el actor elimina el usuario con username "<username>"
    Then el código de respuesta debe ser 200

    Examples:
    |  username  |
    |  user_ok_1 |
    |  user_ok_2 |

  @CP02_DeleteUser_Error_NotFound
  Scenario: Error al intentar eliminar un usuario inexistente
    Given el actor establece el endpoint de usuario
    When el actor elimina el usuario con username "Usuario_inexistente_@52"
    Then el código de respuesta debe ser 404