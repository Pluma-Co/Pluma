var database = require("../database/config");

function vazamentoTotal(idUsina, fatorM3, periodo) {

    var instrucaoSql = `SELECT 
                            ROUND(SUM(v.vazamentoTotal) / ${fatorM3}, 2) AS totalVazamento
                            FROM vazamento v
                        JOIN sensor s ON v.fkSensor = s.id
                        WHERE dataInicio >= ${periodo}
                            AND dataInicio <= NOW()
                            AND s.fkUsina = ${ Number(idUsina) };`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function qtdTotalVazamento(idUsina) {

    var instrucaoSql = `SELECT
                            s.id AS sensorId,
                            s.localInstalacao AS localSensor,
                            m.indiceGas,
                            DATE_FORMAT(m.dtMedicao, '%H:%i:%s') AS momento_grafico,
                             m.dtMedicao
                        FROM sensor s
                        JOIN medicao m ON m.fkSensor = s.id
                        WHERE s.fkUsina = ${idUsina}
                            AND m.dtMedicao = (
                                SELECT MAX(m2.dtMedicao)
                                FROM medicao m2
                                WHERE m2.fkSensor = s.id)
                        ORDER BY s.id`;


    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function listarHistorico(idUsina) {

    var instrucaoSql = `SELECT usina, local, vazamento, duracao, data
                    FROM vwHistoricoVazamentos
                    WHERE idUsina = ${idUsina}
                    ORDER BY dataFim DESC;`;


    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function exibirDadosKpi(idUsina) {

    var instrucaoSql = `SELECT *
                    FROM vwVazamentosKpi
                    WHERE idUsina = ${idUsina}
                    `;


    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    buscarUltimasMedidas,
    buscarMedidasEmTempoReal,
    listarHistorico,
    exibirDadosKpi
}
