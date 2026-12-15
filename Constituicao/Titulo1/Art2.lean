import Constituicao.Basic

/-!
# Título I — Dos Princípios Fundamentais

## Art. 2º

> São Poderes da União, independentes e harmônicos entre si, o
> Legislativo, o Executivo e o Judiciário.

Fonte: texto compilado oficial do Planalto.
-/

namespace Constituicao.Titulo1

/-- Art. 2º: os três Poderes, na ordem do texto. -/
def poderes : List Poder :=
  [.legislativo, .executivo, .judiciario]

theorem tres_poderes : poderes.length = 3 := rfl

/-- Nenhum Poder se repete: são três coisas distintas, não um Poder
    com três nomes. A independência do texto começa aqui, na
    distinção — o que ela significa além disso é trabalho dos
    artigos que distribuem as competências. -/
theorem poderes_sem_repeticao : poderes.Nodup := by decide

theorem legislativo_nao_e_executivo :
    Poder.legislativo ≠ Poder.executivo := by decide

theorem executivo_nao_e_judiciario :
    Poder.executivo ≠ Poder.judiciario := by decide

theorem judiciario_nao_e_legislativo :
    Poder.judiciario ≠ Poder.legislativo := by decide

/-- "Independentes e harmônicos entre si": a harmonia é relação
    entre distintos. Um Poder em harmonia consigo mesmo não é o
    que o texto enuncia — a relação só vale entre Poderes
    diferentes. O conteúdo positivo da harmonia (freios,
    contrapesos, competências) fica para os artigos seguintes;
    aqui registra-se a forma. -/
def Harmonicos (a b : Poder) : Prop :=
  a ≠ b

theorem harmonia_exige_distincao {a b : Poder} (h : Harmonicos a b) :
    a ≠ b :=
  h

end Constituicao.Titulo1
