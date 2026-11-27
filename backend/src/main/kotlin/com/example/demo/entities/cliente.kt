package com.example.demo.entities

import jakarta.persistence.Column
import jakarta.persistence.Entity
import jakarta.persistence.GeneratedValue
import jakarta.persistence.GenerationType
import jakarta.persistence.Id
import jakarta.persistence.Table
import java.math.BigDecimal
import java.time.LocalDate


@Entity
@Table(name = "clientes")
class cliente {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    var id: Long? = null

    @Column(length = 120)
    var nome: String? = null

    @Column(name = "cpf_cnpj", length = 11)
    var cpfCnpj: String? = null

    @Column(length = 2)
    var tipo: String? = null

    @Column(length = 120)
    var email: String? = null

    @Column(length = 60)
    var cidade: String? = null

    @Column(length = 2)
    var uf: String? = null

    @Column(name = "limite_credito", precision = 12, scale = 2)
    var limiteCredito: BigDecimal? = null

    @Column()
    var ativo: Boolean? = true

    @Column(name = "data_cadastro")
    var dataCadastro: LocalDate? = null


}