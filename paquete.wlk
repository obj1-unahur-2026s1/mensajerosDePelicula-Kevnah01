import destinos.*
object paquete {
  var property destino = brooklyn
  var estaPagado = true

  method puedeSerEntregado(unMensajero) {
    return destino.dejaPasar(unMensajero) and estaPagado
  }
  method registrarPago(){
    estaPagado = true
  }
  method rechazarPago(){
    estaPagado = false
  }
  method estaPagado(){
    return estaPagado
  }
  method precio(){
    return 50
  }
}
object paquetito {
  var property destino = brooklyn

  method puedeSerEntregado(unMensajero){
    return destino.dejaPasar(unMensajero)
  }
  method estaPagado(){
    return true
  }
  method precio(){
    return 0
  }
}
object paquetonViajero {
  const property destinos = #{}
  var montoAbonado = 0

  // method puedeSerEntregado(unMensajero){
  //   return 
  // }
  method pagarParcialmente(unMonto){
    montoAbonado = (montoAbonado + unMonto).min(self.precio())
  }
  method estaPagado(){
    return montoAbonado == self.precio()
  }
  method precio(){
    return 100 * destinos.size()
  }
}