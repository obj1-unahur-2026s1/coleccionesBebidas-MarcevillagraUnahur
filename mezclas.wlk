import bebidasSimples.*

object licuadoDeFrutas {
  const property nutrientes = []
  
  method agregarIngrediente(nutrienteAporte) {
    nutrientes.add(nutrienteAporte)
  }

  method limpiarIngredientes() {
    nutrientes.clear()
  }

  method rendimientoQueOtorga(dosisConsumida) {
    if (nutrientes.isEmpty()) {
      return 0
    }
    return (dosisConsumida / 1000) * nutrientes.sum()
  }
}

object aguaSaborizada {
  var property bebidaBase = whisky
  
  method rendimientoQueOtorga(dosisConsumida) =
    1 + bebidaBase.rendimientoQueOtorga(dosisConsumida / 4)
}

object coctel {
  const property bebidas = []
  
  method agregarBebida(bebida) {
    bebidas.add(bebida)
  }

  method limpiarBebidas() {
    bebidas.clear()
  }
  
  method rendimientoQueOtorga(dosisConsumida) {
    if (bebidas.isEmpty()) {
      return 0
    }
    const dosisPorBebida = dosisConsumida / bebidas.size()
    var producto = 1
    bebidas.forEach({ b => producto = producto * b.rendimientoQueOtorga(dosisPorBebida) })
    return producto
  }
}
