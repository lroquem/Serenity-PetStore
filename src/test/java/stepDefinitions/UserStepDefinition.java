package stepDefinitions;

import io.cucumber.java.Before;
import io.cucumber.java.PendingException;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.screenplay.actors.OnStage;
import net.serenitybdd.screenplay.actors.OnlineCast;
import net.serenitybdd.screenplay.rest.abilities.CallAnApi;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import questions.ResponseCode;
import tasks.CreateUser;
import tasks.EliminarUser;
import tasks.ModificarUser;
import tasks.ObtenerUser;

import static net.serenitybdd.screenplay.GivenWhenThen.seeThat;
import static net.serenitybdd.screenplay.actors.OnStage.theActorInTheSpotlight;
import static org.hamcrest.CoreMatchers.equalTo;

public class UserStepDefinition {

    public static Logger LOGGER = LoggerFactory.getLogger(UserStepDefinition.class);

    @Before
    public void setTheStage() {
        OnStage.setTheStage(new OnlineCast());
        OnStage.theActorCalled("actor");
    }

    @Given("el actor establece el endpoint de usuario")
    public void elActorEstableceElEndpointDeUsuario() {
        theActorInTheSpotlight().whoCan(CallAnApi.at("https://petstore.swagger.io/v2"));
    }

    @When("el actor crea un usuario con {int} {string} {string} {string} {string} {string} {string} {int}")
    public void elActorCreaUnUsuarioCon(int id, String username, String firstName, String lastName, String email, String password, String phone, int userStatus) {
        theActorInTheSpotlight().attemptsTo(CreateUser.fromPage(id, username, firstName, lastName, email, password, phone, userStatus));
    }

    @Then("el código de respuesta debe ser {int}")
    public void elCódigoDeRespuestaDebeSer(int responseCode) {
        theActorInTheSpotlight().should(seeThat("", ResponseCode.getStatus(), equalTo(responseCode)));
    }

    @When("el actor obtiene el usuario por username {string}")
    public void elActorObtieneElUsuarioPorUsername(String username) {
        theActorInTheSpotlight().attemptsTo(ObtenerUser.fromPage(username));
    }

    @When("el actor modifica el usuario con username {string} con los datos {int} {string} {string} {string} {string} {string} {string} {int}")
    public void elActorModificaElUsuarioConUsernameConLosDatos(String user, int id, String username, String firstName, String lastName, String email, String password, String phone, int userStatus) {
        theActorInTheSpotlight().attemptsTo(ModificarUser.fromPage(user, id, username, firstName, lastName, email, password, phone, userStatus));
    }

    @When("el actor elimina el usuario con username {string}")
    public void elActorEliminaElUsuarioConUsername(String username) {
        theActorInTheSpotlight().attemptsTo(EliminarUser.fromPage(username));
    }
}
