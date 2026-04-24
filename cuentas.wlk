import casa.*

object cuentaCorriente{
    var saldo = 0

    method depositar(cantidad) {
        saldo =  saldo + cantidad
    }

    method extraer(cantidad) {
        saldo = saldo - cantidad
    }

    method saldo() {
        return saldo
    }
}

object cuentaConGastos {
    var saldo = 0
    var costoPorOperacion = 0


    method depositar(cantidad) {
        self.validarDeposito(cantidad)
        saldo = saldo + (cantidad - costoPorOperacion)
    }

    method extraer(cantidad) {
        saldo = saldo - cantidad
    }

    method validarDeposito(_cantidad) {
        if( not (_cantidad > costoPorOperacion)){
            self.error("no se permite el deposito porque el monto: "+ _cantidad+" es menor que que el costo operacional:"+ costoPorOperacion)
        }
    }

    method agregarOperacion(cantidad) {
        costoPorOperacion = cantidad
    }

    method operacion() {
        return costoPorOperacion
    }

    method saldo() {
        return saldo
    }
}

object cuentaCombinada {
    var primeraCuenta = cuentaConGastos
    var segundaCuenta = cuentaCorriente

    method depositar(_cantidad) {
        primeraCuenta.depositar(_cantidad)
    }

    method extraer(_cantidad) {
        self.validarSaldo(_cantidad)
        self.extraerSaldo(_cantidad)


    }

    method extraerSaldo(cantidad) {

        const disponible = 0.max(primeraCuenta.saldo())

        if(primeraCuenta.saldo() >= cantidad){
            primeraCuenta.extraer(cantidad)
        }else{
            primeraCuenta.extraer(disponible)
            segundaCuenta.extraer(cantidad - disponible)

        }

    }


    method ceroSiesNegativo(cuenta) {
        return 0.max(cuenta.saldo())
    }

    method alcansa(_cantidad) {
        return (self.saldo() >=  _cantidad)
    }

    method saldo() {
        return self.ceroSiesNegativo(primeraCuenta) + self.ceroSiesNegativo(segundaCuenta)
    }

    method validarSaldo(cantidad) {
        if(not(self.alcansa(cantidad))){
            self.error("el saldo de ambas cuentas es negativo")
        }
    }

    method cambioDeCuentaPrimaria(cuenta) {
        primeraCuenta = cuenta
    }

    method cambioDeCuentaSecundaria(cuenta) {
        segundaCuenta = cuenta
    }

    method primeraCuenta() {
        return primeraCuenta
    }

    method segundaCuenta(){
        return segundaCuenta
    }
}