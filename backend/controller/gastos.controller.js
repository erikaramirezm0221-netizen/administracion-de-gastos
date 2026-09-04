const model = require("../model/gastos.model")

class GastosController {

static async consultarCategorias(request, response){

    const categorias = await model.consultarCategorias()

    response.status(200).json({
        data : categorias 
    })


    }
    
    static async consultarTransacciones(request, response){

    const movimiento = await model.consultarTransacciones()

    response.status(200).json({
        data : movimiento 
    })


    }
}
module.exports  = GastosController
