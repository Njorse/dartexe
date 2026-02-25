// ===============================
// ACTIVIDAD 1: Clases y Herencia
// ===============================

class Vehiculo {
  String marca;
  double velocidadMax;

  Vehiculo(this.marca, this.velocidadMax);

  void mostrarInfo() {
    print("Marca: $marca");
    print("Velocidad Máxima: $velocidadMax km/h");
  }
}

class Auto extends Vehiculo {
  int puertas;

  Auto(String marca, double velocidadMax, this.puertas)
      : super(marca, velocidadMax);

  @override
  void mostrarInfo() {
    super.mostrarInfo();
    print("Puertas: $puertas");
  }
}

class Moto extends Vehiculo {
  String tipo; // deportiva o urbana

  Moto(String marca, double velocidadMax, this.tipo)
      : super(marca, velocidadMax);

  @override
  void mostrarInfo() {
    super.mostrarInfo();
    print("Tipo: $tipo");
  }
}

// ===============================
// ACTIVIDAD 2: Polimorfismo
// ===============================

class Empleado {
  String nombre;
  double salarioBase;

  Empleado(this.nombre, this.salarioBase);

  double calcularSalario() {
    return salarioBase;
  }
}

class EmpleadoVentas extends Empleado {
  double comision;

  EmpleadoVentas(String nombre, double salarioBase, this.comision)
      : super(nombre, salarioBase);

  @override
  double calcularSalario() {
    return salarioBase + comision;
  }
}

class Gerente extends Empleado {
  Gerente(String nombre, double salarioBase)
      : super(nombre, salarioBase);

  @override
  double calcularSalario() {
    return salarioBase * 1.5; // bono del 50%
  }
}

// ===============================
// MAIN (Pruebas)
// ===============================

void main() {

  print("=== PRUEBA VEHÍCULOS ===");

  Auto auto1 = Auto("Toyota", 180, 4);
  Moto moto1 = Moto("Yamaha", 220, "Deportiva");

  auto1.mostrarInfo();
  print("------------------");
  moto1.mostrarInfo();

  print("\n=== PRUEBA EMPLEADOS ===");

  List<Empleado> empleados = [
    Empleado("Carlos", 1000),
    EmpleadoVentas("Ana", 1000, 300),
    Gerente("Laura", 2000),
  ];

  for (var emp in empleados) {
    print("Nombre: ${emp.nombre}");
    print("Salario calculado: ${emp.calcularSalario()}");
    print("------------------");
  }
}