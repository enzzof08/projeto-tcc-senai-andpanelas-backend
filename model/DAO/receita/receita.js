//Import da biblioteca para manipular dados no Banco de dados MySQL
const knex = require('knex')

//import do arquivo de configuração para acesso ao banco de dados
const knexDatabaseConfig = require('../../database_config/knexConfig.js')

//Criar a conexão com o BD Mysql conforme o arquivo de configuração
const knexConection = knex(knexDatabaseConfig.development)

const insertReceita = async function (receita) {
    const video = receita.video ?? ''
    try {
        let sql = `INSERT INTO tbl_receita (
            titulo,
            descricao,
            tempo,
            foto,
            video,
            id_custo,
            id_dificuldade,
            id_porcao,
            id_usuario
        
        ) VALUES (
            '${receita.titulo}',
            '${receita.descricao}',
            '${receita.tempo}',
            '${receita.foto}',
            if('${video}' = '', NULL, '${video}'),
            ${receita.id_custo},
            ${receita.id_dificuldade},
            ${receita.id_porcao},
            ${receita.id_usuario}
        );`

        let result = await knexConection.raw(sql)

        if (result) {
            return result[0].insertId
        } else {
            return false
        }

    } catch (error) {
        console.log(error)
        return false
    }
}


const selectALLReceita = async function () {
    try {
        let sql = 'select * from tbl_receita order by id desc'

        let result = await knexConection.raw(sql)

        if (Array.isArray(result)) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        return false
    }
}

const selectReceitaByID = async function (idReceita) {
    try {
        let sql = `select * from tbl_receita where id = ${idReceita}`

        let result = await knexConection.raw(sql)

        if (Array.isArray(result)) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        return false
    }
}

const selectReceitasPorIngredientes = async function (ingredientes) {
    try {

        // Guarda as receitas encontradas
        let receitasEncontradas = []

        // Percorre os ingredientes recebidos
        for (const ingrediente of ingredientes) {

            // Busca as receitas que possuem este ingrediente
            let sql = `
            SELECT DISTINCT tbl_receita.*
            FROM tbl_receita
            INNER JOIN tbl_ingrediente
                ON tbl_receita.id = tbl_ingrediente.id_receita
            WHERE tbl_ingrediente.nome = '${ingrediente}';
            `

            let result = await knexConection.raw(sql)

            if (Array.isArray(result) && Array.isArray(result[0])) {

                // Receitas encontradas para o ingrediente atual
                let receitas = result[0]

                // Percorre as receitas encontradas
                for (const receita of receitas) {

                    // Verifica se a receita já foi adicionada
                    let jaExiste = receitasEncontradas.some(
                        item => item.id == receita.id
                    )

                    // Adiciona somente se ainda não existir
                    if (!jaExiste) {
                        receitasEncontradas.push(receita)
                    }
                }

            } else {

                return false
            }
        }

        return receitasEncontradas

    } catch (error) {
        console.log(error)
        return false
    }
}

const selectReceitasComIngredientes = async function () {
    try {

        let sql = `
        SELECT tbl_receita.*, tbl_ingrediente.nome AS nome_ingrediente_receita
        FROM tbl_receita
        INNER JOIN tbl_ingrediente
            ON tbl_receita.id = tbl_ingrediente.id_receita
        ORDER BY tbl_receita.id, tbl_ingrediente.id;
        `

        let result = await knexConection.raw(sql)

        if (Array.isArray(result) && Array.isArray(result[0])) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        console.log(error)
        return false
    }
}

const selectReceitasPorIngredientesGeladeira = async function (ingredientes) {
    try {

        // Guarda as receitas encontradas
        let receitasEncontradas = []

        // Percorre os ingredientes recebidos
        for (const ingrediente of ingredientes) {

            // Busca as receitas que possuem este ingrediente
            let sql = `
            SELECT DISTINCT tbl_receita.*
            FROM tbl_receita
            INNER JOIN tbl_ingrediente
                ON tbl_receita.id = tbl_ingrediente.id_receita
            WHERE tbl_ingrediente.nome = '${ingrediente.nome_ingrediente}';
            `

            let result = await knexConection.raw(sql)

            if (Array.isArray(result) && Array.isArray(result[0])) {

                // Receitas encontradas para o ingrediente atual
                let receitas = result[0]

                // Percorre as receitas encontradas
                for (const receita of receitas) {

                    // Verifica se a receita já foi adicionada
                    let jaExiste = receitasEncontradas.some(
                        item => item.id == receita.id
                    )

                    // Adiciona somente se ainda não existir
                    if (!jaExiste) {
                        receitasEncontradas.push(receita)
                    }
                }

            } else {

                return false
            }
        }

        return receitasEncontradas

    } catch (error) {
        console.log(error)
        return false
    }
}

