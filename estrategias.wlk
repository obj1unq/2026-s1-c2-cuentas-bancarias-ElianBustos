import casa.*
import cuentas.*


object minimo {
    var calidad = 0
method aplicaMantenimiento(_casa) {
        if(not(_casa.suficientesViveres())){
            const falta = 40 - _casa.viveres()
            const costo = falta * calidad
            self.intentarComprarViveres(_casa, falta, costo)
        }

    }

    method calidad(cant) {
        calidad = cant
    } 

    method intentarComprarViveres(_casa,falta,costo) {
        if(_casa.cuenta().saldo() >= costo) {
                _casa.comprarViveres(falta, calidad)
            }
    }
}

object full {
    const calidad = 5
    method aplicaMantenimiento(_casa) {
        
        if(_casa.casaEnOrden()){
            self.mantenimientoTotal(_casa)
        }else{
            self.mantenimientoBasico(_casa)
        }

    
    }

    method mantenimientoTotal(_casa) {
        const falta = 100 - _casa.viveres()
        _casa.comprarViveres(falta,calidad)
    }

    method mantenimientoBasico(_casa) {
        self.minimoCasa(_casa)
        self.repararCasa(_casa)
        
    }

    method repararCasa(_casa) {
        if(_casa.hayQueReparar()&& _casa.cuenta().saldo()>= _casa.reparaciones()){
            _casa.reparar()
        }
    }

    method minimoCasa(_casa) {
        if(not(_casa.suficientesViveres())){
            const falta = 40 - _casa.viveres()
            _casa.comprarViveres(falta,calidad)
            
        }
    }
}