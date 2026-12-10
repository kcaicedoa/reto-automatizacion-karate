package examples;

import com.intuit.karate.junit5.Karate;

public class TestRunner {
    @Karate.Test
    Karate ejecutarPruebas() {
        return Karate.run().relativeTo(getClass());
    }
}
