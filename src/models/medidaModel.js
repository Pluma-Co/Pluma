var database = require("../database/config");

function buscarUltimasMedidas(idAquario, limite_linhas) {

    var instrucaoSql = `SELECT 
                        indiceGas AS ppm,
                        dtMedicao,
                        DATE_FORMAT(dtMedicao,'%H:%i:%s') as momento_grafico
                    FROM medicao
                    WHERE fksensor = ${idAquario}
                    ORDER BY id DESC LIMIT ${limite_linhas}`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarMedidasEmTempoReal(idAquario) {

    var instrucaoSql = `SELECT 
                        indiceGas AS ppm,
                        DATE_FORMAT(dtMedicao,'%H:%i:%s') as momento_grafico, 
                        fkSensor
                        FROM medicao 
                        WHERE fksensor = ${idAquario} 
                    ORDER BY id DESC LIMIT 1`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    buscarUltimasMedidas,
    buscarMedidasEmTempoReal
}
