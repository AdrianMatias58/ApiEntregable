package com.buffetabogados.spring.abogados_sac.Dtos;

public class Response {

    public record Dto_ApiResponse<T>(
        Boolean succes,
        String message,
        T data
    ) {
    }
    public record Dto_ApiOperacion(
        Boolean succes,
        String message
    ){}
}
