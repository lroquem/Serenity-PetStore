package tasks;

import io.restassured.http.ContentType;
import net.serenitybdd.screenplay.Actor;
import net.serenitybdd.screenplay.Performable;
import net.serenitybdd.screenplay.Task;
import net.serenitybdd.screenplay.rest.interactions.Get;

import static net.serenitybdd.screenplay.Tasks.instrumented;

public class ObtenerUser implements Task {
    private final String username;

    public ObtenerUser(String username) {
        this.username = username;
    }

    public static Performable fromPage(String username){
        return instrumented(ObtenerUser.class, username);
    }

    @Override
    public <T extends Actor> void performAs(T actor) {
        actor.attemptsTo(Get.resource("/user/" + username)
                .with(requestSpecification -> requestSpecification
                        .contentType(ContentType.JSON)
                        .log().all()));
    }
}
