@UserAll @ModificarUser
Feature: Modificar un User en PetStore

  Como usuario de la API de PetStore
  Quiero modificar un usuario existente
  Para actualizar correctamente sus datos

  @CP05_User
  Scenario Outline: Modificar un usuario exitosamente
    Given el actor establece el endpoint de usuario
    When el actor modifica el usuario con username "<username>" con los datos <id> "<username>" "<firstName>" "<lastName>" "<email>" "<password>" "<phone>" <userStatus>
    Then el código de respuesta debe ser 200

    Examples:
      | id | username    | firstName | lastName | email            | password | phone     | userStatus |
      | 1  | user_ok_1   | Mario     | Castillo | mario@test.com   | 12345    | 999111222 | 1          |
      | 2  | user_ok_2   | Ana       | Torres   | ana@example.com  | passAna  | 987654321 | 1          |

  @CP05_User_Error
  Scenario: Error al modificar un usuario inexistente
    Given el actor establece el endpoint de usuario
    When el actor modifica el usuario con username "no_extiste" con los datos 3 "no_exitste" "Test" "User" "fake@test.com" "pass" "111" 0
    Then el código de respuesta debe ser 200

