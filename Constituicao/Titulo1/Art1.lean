import Constituicao.Basic

/-!
# Título I — Dos Princípios Fundamentais

## Art. 1º

> A República Federativa do Brasil, formada pela união indissolúvel dos
> Estados e Municípios e do Distrito Federal, constitui-se em Estado
> Democrático de Direito e tem como fundamentos:
>
> I – a soberania;
> II – a cidadania;
> III – a dignidade da pessoa humana;
> IV – os valores sociais do trabalho e da livre iniciativa;
> V – o pluralismo político.
>
> Parágrafo único. Todo o poder emana do povo, que o exerce por meio de
> representantes eleitos ou diretamente, nos termos desta Constituição.

Fonte: texto compilado oficial do Planalto.
-/

namespace Constituicao.Titulo1

/-- Art. 1º, I–V: os fundamentos da República. Lista fechada — o texto
    enumera cinco, e a formalização não inventa um sexto. -/
inductive Fundamento where
  | soberania
  | cidadania
  | dignidadeDaPessoaHumana
  | valoresSociaisDoTrabalhoELivreIniciativa
  | pluralismoPolitico
deriving DecidableEq, Repr

/-- Os fundamentos, na ordem dos incisos. -/
def fundamentos : List Fundamento :=
  [.soberania, .cidadania, .dignidadeDaPessoaHumana,
   .valoresSociaisDoTrabalhoELivreIniciativa, .pluralismoPolitico]

theorem cinco_fundamentos : fundamentos.length = 5 := rfl

/-- Nenhum fundamento se repete: os incisos são cinco coisas distintas. -/
theorem fundamentos_sem_repeticao : fundamentos.Nodup := by decide

/-- Art. 1º, caput: os entes cuja união indissolúvel forma a República.
    A União não aparece aqui — ela é o resultado da união, não um dos
    unidos. Essa assimetria é do texto, não nossa. -/
def entesFormadores : List EnteFederativo :=
  [.estado, .municipio, .distritoFederal]

/-- Parágrafo único: as duas vias de exercício do poder pelo povo. -/
inductive ExercicioDoPoder where
  | porRepresentantesEleitos
  | diretamente
deriving DecidableEq, Repr

/-- O titular originário do poder. Não é um ente federativo nem um
    Poder: é o povo, e os dois tipos anteriores só existem por delegação
    dele. Modelar isso como tipo separado é a tese do parágrafo único. -/
inductive OrigemDoPoder where
  | povo
deriving DecidableEq, Repr

theorem todo_poder_emana_do_povo (o : OrigemDoPoder) : o = .povo := by
  cases o
  rfl

end Constituicao.Titulo1
