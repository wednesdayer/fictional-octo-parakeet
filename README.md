# fictional-octo-parakeet

Formalização da **Constituição da República Federativa do Brasil
de 1988 em Lean 4**, dispositivo a dispositivo.

O plano completo está em [`PLANO.md`](PLANO.md).

## Como rodar

```sh
lake build
```

Lean puro, sem Mathlib por enquanto. O juiz é o `lake build` local
antes de cada push: commit que não compila não conta como progresso.

## Fila

- [x] Scaffold: toolchain, ontologia mínima
- [x] Art. 1º — fundamentos da República
- [x] Art. 2º — os três Poderes
- [x] Art. 3º — objetivos fundamentais
- [x] Art. 4º — princípios das relações internacionais (Título I fechado)
- [ ] Art. 5º — direitos e garantias fundamentais (o arco longo)
- [ ] … artigo a artigo até o art. 250, depois o ADCT

Teorema-alvo do repo: art. 60, §4º — as cláusulas pétreas como
invariante sob qualquer sequência de emendas válidas.

## Regras da casa

- Texto oficial (Planalto) nas docstrings, com acento; identificadores
  sem acento.
- Onde o texto é vago, a formalização registra a vagueza como
  parâmetro — não finge precisão.
- `sorry` só com comentário explicando o que falta. Dívida visível.
