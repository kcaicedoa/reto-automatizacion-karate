package examples.autenticacion;

import com.intuit.karate.junit5.Karate;

public class AutenticacionRunner {
    @Karate.Test
    Karate testUsers() {
        return Karate.run("autenticacion").relativeTo(getClass());
    }
}
