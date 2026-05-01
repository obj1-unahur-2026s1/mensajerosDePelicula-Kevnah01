object bicicleta {
    method peso(){
        return 5
    }
}
object camion {
    var cantidadAcoplados = 1
    
    method cambiarCantidadAcomplados(nuevaCantidad) {
        cantidadAcoplados = nuevaCantidad
    }
    method peso() {
        return cantidadAcoplados * 500
    }
}