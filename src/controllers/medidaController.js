var medidaModel = require("../models/medidaModel");

function buscarUltimasMedidas(req, res) {
    var idUsina = req.params.idUsina;

    medidaModel.buscarUltimasMedidas(idUsina)
        .then((resultado) => {
            if (resultado.length > 0) res.status(200).json(resultado);
            else res.status(204).send("Nenhum resultado encontrado!");
        })
        .catch((erro) => res.status(500).json(erro.sqlMessage));
}


function buscarMedidasEmTempoReal(req, res) {

    var idUsina = req.params.idUsina;

    console.log(`Recuperando medidas em tempo real`);

    medidaModel.buscarMedidasEmTempoReal(idUsina).then(function (resultado) {
        if (resultado.length > 0) {
            res.status(200).json(resultado);
        } else {
            res.status(204).send("Nenhum resultado encontrado!")
        }
    }).catch(function (erro) {
        console.log(erro);
        console.log("Houve um erro ao buscar as ultimas medidas.", erro.sqlMessage);
        res.status(500).json(erro.sqlMessage);
    });
}

module.exports = {
    buscarUltimasMedidas,
    buscarMedidasEmTempoReal

}