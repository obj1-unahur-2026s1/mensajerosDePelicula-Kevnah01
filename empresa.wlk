import mensajeros.*
import paquete.*
object empresa {
    const property mensajeros = [] 
    const property paquetesPendientes = [] 
    const property paquetesEnviados = []

    method contratarMensajero(unMensajero){
        mensajeros.add(unMensajero)
    }
    method despedirMensajero(unMensajero){
        mensajeros.remove(unMensajero)
    }
    method despetirTodosLosMensajeros(){
        mensajeros.clear()
    }
    method esGrande(){
        return mensajeros.size() > 2
    }
    method puedeEntregarPrimerEmpleado(){
        paquete.puedeSerEntregado(mensajeros.first())
    }
    method pesoUltimoMensajero(){
        mensajeros.last().peso()
    }
    method pesoTotalMensajeros(){
        return mensajeros.sum({m => m.pesoTotal()})
    }
    method puedeEntregarsePorAlMenosUnMensajero(){
        return mensajeros.any({m => paquete.puedeSerEntregado(m)})
    }
    method puedenEntregarElPaquete(){
        return mensajeros.filter({m => paquete.puedeSerEntregado(m)})
    }
    method tieneSobrepeso(){
        return self.pesoTotalMensajeros() / mensajeros.size() > 500
    }

    method paquetesEnviados(){
        return paquetesEnviados
    }
    method enviarPaquete(unPaquete){
        if (unPaquete.puedeSerEntregado(self.puedenEntregarElPaquete().anyOne()) and not self.puedenEntregarElPaquete().isEmpty()){
            paquetesEnviados.add(unPaquete)
        }
        else{
            paquetesPendientes.add(unPaquete)
        }
    }
    method totalGanancias(){
        return paquetesEnviados.sum({p => p.precio()})
    }
}