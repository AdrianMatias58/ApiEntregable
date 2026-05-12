package com.buffetabogados.spring.abogados_sac.models;

import java.time.LocalDateTime;

import org.hibernate.annotations.CreationTimestamp;

import com.fasterxml.jackson.annotation.JsonBackReference;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Entity
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "abogado")
public class AbogadoModel {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_abogado")
    private Integer id;
    @Column(name = "nombre")
    private String nombre;
    @Column(name = "apellido")
    private String apellido;
    @Column(name = "nro_registro")
    private String nro_registro;
    @Column(name = "telefono")
    private String telefono;
    @Column(name = "correo")
    private String correo;
    @Column(name = "activo")
    private Boolean activo = true;
    @CreationTimestamp
    @Column(name = "fecha_creacion")
    private LocalDateTime fecha_creacion;
    @Column(name = "fecha_eliminacion")
    private LocalDateTime fecha_eliminacion;
    //relaciones entre tablas
    @ManyToOne
    @JsonBackReference
    @JoinColumn(name = "id_rol", nullable =false)
    private RolModel rol;
}
