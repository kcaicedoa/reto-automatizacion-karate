package examples.estado;

import com.intuit.karate.junit5.Karate;

public class ValidarEstadoRunner {
    @Karate.Test
    Karate testUsers() {
        return Karate.run("validar_estado_servicio").relativeTo(getClass());
    }
}
