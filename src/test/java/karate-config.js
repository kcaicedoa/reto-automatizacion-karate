function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }
  var auth = karate.callSingle(
      'classpath:examples/autenticacion/autenticacion.feature@Autenticacion'
  );
  var config = {
    env: env,
    myVarName: 'someValue',
    token: auth.token,
    nombre: auth.nombre
  }
  if (env == 'dev') {
    // customize
    // e.g. config.foo = 'bar';
  } else if (env == 'e2e') {
    // customize
  }
  return config;
}