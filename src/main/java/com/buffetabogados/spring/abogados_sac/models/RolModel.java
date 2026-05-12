package com.buffetabogados.spring.abogados_sac.models;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonManagedReference;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Entity
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "rol")
public class RolModel {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name ="id_rol")
    private Integer id;
    @Column(name ="nombre_rol")
    private String nombre;
    @Column( name = "descripcion")
    private String descripcion;
    @Column( name = "eliminado", nullable = false)
    private Boolean activo = false;
    //relaciones
    @OneToMany(mappedBy = "rol")
    @JsonManagedReference
    private List<AbogadoModel> abogados;
}
