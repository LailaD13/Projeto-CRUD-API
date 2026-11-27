package com.example.demo.controllers

import com.example.demo.entities.cliente
import com.example.demo.services.clienteService
import org.springframework.http.HttpStatus
import org.springframework.http.ResponseEntity
import org.springframework.web.bind.annotation.DeleteMapping
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.PathVariable
import org.springframework.web.bind.annotation.PostMapping
import org.springframework.web.bind.annotation.PutMapping
import org.springframework.web.bind.annotation.RequestBody
import org.springframework.web.bind.annotation.RequestMapping
import org.springframework.web.bind.annotation.RestController


@RestController
@RequestMapping("/clientes")

class clienteController(private val service: clienteService) {
    @GetMapping
    fun listarTodos(): ResponseEntity<List<cliente>> = ResponseEntity.ok(service.listarTodos())

    @PostMapping
    fun salvar(@RequestBody cliente:cliente): ResponseEntity<cliente>{
        val salvo = service.salvar(cliente)
        return ResponseEntity.status(HttpStatus.CREATED).body(salvo)

    }

    @DeleteMapping("/{id}")
    fun delete (@PathVariable id: Long) : ResponseEntity<Void>{
        service.deletar(id)
        return ResponseEntity.noContent().build()

    }

    @PutMapping("/{id}")
    fun atualizar(@PathVariable id: Long, @RequestBody cliente : cliente) : ResponseEntity<cliente> {
        val atualizado = service.atualizar(id, cliente)
        return ResponseEntity.ok(atualizado)
    }


}