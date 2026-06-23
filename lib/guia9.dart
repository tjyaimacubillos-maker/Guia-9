class CuentaBancaria {
  // Atributos privados
  String _nombre;
  String _numeroCuenta;
  double _saldo;

  // Constructor
  CuentaBancaria(this._nombre, this._numeroCuenta, this._saldo);

  // Getters
  String get nombre => _nombre;
  String get numeroCuenta => _numeroCuenta;
  double get saldo => _saldo;

  // Método para depositar
  void depositar(double monto) {
    if (monto > 0) {
      _saldo += monto;
      print("Depósito exitoso. Nuevo saldo: \$$_saldo");
    } else {
      print("Error: El monto debe ser mayor que cero.");
    }
  }

  // Método para retirar
  void retirar(double monto) {
    if (monto <= 0) {
      print("Error: El monto debe ser mayor que cero.");
    } else if (monto <= _saldo) {
      _saldo -= monto;
      print("Retiro exitoso. Nuevo saldo: \$$_saldo");
    } else {
      print("Fondos insuficientes.  .");
    }
  }
}
