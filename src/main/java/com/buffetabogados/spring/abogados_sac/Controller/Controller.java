package com.buffetabogados.spring.abogados_sac.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.buffetabogados.spring.abogados_sac.Dtos.Response.Dto_ApiResponse;
import com.buffetabogados.spring.abogados_sac.Services.Abogado;
import com.buffetabogados.spring.abogados_sac.Services.Rol;
import com.buffetabogados.spring.abogados_sac.models.RolModel;

import org.springframework.web.bind.annotation.GetMapping;


@RestController
@RequestMapping("/api/Abogados")
public class Controller {
    @Autowired
    private Abogado aboServ;
    private Rol rolServ;

    @GetMapping("/getAllRoles")
    public ResponseEntity<Dto_ApiResponse<List<RolModel>>> getAllRoles() {
        Dto_ApiResponse<List<RolModel>> response = rolServ.getAllRol();
        return ResponseEntity.ok(response);
    }
    
    
}
