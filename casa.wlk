import cuentas.*
import estrategias.*

object casa {
    var cuenta = cuentaCorriente
    var estrategia = full
    var viveres = 30
    var reparaciones = 0
    var totalGastos = 0
    

    method gasto() {
        return totalGastos 
    }

    method depositar(monto) {
        cuenta.depositar(monto)
    
    }
    method gastar(monto) {
        cuenta.extraer(monto)
        totalGastos = totalGastos + monto
    }
//viveres y peraracion 
    method comprarViveres(porcentajeAComprar,calidad) {
        self.validarViveres(porcentajeAComprar)
        viveres = viveres + porcentajeAComprar
        self.gastar(porcentajeAComprar * calidad)
    }

    method validarViveres(_porcentajeAComprar) {
        if(viveres + _porcentajeAComprar > 100){
            self.error("tiene viveres suficientes")
        }
    }
    
    method casaEnOrden() {
        return self.suficientesViveres() && not (self.hayQueReparar())
    }
    
    method suficientesViveres() {
        return viveres >= 40
    }

    method hayQueReparar() {
        return reparaciones > 0
    }

    method reparar() {
        self.gastar(reparaciones)
        reparaciones = 0
    }

    method romper(monto) {
        reparaciones = reparaciones + monto
    }



    method cambiarViveres(monto) {
        viveres = monto
    }

    method viveres() {
        return viveres
    }

    method cambiarReparaciones(monto) {
        reparaciones= monto
    }

    method reparaciones() {
        return reparaciones
    }

//---------------------------------------------
//cuenta combinada ejercicio 2
    method cambioDeCuenta(_cuenta) {
        cuenta= _cuenta
    }

//----------------------------------------------------

    method cambioDeMes() {
        totalGastos = 0
        estrategia.aplicaMantenimiento(self)
    }

    method cuenta() {
        return cuenta
    }


//---------------------------------------------------
//metodos de ahorro y mantenimiento
    
    method cambiarEstrategia(_estrategia) {
        estrategia=_estrategia
    }


}




