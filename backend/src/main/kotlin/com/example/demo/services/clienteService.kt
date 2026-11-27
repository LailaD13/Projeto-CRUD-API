package com.example.demo.services

import com.example.demo.entities.cliente
import com.example.demo.repositories.clienteRepository
import org.springframework.stereotype.Service


@Service
class clienteService(private val repository: clienteRepository) {

    fun listarTodos(): List<cliente> = repository.findAll()

    fun buscarPorId(id: Long): cliente =
        repository.findById(id).orElseThrow { NoSuchElementException(" Cliente com id $id não encontrado") }

    fun salvar(cliente:cliente): cliente{
        return repository.save(cliente)
    }
    fun deletar(id: Long){
        repository.deleteById(id)
    }
    fun atualizar(id: Long, dados: cliente): cliente{
        val existente = buscarPorId(id)

        existente.nome = dados.nome
        existente.cpfCnpj = dados.cpfCnpj
        existente.tipo = dados.tipo
        existente.email = dados.email
        existente.cidade = dados.cidade
        existente.uf = dados.uf
        existente.limiteCredito = dados.limiteCredito
        existente.ativo = dados.ativo

        return repository.save(existente)
    }
}