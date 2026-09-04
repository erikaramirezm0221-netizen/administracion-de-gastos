const express = require("express")
const router = express.Router()
const controller = require("../controller/gastos.controller")

router.get("/categorias",controller.consultarCategorias)
router.get("/transacciones",controller.consultarTransacciones)

module.exports = router