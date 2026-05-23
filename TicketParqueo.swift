import Foundation

class TicketParqueo {
    var numeroTicket: Int
    var vehiculo: Vehiculo
    var espacio: Espacio
    var horaEntrada: Int
    var horaSalida: Int?
    var totalPagar: Double
    var activo: Bool
    var tarifaUsada: Double
    var descuentoAplicado: Double
    var penalizacionAplicada: Double

    init(numeroTicket: Int, vehiculo: Vehiculo, espacio: Espacio, horaEntrada: Int) {
        self.numeroTicket = numeroTicket
        self.vehiculo = vehiculo
        self.espacio = espacio
        self.horaEntrada = horaEntrada
        self.horaSalida = nil
        self.totalPagar = 0.0
        self.activo = true
        self.tarifaUsada = 0.0
        self.descuentoAplicado = 0.0
        self.penalizacionAplicada = 0.0
    }

    func obtenerTarifaPorTipo() -> Double {
        let tipo = vehiculo.tipo.lowercased()
        if tipo == "moto" {
            return 10.0
        } else if tipo == "carro" {
            return 20.0
        } else if tipo == "camion" {
            return 35.0
        } else {
            return 20.0
        }
    }

    func calcularPago() -> Double {
        guard let salida = horaSalida else { return 0.0 }

        var horas = salida - horaEntrada
        if horas <= 0 {
            horas = 1
        }

        let tarifa = obtenerTarifaPorTipo()
        tarifaUsada = tarifa

        let subtotalBase = Double(horas) * tarifa
        var total = subtotalBase
        var descuento = 0.0
        var penalizacion = 0.0

        if horas > 5 && horas <= 8 {
            descuento = subtotalBase * 0.10
            total = subtotalBase - descuento
        }

        if horas > 8 {
            penalizacion = 50.0
            total = subtotalBase + penalizacion
        }

        descuentoAplicado = descuento
        penalizacionAplicada = penalizacion

        return total
    }

    func registrarSalida(horaSalida: Int) {
        self.horaSalida = horaSalida
        self.totalPagar = calcularPago()
        self.activo = false
    }

    func mostrarTicket() {
        print("---- TICKET #\(numeroTicket) ----")
        print("Placa            : \(vehiculo.placa)")
        print("Tipo             : \(vehiculo.tipo)")
        print("Espacio          : \(espacio.numero)")
        print("Hora entrada     : \(horaEntrada):00")

        if let salida = horaSalida {
            var horas = salida - horaEntrada
            if horas <= 0 { horas = 1 }
            let subtotalBase = Double(horas) * tarifaUsada

            print("Hora salida      : \(salida):00")
            print("Horas            : \(horas)")
            print("Tarifa por hora  : L \(String(format: "%.2f", tarifaUsada))")
            print("Subtotal         : L \(String(format: "%.2f", subtotalBase))")

            if descuentoAplicado > 0 {
                print("Descuento 10%%   : -L \(String(format: "%.2f", descuentoAplicado))")
            }
            if penalizacionAplicada > 0 {
                print("Penalizacion     : +L \(String(format: "%.2f", penalizacionAplicada))")
            }

            print("TOTAL A PAGAR    : L \(String(format: "%.2f", totalPagar))")
        } else {
            print("Estado           : Vehiculo aun dentro del parqueo")
        }
    }
}
