var express = require("express");
var router = express.Router();

var analisesController = require("../controllers/analisesController");

router.get("/gasPerdido/:idUsina/:periodo", function (req, res) {
    analisesController.vazamentoTotal(req, res);
});

router.get("/qtdTotalVazamento/:idUsina/:periodo", function (req, res) {
    analisesController.qtdTotalVazamento(req, res);
});


router.get("/medioReparo/:idUsina/:periodo", function (req, res) {
    analisesController.medioReparo(req, res);
});

router.get("/maiorVazamento/:idUsina/:periodo", function (req, res) {
    analisesController.maiorVazamento(req, res);
});


router.get("/graficoMes/:idUsina", function (req, res) {
    analisesController.graficoMes(req, res);
});

router.get("/vazamentoLocal/:idUsina/:periodo", function (req, res) {
    analisesController.vazamentoLocal(req, res);
});


router.get("/listarHistorico/:idUsina", function (req, res) {
    analisesController.listarHistorico(req, res);
});

router.get("/exibirDadosKpi/:idUsina", function (req, res) {
    analisesController.exibirDadosKpi(req, res);
});

module.exports = router;