package tasks;

import io.restassured.http.ContentType;
import net.serenitybdd.screenplay.Actor;
import net.serenitybdd.screenplay.Performable;
import net.serenitybdd.screenplay.Task;
import net.serenitybdd.screenplay.rest.interactions.Put;

import static net.serenitybdd.screenplay.Tasks.instrumented;

public class ModificarUser implements Task {

    private final int id, userStatus;
    private final String user, username, firstName, lastName, email, password, phone;

    public ModificarUser(String user, int id, String username, String firstName, String lastName, String email, String password, String phone, int userStatus) {
        this.user = user;
        this.id = id;
        this.username = username;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.userStatus = userStatus;
    }

    public static Performable fromPage(String user, int id, String username, String firstName, String lastName, String email, String password, String phone, int userStatus){
        return instrumented(ModificarUser.class, user, id, username, firstName, lastName, email, password, phone, userStatus);
    }

    @Override
    public <T extends Actor> void performAs(T actor) {
        actor.attemptsTo(Put.to("/user/"+user)
                .with(requestSpecification -> requestSpecification
                        .contentType(ContentType.JSON)
                        .header("Accept", "application/json")
                        .body("{\"id\":" + id +","
                                + "\"username\":\"" + username + "\","
                                + "\"firstName\":\"" + firstName + "\","
                                + "\"lastName\":\"" + lastName + "\","
                                + "\"email\":\"" + email + "\","
                                + "\"password\":\"" + password + "\","
                                + "\"phone\":\"" + phone + "\","
                                + "\"userStatus\":" + userStatus +"}")
                        .log()
                        .all()));
    }
}
