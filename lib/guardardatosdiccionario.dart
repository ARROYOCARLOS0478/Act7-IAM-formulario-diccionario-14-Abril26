import 'claseempleado.dart';
import 'diccionarioempleado.dart';

// Agente para guardar los datos en el diccionario de forma segura
class GuardarDatosDiccionario {
  void guardarEmpleado(String nombre, String puesto, double salario) {
    int nuevoId = generarNuevoId();
    Empleado nuevoEmpleado = Empleado(
      id: nuevoId,
      nombre: nombre,
      puesto: puesto,
      salario: salario,
    );
    // Agregamos el empleado al diccionario
    datosempleado[nuevoId] = nuevoEmpleado;
  }
}
