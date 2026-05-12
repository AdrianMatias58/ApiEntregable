package com.buffetabogados.spring.abogados_sac.Services;

import java.util.List;

import javax.management.relation.Role;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.buffetabogados.spring.abogados_sac.Dtos.Response.Dto_ApiResponse;
import com.buffetabogados.spring.abogados_sac.Repositories.rol;
import com.buffetabogados.spring.abogados_sac.models.RolModel;
@Service
public class Rol {
    @Autowired
    private rol rolrepo;
    public Dto_ApiResponse<List<RolModel>> getAllRol()
    {
        var allRols = rolrepo.findAll();
        if (allRols.isEmpty()) {
            return new Dto_ApiResponse(false, "no se han encontrado roles", allRols);
        }
        return new Dto_ApiResponse(true,"roles encontrados", allRols);
    }
    public  Dto_ApiResponse<List<RolModel>> getAllAbogados(Integer id)
    {
        var abogados = rolrepo.getAbogadosByRol(id);
        if (abogados.isEmpty()) {
            return new Dto_ApiResponse(false, "no se han abogados para este rol", abogados);
        }
        return new Dto_ApiResponse(true, "han encontrado abogados", abogados);
    }

}
