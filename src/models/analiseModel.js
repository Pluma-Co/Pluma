var database = require("../database/config");

function buscarUltimasMedidas(idUsina, limite_linhas) {

    var instrucaoSql = `SELECT 
                        s.id AS sensorId,
                        s.localInstalacao AS localSensor,
                        m.indiceGas,
                        DATE_FORMAT(m.dtMedicao, '%H:%i:%s') AS momento_grafico,
                        m.dtMedicao
                    FROM medicao m
                    JOIN sensor s ON s.id = m.fkSensor
                    WHERE s.fkUsina = ${ idUsina }
                        AND(
                            SELECT COUNT(*)
                            FROM medicao m2
                            WHERE m2.fkSensor = m.fkSensor
                            AND m2.dtMedicao > m.dtMedicao
                        ) < ${ limite_linhas }
                    ORDER BY s.id`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarMedidasEmTempoReal(idUsina) {

    var instrucaoSql = `SELECT
                            s.id AS sensorId,
                            s.localInstalacao AS localSensor,
                            m.indiceGas,
                            DATE_FORMAT(m.dtMedicao, '%H:%i:%s') AS momento_grafico,
                             m.dtMedicao
                        FROM sensor s
                        JOIN medicao m ON m.fkSensor = s.id
                        WHERE s.fkUsina = ${ idUsina }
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
