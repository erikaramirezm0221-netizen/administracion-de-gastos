const db = require("../config/db")

class GastosModel {

    static async consultarCategorias() {
        const [resultados] = await db.query("SELECT * FROM  categorias")

        //[datos[metadatos] para que no nos salgan los metadatos ponemos las llaves en los resultados.
        console.log(resultados)
        return resultados
    }

    static async consultarTransacciones() {
        const [resultados] = await db.query("SELECT * FROM  transacciones")

        //[datos[metadatos] para que no nos salgan los metadatos ponemos las llaves en los resultados.
        console.log(resultados)
        return resultados
    }
}
module.exports = GastosModel
//const prueba  = GastosModel
//prueba.consultarGastos()
