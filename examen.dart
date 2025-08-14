import 'dart:io';

void main() {

  List<Map<String, dynamic>> catalogo = [];
  bool salir = false;

  while (!salir) {
    print("\n===== GESTOR DE PRODUCTOS =====");
    print("1. Agregar producto");
    print("2. Listar productos");
    print("3. Actualizar producto");
    print("4. Eliminar producto");
    print("5. Salir");
    stdout.write("Por favor, elige una opción: ");

    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        agregarProducto(catalogo);
        break;
      case '2':
        listarProductos(catalogo);
        break;
      case '3':
        actualizarProducto(catalogo);
        break;
      case '4':
        eliminarProducto(catalogo);
        break;
      case '5':
        salir = true;
        print("Gracias por usar el gestor. ¡Hasta pronto!");
        break;
      default:
        print("Opción no válida. Por favor, intenta de nuevo.");
        break;
    }
  }
}

void agregarProducto(List<Map<String, dynamic>> catalogo) {
  print("\n--- Agregar Nuevo Producto ---");

  String nombre;
  do {
    stdout.write("Nombre del producto: ");
    nombre = stdin.readLineSync() ?? "";
    if (nombre.isEmpty) {
      print("El nombre no puede estar vacío.");
    }
  } while (nombre.isEmpty);

  double? precio;
  do {
    stdout.write("Precio del producto: ");
    String? entradaPrecio = stdin.readLineSync();
    if (entradaPrecio != null && entradaPrecio.isNotEmpty) {
      precio = double.tryParse(entradaPrecio);
    }
    if (precio == null || precio < 0) {
      print("Por favor, ingresa un precio válido (número positivo).");
    }
  } while (precio == null || precio < 0);

  int? cantidad;
  do {
    stdout.write("Cantidad disponible: ");
    String? entradaCantidad = stdin.readLineSync();
    if (entradaCantidad != null && entradaCantidad.isNotEmpty) {
      cantidad = int.tryParse(entradaCantidad);
    }
    if (cantidad == null || cantidad < 0) {
      print("Por favor, ingresa una cantidad válida (número entero positivo).");
    }
  } while (cantidad == null || cantidad < 0);

  catalogo.add({
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  });

  print("\n ¡Producto agregado exitosamente!");
}

void listarProductos(List<Map<String, dynamic>> catalogo) {
  print("\n--- Catálogo de Productos ---");
  if (catalogo.isEmpty) {
    print("El catálogo está vacío. No hay productos para mostrar.");
    return;
  }

  for (int i = 0; i < catalogo.length; i++) {
    var producto = catalogo[i];
    print(
        "$i. Nombre: ${producto['nombre']}, Precio: \$${producto['precio'].toStringAsFixed(2)}, Cantidad: ${producto['cantidad']}");
  }
}

void actualizarProducto(List<Map<String, dynamic>> catalogo) {
  print("\n--- Actualizar Producto ---");
  listarProductos(catalogo); 

  if (catalogo.isEmpty) {
    return; 
  }

  stdout.write("Ingresa el número del producto que deseas actualizar: ");
  String? entrada = stdin.readLineSync();
  int? indice = int.tryParse(entrada ?? '');

  if (indice != null && indice >= 0 && indice < catalogo.length) {
    print("Ingresa los nuevos datos (deja en blanco para no cambiar):");

    stdout.write("Nuevo nombre (${catalogo[indice]['nombre']}): ");
    String nuevoNombre = stdin.readLineSync() ?? "";
    if (nuevoNombre.isNotEmpty) {
      catalogo[indice]['nombre'] = nuevoNombre;
    }

    stdout.write("Nuevo precio (\$${catalogo[indice]['precio']}): ");
    String? entradaPrecio = stdin.readLineSync();
    if (entradaPrecio != null && entradaPrecio.isNotEmpty) {
      double? nuevoPrecio = double.tryParse(entradaPrecio);
      if (nuevoPrecio != null && nuevoPrecio >= 0) {
        catalogo[indice]['precio'] = nuevoPrecio;
      } else {
        print("Precio no válido, se mantendrá el anterior.");
      }
    }

    stdout.write("Nueva cantidad (${catalogo[indice]['cantidad']}): ");
    String? entradaCantidad = stdin.readLineSync();
    if (entradaCantidad != null && entradaCantidad.isNotEmpty) {
      int? nuevaCantidad = int.tryParse(entradaCantidad);
      if (nuevaCantidad != null && nuevaCantidad >= 0) {
        catalogo[indice]['cantidad'] = nuevaCantidad;
      } else {
        print("Cantidad no válida, se mantendrá la anterior.");
      }
    }
    print("\n ¡Producto actualizado correctamente!");
  } else {
    print("Número de producto no válido.");
  }
}

void eliminarProducto(List<Map<String, dynamic>> catalogo) {
  print("\n--- Eliminar Producto ---");
  listarProductos(catalogo); 

  if (catalogo.isEmpty) {
    return; 
  }

  stdout.write("Ingresa el número del producto que deseas eliminar: ");
  String? entrada = stdin.readLineSync();
  int? indice = int.tryParse(entrada ?? '');

  if (indice != null && indice >= 0 && indice < catalogo.length) {
    var productoEliminado = catalogo.removeAt(indice);
    print(
        "\n Producto '${productoEliminado['nombre']}' ha sido eliminado correctamente.");
  } else {
    print("Número de producto no válido.");
  }
}