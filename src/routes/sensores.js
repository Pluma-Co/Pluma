
var express = require("express");
var router = express.Router();

var sensorController = require("../controllers/sensorController");

router.get("/listar/:idUsina", function (req, res) {
    sensorController.listarSensores(req, res);
});

module.exports = router;
