var express = require("express");
var router = express.Router();

var analisesController = require("../controllers/analisesController");

router.get("/gasPerdido/:idUsina/:periodo", function (req, res) {
    analisesController.vazamentoTotal(req, res);
});

router.get("/tempo-real/:idUsina", function (req, res) {
    analisesController.buscarMedidasEmTempoReal(req, res);
});


router.get("/listarHistorico/:idUsina", function (req, res) {
    analisesController.listarHistorico(req, res);
});

router.get("/exibirDadosKpi/:idUsina", function (req, res) {
    analisesController.exibirDadosKpi(req, res);
});

module.exports = router;