const updateReceita = async function (receita) {
    try {
        let sql = `UPDATE tbl_receita SET
            titulo = '${receita.titulo}',
            descricao = '${receita.descricao}',
            tempo = '${receita.tempo}',
            foto = '${receita.foto}',
            video = '${receita.video}',
            id_custo = ${receita.id_custo},
            id_dificuldade = ${receita.id_dificuldade},
            id_porcao = ${receita.id_porcao}
        WHERE id = ${receita.id};`

        let result = await knexConection.raw(sql)

        if (result)
            return true
        else
            return false

    } catch (error) {
        return false
    }
}

const deleteReceita = async function (idReceita) {
    try {

        let sql = `DELETE FROM tbl_receita WHERE id = ${idReceita}`

        let result = await knexConection.raw(sql)

        if (result) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        console.log(error)
        return false
    }
}

const selectReceitasPorNome = async function (titulo) {
    try {

        let sql = `
            SELECT *
            FROM tbl_receita
            WHERE titulo LIKE '%${titulo}%';
        `

        let result = await knexConection.raw(sql)

        if (Array.isArray(result)) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        console.log(error)
        return false
    }
}

const selectReceitasPorUsuario = async function(idUsuario) {
    try {
        let sql = `SELECT *
        FROM tbl_receita
        WHERE id_usuario = ?
        ORDER BY id DESC;`

        let result = await knexConection.raw(sql, [idUsuario])

        if (Array.isArray(result)) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        console.log(error)
        return false
    }
}

const selectReceitasSalvasUsuario = async function(idUsuario) {
    try {
        let sql = `SELECT
            tbl_receita.*
        FROM tbl_salvo
        INNER JOIN tbl_receita
            ON tbl_receita.id = tbl_salvo.id_receita
        WHERE tbl_salvo.id_usuario = ?
        ORDER BY tbl_salvo.id DESC;`

        let result = await knexConection.raw(sql, [idUsuario])

        if (Array.isArray(result)) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        console.log(error)
        return false
    }
}

const selectReceitasPorCategoria = async function(idCategoria){
    try {
        let sql = `
            SELECT DISTINCT tbl_receita.*
            FROM tbl_receita
                INNER JOIN tbl_receita_categoria
                    ON tbl_receita.id = tbl_receita_categoria.id_receita
            WHERE tbl_receita_categoria.id_categoria = ?
            ORDER BY tbl_receita.id DESC;
        `

        let result = await knexConection.raw(sql, [idCategoria])

        if (Array.isArray(result)) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        console.log(error)
        return false
    }
}

const selectReceitasMaisCurtidasSemana = async function(){
    try {
        let sql = `SELECT
            tbl_receita.*,
            resultado.qtd_curtidas_semana
        FROM tbl_receita

        INNER JOIN (
            SELECT
                id_receita,
                COUNT(*) AS qtd_curtidas_semana
            FROM tbl_curtida
            WHERE date_dia >= DATE_SUB(CURDATE(), INTERVAL 6 DAY)
            AND date_dia <= CURDATE()
            GROUP BY id_receita
        ) AS resultado

        ON tbl_receita.id = resultado.id_receita

        ORDER BY resultado.qtd_curtidas_semana DESC
        LIMIT 3;`

        let result = await knexConection.raw(sql)

        if (Array.isArray(result)) {
            return result[0]
        } else {
            return false
        }

    } catch (error) {
        console.log(error)
        return false
    }
}

module.exports = {
    selectReceitasComIngredientes,
    insertReceita,
    selectALLReceita,
    selectReceitaByID,
    selectReceitasPorIngredientes,
    deleteReceita,
    updateReceita,
    selectReceitasPorIngredientesGeladeira,
    selectReceitasPorNome,
    selectReceitasPorUsuario,
    selectReceitasSalvasUsuario,
    selectReceitasPorCategoria,
    selectReceitasMaisCurtidasSemana
}