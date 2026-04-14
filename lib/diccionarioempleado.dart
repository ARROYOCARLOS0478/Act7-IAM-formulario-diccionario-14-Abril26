import 'claseempleado.dart';

// Diccionario para guardar los datos de los empleados
final Map<int, Empleado> datosempleado = {};

// Variable para generar un ID autonumérico
int _idActual = 1;

int generarNuevoId() {
  return _idActual++;
}
