import Foundation

class Espacio {
    var numero: Int
    var ocupado: Bool
    var vehiculo: Vehiculo?

    init(numero: Int) {
        self.numero = numero
        self.ocupado = false
        self.vehiculo = nil
    }

    func ocupar(vehiculo: Vehiculo) {
        self.vehiculo = vehiculo
        self.ocupado = true
    }

    func liberar() {
        self.vehiculo = nil
        self.ocupado = false
    }

    func mostrarEspacio() {
        if ocupado {
            print("Espacio \(numero) - Ocupado por: \(vehiculo!.placa)")
        } else {
            print("Espacio \(numero) - Disponible")
        }
    }
}
