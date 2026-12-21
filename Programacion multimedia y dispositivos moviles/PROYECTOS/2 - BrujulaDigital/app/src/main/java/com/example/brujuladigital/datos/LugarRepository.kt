package com.example.brujuladigital.datos

class LugarRepository(
    private val lugarDao: LugarDao
) {

    suspend fun insertar(lugar: Lugar): Long {
        return lugarDao.insertar(lugar)
    }

    suspend fun buscarPorId(id: Long): Lugar? {
        return lugarDao.buscarPorId(id)
    }

    suspend fun obtenerTodos(): List<Lugar> {
        return lugarDao.obtenerTodos()
    }
}