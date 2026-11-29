const MODIFICADORES_IGNORAVEIS = new Set([
    'file', 'fatiado', 'fatiada', 'picado', 'picada', 'ralado', 'ralada',
    'desfiado', 'desfiada', 'moido', 'moida', 'triturado', 'triturada',
    'cozido', 'cozida', 'assado', 'assada', 'grelhado', 'grelhada',
    'congelado', 'congelada', 'fresco', 'fresca', 'inteiro', 'inteira',
    'integral', 'desnatado', 'desnatada', 'semidesnatado', 'semidesnatada',
    'vermelho', 'vermelha', 'verde', 'amarelo', 'amarela', 'roxo', 'roxa',
    'branco', 'branca', 'preto', 'preta', 'maduro', 'madura'
])

const CORTES_FRANGO = new Set([
    'peito', 'coxa', 'sobrecoxa', 'asa', 'sassami'
])

const SINONIMOS = new Map([
    ['aipim', 'mandioca'],
    ['macaxeira', 'mandioca'],
    ['mandioquinha', 'batata baroa']
])

const removerAcentos = (valor) => String(valor ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')

const singularizar = (palavra) => {
    if (palavra.length <= 3) return palavra
    if (palavra.endsWith('oes') && palavra.length > 4) return `${palavra.slice(0, -3)}ao`
    if (palavra.endsWith('aes') && palavra.length > 4) return `${palavra.slice(0, -3)}ao`
    if (palavra.endsWith('ais') && palavra.length > 4) return `${palavra.slice(0, -3)}al`
    if (palavra.endsWith('eis') && palavra.length > 4) return `${palavra.slice(0, -3)}el`
    if (palavra.endsWith('ns') && palavra.length > 4) return `${palavra.slice(0, -2)}m`
    if (palavra.endsWith('s') && !palavra.endsWith('ss')) return palavra.slice(0, -1)
    return palavra
}

const normalizarNomeIngrediente = (nome) => {
    if (typeof nome !== 'string') return ''

    let texto = removerAcentos(nome)
        .toLowerCase()
        .replace(/[-_/]/g, ' ')
        .replace(/[^\p{L}\p{N}\s]/gu, ' ')
        .replace(/\s+/g, ' ')
        .trim()

    if (!texto) return ''

    texto = SINONIMOS.get(texto) || texto
    let palavras = texto.split(' ').map(singularizar).filter(Boolean)

    // Retira apenas descritores de preparo, corte e cor conhecidos.
    // Termos de composição, como "de coco", são preservados.
    palavras = palavras.filter(palavra => !MODIFICADORES_IGNORAVEIS.has(palavra))

    // "Filé de frango" e cortes conhecidos são tratados como frango.
    if (palavras.includes('frango')) {
        palavras = palavras.filter(palavra => palavra !== 'de' && !CORTES_FRANGO.has(palavra))
    }

    return palavras.join(' ').trim()
}

const ingredientesCorrespondem = (disponivel, necessario) => {
    const a = normalizarNomeIngrediente(disponivel)
    const b = normalizarNomeIngrediente(necessario)
    return Boolean(a && b && a === b)
}

module.exports = {
    normalizarNomeIngrediente,
    ingredientesCorrespondem
}
