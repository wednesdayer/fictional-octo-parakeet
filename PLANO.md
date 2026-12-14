# Constituição em Lean — plano

Repo: `wednesdayer/fictional-octo-parakeet` (público — é o ponto).
Motivação imediata: commit diário público pro Brasil dos Devs.
Motivação real: a Constituição como artefato formal verificável.
O `AOAP.md` fica: é o manifesto. Isto aqui é a prova de conceito dele —
o artefato (a norma) como fonte da verdade, o resto como consequência.

## A ideia em uma frase

Formalizar a CF/1988 em Lean 4, um dispositivo por dia, em duas camadas:
cobertura total rasa (gerada do texto oficial) + formalização semântica
profunda e seletiva (escrita à mão, com teoremas).

## Fonte

Texto compilado oficial do Planalto:
https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm

Snapshot datado no repo (`corpus/`). Emenda constitucional nova =
commit que atualiza o snapshot e os dispositivos afetados. A Constituição
muda; o repo registra a mudança como diff. Isso já é metade da graça.

Escopo total: 250 artigos do corpo + ADCT (artigos transitórios, que
expiram — formalizar expiração é um problema interessante por si só).

## As duas camadas

### Camada 1 — cobertura (gerada)

Parser (Python) lê o HTML do Planalto e produz `corpus/constituicao.json`:
título → capítulo → seção → artigo → parágrafo → inciso → alínea,
com texto e notas de emenda. Desse JSON, gera-se um `.lean` por artigo
com o texto original em docstring e metadados como definição.

Isso garante: nenhum artigo esquecido, texto fiel à fonte, e a unidade
diária natural — **um artigo por commit**.

### Camada 2 — semântica (à mão)

Onde o projeto vira interessante de verdade. Ontologia mínima:

- `Pessoa`, `Brasileiro` (nato/naturalizado), `EstrangeiroResidente`
- `EnteFederativo`: União, Estados, DF, Municípios
- `Poder`: Legislativo, Executivo, Judiciário
- Modalidades deônticas: `Obrigatorio`, `Permitido`, `Vedado`, `Facultativo`
- `Direito` como relação: titular × sujeito do dever × conteúdo
- `Competencia` (privativa, comum, concorrente) e `Vedacao`

Cada artigo formalizado vira campo de uma estrutura `OrdemConstitucional`
(hipóteses explícitas), não um monte de `axiom` soltos. Motivo: axioma
não se audita; estrutura permite provar teoremas condicionais e até
exibir um modelo trivial pra checar consistência. A Constituição é um
sistema de axiomas — mas a gente trata ela como interface, não como fé.

Teoremas-alvo (os divertidos):

1. Art. 2º: os três Poderes são dois a dois distintos (trivial, mas é o batismo).
2. Art. 5º, caput: igualdade perante a lei como relação de equivalência
   sobre pessoas nas mesmas condições.
3. Art. 60, §4º: cláusulas pétreas como invariante — modelar emenda como
   transição de estado e provar que nenhuma sequência de emendas válidas
   abole forma federativa, voto direto/secreto/universal/periódico,
   separação de Poderes ou direitos individuais. **Esse é o teorema do repo.**
4. Art. 5º, XXXVI: direito adquirido, ato jurídico perfeito e coisa
   julgada como não-retroatividade — lei nova não alcança fato consumado.
5. Competências (arts. 21–24): provar que competência privativa da União
   e competência comum não se contradizem; achar onde o texto é ambíguo
   (o Lean vai apontar cada ambiguidade como um `sorry` envergonhado).

Regra de honestidade: onde o texto é vago ("dignidade", "função social"),
a formalização registra a vagueza como parâmetro/opaco, não finge precisão.
`sorry` só com comentário explicando o que falta — e `sorry` conta como
dívida visível no README.

## Estrutura do repo

