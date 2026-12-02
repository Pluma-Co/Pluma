var express = require("express");
var router = express.Router();

var medidaController = require("../controllers/medidaController");

router.get("/ultimas/:idUsina", function (req, res) {
    medidaController.buscarUltimasMedidas(req, res);
});

router.get("/tempo-real/:idUsina", function (req, res) {
    medidaController.buscarMedidasEmTempoReal(req, res);
});


router.get("/listarHistorico/:idUsina", function (req, res) {
    medidaController.listarHistorico(req, res);
});

router.get("/exibirDadosKpi/:idUsina", function (req, res) {
    medidaController.exibirDadosKpi(req, res);
});

module.exports = router;