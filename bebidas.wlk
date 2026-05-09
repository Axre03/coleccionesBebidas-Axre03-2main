object whisky {

    method rendimientoQueOtorga(dosisConsumida) {
        return 0.9 ** dosisConsumida
    }
}

object terere {

    method rendimientoQueOtorga(dosisConsumida) {
        return 1.max(0.1 * dosisConsumida)
    }
}

object cianuro {

    method rendimientoQueOtorga(dosisConsumida) {
        return 0
    }
}

object tito {

    var peso = 70
    var bebidaConsumida = cianuro
    var cantidadConsumida = 0

    method consumir(cantidad, bebida) {
        cantidadConsumida = cantidad
        bebidaConsumida = bebida
    }

    method inerciaBase() {
        return 490
    }

    method velocidad() {
        return bebidaConsumida.rendimientoQueOtorga(cantidadConsumida)
            * self.inerciaBase()
            / peso
    }
}

object licuado {

    var nutrientes = []

    method agregarNutriente(nutriente) {
        nutrientes.add(nutriente)
    }

    method rendimientoQueOtorga(dosisConsumida) {
        return nutrientes.sum() * (dosisConsumida / 1000)
    }
}

class AguaSaborizada {

    var propiedad bebida

    method rendimientoQueOtorga(dosisConsumida) {
        return 1 + bebida.rendimientoQueOtorga(dosisConsumida * 0.25)
    }
}

class Coctel {

    var bebidas = []

    method agregarBebida(bebida) {
        bebidas.add(bebida)
    }

    method rendimientoQueOtorga(dosisConsumida) {

        return bebidas.fold(
            1,
            { acumulado, bebida =>
                acumulado * bebida.rendimientoQueOtorga(dosisConsumida)
            }
        )
    }
}