import Foundation

class ReporteParqueo {
    var parqueo: Parqueo

    init(parqueo: Parqueo) {
        self.parqueo = parqueo
    }

    func mostrarEspaciosDisponibles() {
        print("\n---- ESPACIOS DISPONIBLES ----")
        var cantidad = 0
        for espacio in parqueo.espacios {
            if !espacio.ocupado {
                print("Espacio \(espacio.numero) - Disponible")
                cantidad += 1
            }
        }
        if cantidad == 0 {
            print("No hay espacios disponibles.")
        }
        print("Total disponibles: \(cantidad)")
    }

    func mostrarEspaciosOcupados() {
        print("\n---- ESPACIOS OCUPADOS ----")
        var cantidad = 0
        for espacio in parqueo.espacios {
            if espacio.ocupado {
                print("Espacio \(espacio.numero) - Ocupado por: \(espacio.vehiculo!.placa)")
                cantidad += 1
            }
        }
        if cantidad == 0 {
            print("No hay espacios ocupados.")
        }
        print("Total ocupados: \(cantidad)")
    }

    func mostrarTotalRecaudado() {
        var total = 0.0
        for ticket in parqueo.tickets {
            if !ticket.activo {
                total += ticket.totalPagar
            }
        }
        print("\n---- TOTAL RECAUDADO ----")
        print("L \(String(format: "%.2f", total))")
    }
}
