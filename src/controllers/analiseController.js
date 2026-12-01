var analiseModel = require("../models/analiseModel");

function buscarUltimasMedidas(req, res) {

    const limite_linhas = 7;

    var idUsina = req.params.idUsina;

    console.log(`Recuperando as ultimas ${limite_linhas} medidas`);

    analiseModel.buscarUltimasMedidas(idUsina, limite_linhas).then(function (resultado) {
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


function buscarMedidasEmTempoReal(req, res) {

    var idUsina = req.params.idUsina;

    console.log(`Recuperando medidas em tempo real`);

    analiseModel.buscarMedidasEmTempoReal(idUsina).then(function (resultado) {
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

function listarHistorico(req, res) {

    var idUsina = req.params.idUsina;

    console.log(`Recuperando medidas em tempo real`);

    analiseModel.listarHistorico(idUsina).then(function (resultado) {
        if (resultado.length > 0) {
            res.status(200).json(resultado);
        } else {
            res.status(204).send("Nenhum resultado encontrado!")
        }
    }).catch(function (erro) {
        console.log(erro);
        console.log("Houve um erro ao buscar o histórico.", erro.sqlMessage);
        res.status(500).json(erro.sqlMessage);
    });
}

function exibirDadosKpi(req, res) {

    var idUsina = req.params.idUsina;

    console.log(`Recuperando medidas em tempo real`);

    analiseModel.exibirDadosKpi(idUsina).then(function (resultado) {
        if (resultado.length > 0) {
            res.status(200).json(resultado);
        } else {
            res.status(204).send("Nenhum resultado encontrado!")
        }
    }).catch(function (erro) {
        console.log(erro);
        console.log("Houve um erro ao buscar o histórico.", erro.sqlMessage);
        res.status(500).json(erro.sqlMessage);
    });
}




module.exports = {
    buscarUltimasMedidas,
    buscarMedidasEmTempoReal,
    listarHistorico,
    exibirDadosKpi
}