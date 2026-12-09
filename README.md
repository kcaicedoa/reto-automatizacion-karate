# Automatización de API — Karate + Maven

## Descripción

Proyecto de automatización de pruebas para servicios REST utilizando **Karate DSL** y **Maven**.

Las pruebas se escriben en archivos `.feature` con sintaxis Gherkin e incluyen solicitudes HTTP, envío de cuerpos JSON y validaciones de respuestas.

## Tecnologías

- Java
- Karate DSL
- Maven
- Gherkin
- JUnit 5

## Requisitos previos

Instala y configura:

- JDK compatible con la versión de Karate y la configuración del proyecto.
- Maven.
- Git
- Acceso al servicio y al ambiente de pruebas.

Comprueba Java y Maven:

```bash
java -version
mvn -version
```

Si el comando `mvn` no se reconoce, instala Maven y agrega su carpeta `bin` a la variable `PATH`, o utiliza el Maven Wrapper si el repositorio lo incluye.

- **pom.xml**: declara las dependencias y la configuración de Maven.
- **runners/**: contiene las clases Java que ejecutan los archivos `.feature`.
- **examples/**: agrupa los escenarios de pruebas de API.
- **karate-config.js**: permite definir configuración compartida, en este caso la autenticacón para algunos servicios


## Ejecutar las pruebas

Desde la raíz del proyecto:

```bash
mvn clean test
```

Para ejecutar un runner específico, puedes usar el mecanismo configurado en el proyecto. Por ejemplo, si el runner se llama `CrearCafeTest` y está configurado para JUnit 5, confirma que Maven Surefire lo detecte con el patrón de nombres correspondiente.

## Ejemplos de validaciones

Validar el código HTTP:

```gherkin
When method GET
Then status 200
```

Validar un campo de la respuesta:

```gherkin
And match response.status == "OK"
```

Validar que un campo sea numérico:

```gherkin
And match response.id == '#number'
```

## Reportes

Después de ejecutar las pruebas, revisa:

```text
target/karate-reports/
```

En versiones habituales de Karate, el resumen HTML se encuentra en:


## Buenas prácticas

- Mantén cada escenario enfocado en un comportamiento verificable.
- Usa datos dinámicos cuando el servicio genere identificadores.
- No dependas de IDs fijos que puedan cambiar entre ejecuciones.
- Valida código HTTP, cuerpo de respuesta y campos relevantes.
- Evita que las pruebas dependan del orden de ejecución.
- Usa `call` para reutilizar flujos y devolver variables cuando sea apropiado.
- No guardes credenciales ni tokens en el repositorio.
- Ejecuta las pruebas destructivas, como DELETE, únicamente en ambientes de prueba.

## Solución de problemas

- **`mvn` no se reconoce:** instala Maven y configura `PATH`, o utiliza Maven Wrapper si está disponible.
- **No se encuentran las pruebas:** revisa el nombre del runner, la ubicación de los archivos `.feature`.
- **Error de versión de Java:** comprueba `java -version` y el nivel de compilación declarado en `pom.xml`.
- **Respuesta HTTP inesperada:** valida la URL, el método, los parámetros, los encabezados, el cuerpo JSON y el estado del servicio.