object tom {
    var energia = 50

    method comerUnRaton(raton) {
        energia += 12 + raton.peso()
    }
    method correrDistancia(distancia) {
        energia -= distancia / 2
    }
    method velocidadMaxima() = 5 + energia * 0.10
    method energia() = energia
    method esFeliz() = energia > 50

    method puedeCazarADistancia(distancia) {
        return energia > self.energiaLuegoDeRecorrer(distancia)
    }
    method energiaLuegoDeRecorrer(distancia) {
        return energia - distancia / 2
    }

    method cazarADistancia(distancia, raton) {
        if (self.puedeCazarADistancia(distancia)) {
            self.correrDistancia(distancia)
            self.comerUnRaton(raton)
        }
    }
}

object jerry {
    var edad = 2
    
    method peso() = edad * 20
    method cumplirAnios() {
        edad += 1
    }
}

object nibbles {
    method peso() = 35
}

object perez {
    var dientes = 2

    method peso() = dientes * 30
    method sumarDientes() {
        dientes += 1
    }
}