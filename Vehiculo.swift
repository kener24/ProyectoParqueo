import Foundation

class Vehiculo {
    var placa: String
    var marca: String
    var color: String
    var tipo: String

    init(placa: String, marca: String, color: String, tipo: String) {
        self.placa = placa
        self.marca = marca
        self.color = color
        self.tipo = tipo
    }

    func mostrarVehiculo() {
        print("Placa : \(placa)")
        print("Marca : \(marca)")
        print("Color : \(color)")
        print("Tipo  : \(tipo)")
    }
}
