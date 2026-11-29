const test = require('node:test')
const assert = require('node:assert/strict')

const {
    normalizarNomeIngrediente,
    ingredientesCorrespondem
} = require('../service/ingredienteMatcher')

test('normaliza acentos, pontuação e plural', () => {
    assert.equal(normalizarNomeIngrediente('AÇÚCAR'), 'acucar')
    assert.equal(normalizarNomeIngrediente('Tomates'), 'tomate')
    assert.equal(ingredientesCorrespondem('Açúcar', 'acucar'), true)
    assert.equal(ingredientesCorrespondem('Tomate', 'Tomates'), true)
})

test('reconhece cortes e descritores comuns sem perder o ingrediente principal', () => {
    assert.equal(ingredientesCorrespondem('Frango', 'Filé de frango'), true)
    assert.equal(ingredientesCorrespondem('Frango', 'Peito de frango'), true)
    assert.equal(ingredientesCorrespondem('Pimentão', 'Pimentão vermelho'), true)
    assert.equal(ingredientesCorrespondem('Leite integral', 'Leite'), true)
})

test('não confunde ingredientes com composição diferente', () => {
    assert.equal(ingredientesCorrespondem('Leite', 'Leite de coco'), false)
    assert.equal(ingredientesCorrespondem('Frango', 'Carne bovina'), false)
    assert.equal(ingredientesCorrespondem('Batata', 'Batata-doce'), false)
})

test('reconhece sinônimos alimentares mapeados', () => {
    assert.equal(ingredientesCorrespondem('Mandioca', 'aipim'), true)
    assert.equal(ingredientesCorrespondem('Mandioca', 'macaxeira'), true)
})
