
var database = require("../database/config");

function listarSensores(idUsina) {

    var instrucaoSql = `
        SELECT * FROM vwSensores
        WHERE idUsina = ${idUsina}
        ORDER BY localInstalacao, idSensor;
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);

    return database.executar(instrucaoSql);
}

module.exports = {
    listarSensores
}
