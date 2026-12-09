package examples.ordenes;

import com.intuit.karate.junit5.Karate;

public class ServicioOrdenesRunner {
    @Karate.Test
    Karate testUsers() {
        return Karate.run("servicio_ordenes").relativeTo(getClass());
    }
}
