import destinos.*
import vehiculos.*
import mensajeros.*
import paquete.*
import empresa.*

describe "Test segunda parte" {
    test "contratar un mensajero" {
    empresa.contratarMensajero(roberto)
    assert.that(empresa.mensajeros().contains(roberto))
  }
    test "despedir un mensajero, luego de contratarlo"{
    empresa.contratarMensajero(roberto)
    empresa.despedirMensajero(roberto)
    assert.notThat(empresa.mensajeros().contains(roberto))
  }
    test "despedir todos los mensajeros (luego de contratar 2)"{
        empresa.contratarMensajero(roberto)
        empresa.contratarMensajero(neo)
        empresa.despedirTodosLosMensajeros()
        assert.that(empresa.mensajeros().isEmpty())
  }
    test "Saber el peso del último mensajero de la empresa.Luego de contratar a neo y roberto"{
        empresa.contratarMensajero(neo)
        empresa.contratarMensajero(roberto)
        assert.equals(90, empresa.pesoUltimoMensajero())
  }
}