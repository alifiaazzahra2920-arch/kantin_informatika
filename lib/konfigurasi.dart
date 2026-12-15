const String appFlavor = String.fromEnvironment('FLAVOR');

const String alamatServer = appFlavor == 'dev'
    ? 'http://10.0.2.2:8000'
    : 'https://kantin.example.com';