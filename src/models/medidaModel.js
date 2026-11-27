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
                        ) < 7
                    ORDER BY m.dtMedicao ASC, s.id ASC`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarMedidasEmTempoReal(idUsina) {

    var instrucaoSql = `SELECT 
                        s.id AS sensorId,
                        s.localInstalacao AS localSensor,
                        m.indiceGas,
                        DATE_FORMAT(dtMedicao,'%H:%i:%s') as momento_grafico
                    FROM medicao m
                    JOIN sensor s ON s.id = m.fkSensor
                    WHERE s.fkUsina = ${idUsina}
                    ORDER BY m.dtMedicao DESC 
                    LIMIT 1`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    buscarUltimasMedidas,
    buscarMedidasEmTempoReal
}
