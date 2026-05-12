package com.buffetabogados.spring.abogados_sac.Services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.buffetabogados.spring.abogados_sac.Dtos.Response.Dto_ApiOperacion;
import com.buffetabogados.spring.abogados_sac.Dtos.Response.Dto_ApiResponse;
import com.buffetabogados.spring.abogados_sac.Repositories.abogado;
import com.buffetabogados.spring.abogados_sac.Repositories.rol;
import com.buffetabogados.spring.abogados_sac.models.AbogadoModel;
import com.buffetabogados.spring.abogados_sac.models.RolModel;

@Service
public class Abogado {
    @Autowired
    private abogado abogadorepo;
    private rol rolrepo;
    
    public Dto_ApiOperacion inHabilitarAbogado(Integer idAbogado)
    {
        AbogadoModel abogado = abogadorepo.findById(idAbogado).orElse(null);
        try {
            abogado.setActivo(false);
            abogadorepo.save(abogado);
            return new Dto_ApiOperacion(true, "estado de abogado de abogado actulizado");
        } catch (Exception e) {
            return new Dto_ApiOperacion(false, "estado de abogado de abogado actulizado");
        }
    }
    public Dto_ApiOperacion actulizarRol(Integer idAbogado, Integer idRol){
        AbogadoModel abogado = abogadorepo.findById(idAbogado).orElse(null);
        RolModel rol = rolrepo.findById(idRol).orElse(null);
        //actulizar abogado
        try {
            abogado.setRol(rol);
            abogadorepo.save(abogado);
            return new Dto_ApiOperacion(true, "rol actulizado");
        } catch (Exception e) {
            return new Dto_ApiOperacion(false, "error al actulizar rol");
        }

    }
    public Dto_ApiOperacion crearAbogado(AbogadoModel datos)
    {
        try {
            abogadorepo.save(datos);
            return new Dto_ApiOperacion(true, "abogado ingresado correctamente");
        } catch (Exception e) {
            return new Dto_ApiOperacion(false, "abogado ingresado correctamente");
        }
    }
    public Dto_ApiResponse<List<AbogadoModel>> getAllAbogados(Integer idRol)
    {
        var abogadoByRol = abogadorepo.getAllByRol();
        if (abogadoByRol.isEmpty()) {
            return new Dto_ApiResponse(false, "no hay datos disponibles", abogadoByRol);
        }
        return new Dto_ApiResponse(true, "Abogados disponibles por rol", abogadoByRol);
    }
    public Dto_ApiResponse<List<AbogadoModel>> getAllByEstado (Integer idEstado){
        var abogados = abogadorepo.getAbogadoByEstado(idEstado);
        if (abogados.isEmpty()) {
            return new Dto_ApiResponse(false, "no hay abogados con este estado", abogados);
        } 
        return new Dto_ApiResponse(true, "Abpgados con este estado", abogados);
    }
}
