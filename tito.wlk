import bebidasSimples.*
import mezclas.*

object tito {
  var property sustanciaActual = whisky
  var property dosisConsumida = 0
 
  method peso() = 70
  method inerciaBase() = 490
  
  method velocidad() = self.rendimiento() * self.inerciaBase() / self.peso() 
  method rendimiento() = sustanciaActual.rendimientoQueOtorga(dosisConsumida)

  method consumir(cantidad, bebida) {
    self.sustanciaActual (bebida)
    self.dosisConsumida (cantidad)
  }
}