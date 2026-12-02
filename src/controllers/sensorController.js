
var sensorModel = require("../models/sensorModel");

function listarSensores(req, res) {

    var idUsina = Number(req.params.idUsina);

    if (!Number.isInteger(idUsina) || idUsina <= 0) {
        return res.status(400).send("ID da usina inválido!");
    }

    sensorModel.listarSensores(idUsina)
        .then(function (resultado) {

            res.status(200).json(resultado);

        }).catch(function (erro) {

            console.log(erro);
            res.status(500).json("Erro ao buscar sensores.");

        });
}

module.exports = {
    listarSensores
}
