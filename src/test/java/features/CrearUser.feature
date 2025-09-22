@UserAll @CreateUser
Feature:  Crear User en PetStore

  Como usuario de la API de PetStore
  Quiero crear un nuevo User
  Para registrar un nuevo User

  @CP01_User
  Scenario Outline: Crear un usuario exitosamente
    Given el actor establece el endpoint de usuario
    When el actor crea un usuario con "<id>" "<username>" "<firstName>" "<lastName>" "<email>" "<password>" "<phone>" "<userStatus>"
    Then el código de respuesta debe ser 200

    Examples:
      | id   | username    | firstName | lastName | email                   | password   | phone      | userStatus |
      | 4001 | user_ok_1   | Carlos    | Gómez    | carlos.gomez@test.com   | pass123    | 987654321  | 1          |
      | 4002 | user_ok_2   | María     | López    | maria.lopez@test.com    | mypass456  | 912345678  | 1          |
      | 4003 | user_ok_3   | Pedro     | Sánchez  | pedro.sanchez@test.com  | qwerty     | 900111222  | 0          |

  @CP02_User_Error
  Scenario Outline: Intentar crear un usuario con datos inválidos
    Given el actor establece el endpoint de usuario
    When el actor crea un usuario con "<id>" "<username>" "<firstName>" "<lastName>" "<email>" "<password>" "<phone>" "<userStatus>"
    Then el código de respuesta debe ser 400

    Examples:
      | id    | username     | firstName | lastName | email                | password | phone      | userStatus |
      | abc   | bad_user_1   | Juan      | Torres   | juan.torres@test.com | 12345    | 987654321  | 1          | # ID inválido (string en lugar de número)
      | 4005  |              | Ana       | Ruiz     | ana.ruiz@test.com    | abc123   | 912345678  | 1          | # Username vacío
      | 4006  | bad_user_3   |           | Castro   | sin.nombre@test.com  | pass111  | 999888777  | 1          | # firstName vacío
      | 4007  | bad_user_4   | Laura     |          | laura@test.com       | pass222  | 988777666  | 1          | # lastName vacío
      | 4008  | bad_user_5   | Jorge     | Paredes  | correo-invalido      | pass333  | 977666555  | 1          | # email inválido
      | 4009  | bad_user_6   | Rosa      | Díaz     | rosa.diaz@test.com   |          | 911222333  | 1          | # password vacío
