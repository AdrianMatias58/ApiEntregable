package com.buffetabogados.spring.abogados_sac.Repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.buffetabogados.spring.abogados_sac.models.AbogadoModel;
import com.buffetabogados.spring.abogados_sac.models.RolModel;

@Repository
public interface rol extends JpaRepository <RolModel, Integer> {
    @Query(value = "SELECT nombre,apellido,nro_registro,telefono,correo FROM abogado WHERE id_rol = :rolId AND activo= 1", nativeQuery = true)
    List<AbogadoModel> getAbogadosByRol(@Param("rolId") Integer rolId);
} 
