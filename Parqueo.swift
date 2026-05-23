import Foundation

class Parqueo {
    var nombre: String
    var espacios: [Espacio]
    var tickets: [TicketParqueo]
    var contadorTickets: Int

    init(nombre: String) {
        self.nombre = nombre
        self.espacios = []
        self.tickets = []
        self.contadorTickets = 1
    }

    func agregarEspacio(espacio: Espacio) {
        espacios.append(espacio)
    }

    func mostrarEspacios() {
        print("\nEspacios del parqueo:")
        for espacio in espacios {
            espacio.mostrarEspacio()
        }
    }

    func buscarEspacioDisponible() -> Espacio? {
        for espacio in espacios {
            if !espacio.ocupado {
                return espacio
            }
        }
        return nil
    }

    func ingresarVehiculo(vehiculo: Vehiculo, horaEntrada: Int) {
        if vehiculo.placa.isEmpty {
            print("ERROR: La placa no puede estar vacia.")
            return
        }

        for ticket in tickets {
            if ticket.activo && ticket.vehiculo.placa == vehiculo.placa {
                print("ERROR: El vehiculo con placa \(vehiculo.placa) ya se encuentra dentro del parqueo.")
                return
            }
        }

        guard let espacioLibre = buscarEspacioDisponible() else {
            print("ERROR: No hay espacios disponibles en este momento.")
            return
        }

        espacioLibre.ocupar(vehiculo: vehiculo)
        let nuevoTicket = TicketParqueo(numeroTicket: contadorTickets, vehiculo: vehiculo, espacio: espacioLibre, horaEntrada: horaEntrada)
        tickets.append(nuevoTicket)
        contadorTickets += 1

        print("\nVehiculo ingresado correctamente.")
        vehiculo.mostrarVehiculo()
        print("Espacio asignado : \(espacioLibre.numero)")
        print("Hora de entrada  : \(horaEntrada):00")
    }

    func retirarVehiculo(placa: String, horaSalida: Int) {
        var encontrado = false

        for ticket in tickets {
            if ticket.activo && ticket.vehiculo.placa == placa {
                encontrado = true

                if horaSalida < ticket.horaEntrada {
                    print("ERROR: La hora de salida no puede ser menor que la hora de entrada (\(ticket.horaEntrada):00).")
                    return
                }

                ticket.registrarSalida(horaSalida: horaSalida)
                ticket.espacio.liberar()

                print("\n---- SALIDA REGISTRADA ----")
                ticket.mostrarTicket()
                return
            }
        }

        if !encontrado {
            print("ERROR: No se encontro ningun vehiculo con placa \(placa) dentro del parqueo.")
        }
    }

    func mostrarVehiculosDentro() {
        print("\n---- VEHICULOS DENTRO ----")
        var hay = false
        for ticket in tickets {
            if ticket.activo {
                hay = true
                print("Placa  : \(ticket.vehiculo.placa)")
                print("Marca  : \(ticket.vehiculo.marca)")
                print("Espacio: \(ticket.espacio.numero)")
                print("---")
            }
        }
        if !hay {
            print("No hay vehiculos dentro del parqueo.")
        }
    }

    func mostrarHistorialTickets() {
        print("\n---- HISTORIAL DE TICKETS ----")
        if tickets.isEmpty {
            print("No hay tickets registrados.")
        } else {
            for ticket in tickets {
                ticket.mostrarTicket()
                print("")
            }
        }
    }
}
