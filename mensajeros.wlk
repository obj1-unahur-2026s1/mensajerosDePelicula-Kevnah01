import vehiculos.*

object roberto {
    var peso = 70
    var property vehiculo = bicicleta

    method cambiarPeso(nuevoPeso){
        peso = nuevoPeso
    }
    method pesoTotal(){
        return peso + vehiculo.peso()
    }
    method puedeLlamar(){
        return false
    }
}
object chuckNorris {
    method pesoTotal(){
        return 80
    }
    method puedeLlamar(){
        return true 
    }
}
object neo {
    var tieneCredito = true

    method cargarCredito(){
        tieneCredito = true
    }
    method agotarCredito(){
        tieneCredito = false
    }

    method pesoTotal(){
        return 0
    }
    method puedeLlamar(){
        return tieneCredito
    }
}
