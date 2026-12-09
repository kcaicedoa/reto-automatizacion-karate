package examples.libros;

import com.intuit.karate.junit5.Karate;

public class ObtenerLibrosRunner {
    @Karate.Test
    Karate testUsers() {
        return Karate.run("obtener_libros").relativeTo(getClass());
    }
}
