import Foundation

func leerTexto(mensaje: String) -> String {
    print(mensaje, terminator: " ")
    return readLine() ?? ""
}

func horaActual() -> Int {
    let calendario = Calendar.current
    let hora = calendario.component(.hour, from: Date())
    return hora
}

print("=== BIENVENIDO AL SISTEMA DE PARQUEO ===")
let nombreParqueo = leerTexto(mensaje: "Ingrese el nombre del parqueo:")

let parqueo = Parqueo(nombre: nombreParqueo)

for i in 1...5 {
    let espacio = Espacio(numero: i)
    parqueo.agregarEspacio(espacio: espacio)
}

print("\nPARQUEO: \(parqueo.nombre)")
print("Tarifas:")
print("  Moto   -> L. 10.00 por hora")
print("  Carro  -> L. 20.00 por hora")
print("  Camion -> L. 35.00 por hora")
print("Descuento del 10%% si el vehiculo estuvo entre 5 y 8 horas.")
print("Penalizacion de L.50 si el vehiculo supera las 8 horas.")
print("Se han creado 5 espacios de parqueo.")

var seguir = true

while seguir {
    print("\n==============================")
    print("  MENU PRINCIPAL - \(parqueo.nombre)")
    print("==============================")
    print("1. Ingresar vehiculo")
    print("2. Retirar vehiculo")
    print("3. Ver vehiculos dentro")
    print("4. Ver espacios disponibles")
    print("5. Ver espacios ocupados")
    print("6. Ver historial de tickets")
    print("7. Ver total recaudado")
    print("8. Ver todos los espacios")
    print("0. Salir")
    print("==============================")

    print("Seleccione una opcion:", terminator: " ")
    let opcion = Int(readLine() ?? "") ?? -1

    switch opcion {

    case 1:
        print("\n--- INGRESAR VEHICULO ---")
        let placa = leerTexto(mensaje: "Placa:")
        let marca = leerTexto(mensaje: "Marca:")
        let color = leerTexto(mensaje: "Color:")
        print("Tipos validos: Moto | Carro | Camion")
        let tipo = leerTexto(mensaje: "Tipo:")

        let hora = horaActual()
        let nuevoVehiculo = Vehiculo(placa: placa, marca: marca, color: color, tipo: tipo)
        parqueo.ingresarVehiculo(vehiculo: nuevoVehiculo, horaEntrada: hora)

    case 2:
        print("\n--- RETIRAR VEHICULO ---")
        let placa = leerTexto(mensaje: "Placa del vehiculo a retirar:")

        let hora = horaActual()
        parqueo.retirarVehiculo(placa: placa, horaSalida: hora)

    case 3:
        parqueo.mostrarVehiculosDentro()

    case 4:
        let reporte = ReporteParqueo(parqueo: parqueo)
        reporte.mostrarEspaciosDisponibles()

    case 5:
        let reporte = ReporteParqueo(parqueo: parqueo)
        reporte.mostrarEspaciosOcupados()

    case 6:
        parqueo.mostrarHistorialTickets()

    case 7:
        let reporte = ReporteParqueo(parqueo: parqueo)
        reporte.mostrarTotalRecaudado()

    case 8:
        parqueo.mostrarEspacios()

    case 0:
        print("\nGracias por usar el sistema de parqueo. Hasta luego!")
        seguir = false

    default:
        print("Opcion no valida. Intente de nuevo.")
    }
}
