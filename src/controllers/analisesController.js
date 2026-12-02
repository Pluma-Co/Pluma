var analiseModel = require("../models/analiseModel");

const fatorM3 = 50000;

function vazamentoTotal(req, res) {

    var idUsina = req.params.idUsina;
    var periodo = req.params.periodo;
    
        if (periodo == 1) {
            periodo = 'DATE(NOW())'
        } else if (periodo == 2) {
            periodo = 'DATE_SUB(NOW(), INTERVAL 30 DAY)'
        }

    console.log(`Buscando KPI de vazamentoTotal no periodo selecionado`);

    analiseModel.vazamentoTotal(idUsina, fatorM3, periodo).then(function (resultado) {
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



function qtdTotalVazamento(req, res) {

    var idUsina = req.params.idUsina;
    var periodo = req.params.periodo;
    
        if (periodo == 1) {
            periodo = 'DATE(NOW())'
        } else if (periodo == 2) {
            periodo = 'DATE_SUB(NOW(), INTERVAL 30 DAY)'
        }

    console.log(`Buscando KPI de qtdVazamentos no periodo selecionado`);

    analiseModel.qtdTotalVazamento(idUsina, periodo).then(function (resultado) {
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
function maiorVazamento(req, res) {

    var idUsina = req.params.idUsina;
    var periodo = req.params.periodo;
    
        if (periodo == 1) {
            periodo = 'DATE(NOW())'
        } else if (periodo == 2) {
            periodo = 'DATE_SUB(NOW(), INTERVAL 30 DAY)'
        }

    console.log(`Buscando KPI de maiorVazamento no periodo selecionado`);

    analiseModel.maiorVazamento(idUsina, periodo).then(function (resultado) {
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


function medioReparo(req, res) {

    var idUsina = req.params.idUsina;
    var periodo = req.params.periodo;
    
        if (periodo == 1) {
            periodo = 'DATE(NOW())'
        } else if (periodo == 2) {
            periodo = 'DATE_SUB(NOW(), INTERVAL 30 DAY)'
        }

    console.log(`Buscando KPI de medioReparo no periodo selecionado`);

    analiseModel.medioReparo(idUsina, periodo).then(function (resultado) {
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

function vazamentoLocal(req, res) {

    var idUsina = req.params.idUsina;
    var periodo = req.params.periodo;
    
        if (periodo == 1) {
            periodo = 'DATE(NOW())'
        } else if (periodo == 2) {
            periodo = 'DATE_SUB(NOW(), INTERVAL 30 DAY)'
        }

    console.log(`Buscando KPI de medioReparo no periodo selecionado`);

    analiseModel.vazamentoLocal(idUsina, fatorM3, periodo).then(function (resultado) {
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



function graficoMes(req, res) {

    var idUsina = req.params.idUsina;

    console.log(`Buscando grafico vazamentos no ano atual`);

    analiseModel.graficoMes(idUsina, fatorM3).then(function (resultado) {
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
    vazamentoTotal,
    buscarMedidasEmTempoReal,
    qtdTotalVazamento,
    listarHistorico,
    medioReparo,
    graficoMes,
    vazamentoLocal,
    maiorVazamento,
    exibirDadosKpi
}