const db = require("../config/db")

class GastosModel{

static async consultarGastos(){
    const [resultados] = await db.query("SELECT * FROM  categorias")

    //[datos[metadatos] para que no nos salgan los metadatos ponemos las llaves en los resultados.
     console.log(resultados )
     return resultados 
    }

}
   module.exports = GastosModel
//const prueba  = GastosModel
//prueba.consultarGastos()