```
fictional-octo-parakeet/
├── AOAP.md                  # o ensaio, intacto
├── README.md                # o que é isto, progresso, como rodar
├── PLANO.md                 # este plano
├── lean-toolchain
├── lakefile.toml
├── corpus/
│   └── constituicao.json    # snapshot estruturado do Planalto
├── scripts/
│   └── parse_planalto.py
├── Constituicao/
│   ├── Basic.lean           # ontologia + modalidades deônticas
│   ├── Titulo1/
│   │   ├── Art1.lean        # fundamentos
│   │   ├── Art2.lean        # Poderes
│   │   ├── Art3.lean        # objetivos
│   │   └── Art4.lean        # princípios internacionais
│   ├── Titulo2/
│   │   └── Art5.lean        # o monstro: 78 incisos, um por dia se precisar
│   └── ...
└── .github/workflows/lean.yml   # lake build a cada push
```

Decisões técnicas:

- **Lean 4 puro, sem Mathlib no começo.** Mathlib é pesado, CI lento, e
  lógica deôntica básica não precisa dele. Se um teorema pedir, importa depois.
- **Identificadores em português sem acento** (`Constituicao`, `Vedacao`):
  Lean aceita unicode, mas digitar `§` e `ç` todo dia cansa. Texto original
  nas docstrings, com acento e tudo.
- **CI desde o dia 1**: commit que não compila não conta como progresso
  (conta ponto, mas a gente tem dignidade — art. 1º, III).

## Exemplo do estilo (Art. 1º)

```lean
namespace Constituicao.Titulo1

/-- Art. 1º, I–V: os fundamentos da República. -/
inductive Fundamento where
  | soberania
  | cidadania
  | dignidadeDaPessoaHumana
  | valoresSociaisDoTrabalhoELivreIniciativa
  | pluralismoPolitico
deriving DecidableEq, Repr

def fundamentos : List Fundamento :=
  [.soberania, .cidadania, .dignidadeDaPessoaHumana,
   .valoresSociaisDoTrabalhoELivreIniciativa, .pluralismoPolitico]

theorem cinco_fundamentos : fundamentos.length = 5 := rfl

end Constituicao.Titulo1
```

Pequeno, compila, diz algo verdadeiro. É esse o tamanho do commit diário.

## Ritmo diário (o jogo)

- Unidade: 1 artigo da camada 1 **ou** 1 inciso/teorema da camada 2.
- Fila ordenada no README com checkbox: Título I (4 dias) → Art. 5º
  (caput + incisos em lotes) → resto na ordem do texto.
- A 1 artigo/dia: corpo da Constituição em ~250 dias. Com incisos do
  Art. 5º separados, passa de um ano. **Isso não é defeito, é o streak.**
- O diff do dia é preparado antes (arquivo pronto, compilando no CI);
  o commit sai na branch default do repo público pra contar no mapa.

## Fases

1. **Scaffold** (dia 1): `lean-toolchain`, `lakefile.toml`, CI,
   `Constituicao/Basic.lean` com a ontologia mínima, README com a fila.
2. **Título I** (dias 2–5): arts. 1º–4º na camada 2 direto. São curtos
   e fundacionais — definem o vocabulário de tudo o resto.
3. **Parser + corpus** (um fim de semana): camada 1 gerada pros 250
   artigos de uma vez? Não — gerada, mas **commitada um artigo por dia**.
   O trabalho é do script; o streak é teu.
4. **Art. 5º** (o arco longo): caput semântico primeiro, incisos depois.
5. **Cláusulas pétreas** (quando houver vocabulário): o teorema do repo.
6. **ADCT**: por último. Dispositivo transitório que já expirou vira
   teorema de expiração. Poesia burocrática.

## Riscos / honestidade

- Formalizar direito não é interpretar direito. O repo modela uma
  leitura; divergência jurisprudencial vira issue, não erro de compilação.
- A camada 1 sozinha é só um espelho do texto. O valor está na camada 2
  e nos teoremas. Se o streak virar só espelho, o projeto apodrece —
  alternar: dia de cobertura, dia de semântica, quando der.
- Toolchain local é opcional no começo: o CI do GitHub é o juiz.
  CI basta pra começar.
