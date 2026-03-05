//
//  main.swift
//  class7
//
//  Created by Alumno on 4/3/26.
//
import Foundation

// --- Enumeración con Raw Value de tipo String ---
enum MessageStatus: String {
    case enviado = "Enviado"
    case recibido = "Recibido"
    case leido = "Leido"
}

let status: MessageStatus = .enviado
print("status: \(status)")

switch status {
case .enviado:
    print("El mensaje fue enviado")
case .recibido:
    print("El mensaje fue recibido")
case .leido:
    print("El mensaje fue leído")
}

print("-------------------------------")
print(status.rawValue)

// --- Enumeración con Raw Value de tipo Int (Auto-incrementales) ---
enum PuntosCardinales: Int {
    case norte = 1
    case este
    case sur
    case oeste
}

let puntoCardinal: PuntosCardinales = .sur
print("puntoCardinal: \(puntoCardinal)")
print("rawValue: \(puntoCardinal.rawValue)")

enum Dias: Int {
    case lunes = 1
    case martes
    case miércoles
    case jueves
    case viernes
    case sábado
    case domingo
}

// Función para inicializar un Enum desde un entero
func dias(from number: Int) -> Dias? {
    Dias(rawValue: number)
}

if let dia = dias(from: 3) {
    print("El dia numero 3 es el \(dia)")
} else {
    print("Numero de dia invalido")
}

print("-------------------------------")

// --- Enumeraciones sin valor bruto y lógica de retorno ---
enum Semaforo {
    case rojo
    case amarillo
    case verde
}

func action(for s: MessageStatus) -> String {
    switch s {
    case .enviado:
        return "Marcar como leido"
    case .recibido:
        return "Marcar como enviado"
    case .leido:
        return "Marcar como recibido"
    }
}

// --- Enumeración con Valores Asociados (Associated Values) ---
// Ideal para manejar estados de red o UI
enum LoadState {
    case idle
    case loading
    case success(items: [String])
    case failure(message: String)
}

func render(_ state: LoadState) {
    switch state {
    case .idle:
        print("Listo para buscar")
    case .loading:
        print("Cargando...")
    case .success(let items):
        print("Resultados: \(items)")
    case .failure(let message):
        print("Error: \(message)")
    }
}

// Pruebas de renderizado
render(.idle)
render(.loading)
render(.success(items: ["item1", "item2", "item3"]))
render(.failure(message: "No se pudo cargar"))

print("-------------------------------")
