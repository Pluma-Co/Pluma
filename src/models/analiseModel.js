var database = require("../database/config");

function vazamentoTotal(idUsina, fatorM3, periodo) {

    var instrucaoSql = `SELECT 
                            IFNULL(ROUND(SUM(v.vazamentoTotal) / ${fatorM3}, 2),0) AS totalVazamento
                            FROM vazamento v
                        JOIN sensor s ON v.fkSensor = s.id
                        WHERE dataInicio >= ${periodo}
                            AND dataInicio <= NOW()
                            AND s.fkUsina = ${idUsina};`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function qtdTotalVazamento(idUsina, periodo) {

    var instrucaoSql = `SELECT COUNT(*) qtdVazamentos
                        FROM vazamento v
                        JOIN sensor s ON s.id = v.fkSensor
                        WHERE dataInicio >= ${periodo}
                        AND dataInicio <= NOW()
                        AND s.fkUsina = ${idUsina};`;


    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function maiorVazamento(idUsina, periodo) {

    var instrucaoSql = `SELECT IFNULL(MAX(TIMESTAMPDIFF(HOUR, dataInicio, dataFim)), 0) maiorTempoVazamento
                        FROM vazamento v
                        JOIN sensor s ON s.id = v.fkSensor
                        WHERE dataInicio >= ${periodo}
                        AND dataInicio <= NOW()
                        AND s.fkUsina = ${idUsina};`;


    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function graficoMes(idUsina, fatorM3) {

        var instrucaoSql = `SELECT MONTH(vazamento.dataInicio) mes, SUM(vazamento.vazamentoTotal) / ${fatorM3} total
                            FROM vazamento
                            JOIN sensor ON vazamento.fkSensor = sensor.id
                            WHERE YEAR(vazamento.dataInicio) = YEAR(NOW())
                            AND sensor.fkUsina = ${idUsina}
                            GROUP BY MONTH(vazamento.dataInicio)
                            ORDER BY mes;`;


    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function medioReparo(idUsina, periodo) {

    var instrucaoSql = `SELECT IFNULL(TRUNCATE(AVG(TIMESTAMPDIFF(HOUR, dataInicio, dataFim)), 0),0) medioReparo
                        FROM vazamento v
                        JOIN sensor s ON s.id = v.fkSensor
                        WHERE dataInicio >= ${periodo}
                        AND dataInicio <= NOW()
                        AND s.fkUsina = ${idUsina};`;


    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function vazamentoLocal(idUsina, fatorM3, periodo) {

    var instrucaoSql = `SELECT
                sensor.localInstalacao localInstalacao,
                sensor.fkUsina,
                SUM(vazamento.vazamentoTotal) / ${fatorM3} total
                FROM vazamento
                JOIN sensor ON vazamento.fkSensor = sensor.id
                WHERE vazamento.dataInicio >= ${periodo}
                AND vazamento.dataInicio < NOW()
                AND sensor.fkUsina = ${idUsina}
                GROUP BY sensor.localInstalacao, sensor.fkUsina
                ORDER BY Total DESC;`;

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
    vazamentoTotal,
    qtdTotalVazamento,
    listarHistorico,
    maiorVazamento,
    medioReparo,
    graficoMes,
    vazamentoLocal,
    exibirDadosKpi
}
