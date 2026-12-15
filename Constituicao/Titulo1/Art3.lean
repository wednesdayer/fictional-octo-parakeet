import Constituicao.Basic

/-!
# Título I — Dos Princípios Fundamentais

## Art. 3º

> Constituem objetivos fundamentais da República Federativa do Brasil:
>
> I – construir uma sociedade livre, justa e solidária;
> II – garantir o desenvolvimento nacional;
> III – erradicar a pobreza e a marginalização e reduzir as
> desigualdades sociais e regionais;
> IV – promover o bem de todos, sem preconceitos de origem, raça,
> sexo, cor, idade e quaisquer outras formas de discriminação.

Fonte: texto compilado oficial do Planalto.
-/

namespace Constituicao.Titulo1

/-- Art. 3º, I–IV: os objetivos fundamentais. Lista fechada de
    quatro — diferente do inciso IV, que é aberto por dentro. -/
inductive ObjetivoFundamental where
  | sociedadeLivreJustaESolidaria
  | desenvolvimentoNacional
  | erradicarPobrezaEMarginalizacao
  | bemDeTodosSemDiscriminacao
deriving DecidableEq, Repr

/-- Os objetivos, na ordem dos incisos. -/
def objetivos : List ObjetivoFundamental :=
  [.sociedadeLivreJustaESolidaria, .desenvolvimentoNacional,
   .erradicarPobrezaEMarginalizacao, .bemDeTodosSemDiscriminacao]

theorem quatro_objetivos : objetivos.length = 4 := rfl

theorem objetivos_sem_repeticao : objetivos.Nodup := by decide

/-- Art. 3º, IV: os fundamentos de discriminação nomeados — e a
    cláusula aberta. `quaisquerOutrasFormas` não é um sexto item
    disfarçado: é o texto admitindo que a lista não fecha. Modelar
    sem esse construtor fingiria uma precisão que o artigo recusa. -/
inductive FundamentoDeDiscriminacao where
  | origem
  | raca
  | sexo
  | cor
  | idade
  | quaisquerOutrasFormas
deriving DecidableEq, Repr

def fundamentosDeDiscriminacao : List FundamentoDeDiscriminacao :=
  [.origem, .raca, .sexo, .cor, .idade, .quaisquerOutrasFormas]

/-- Cinco nomeados, mais a abertura. O teorema conta o que o texto
    nomeia; o que a abertura cobre é decisão de quem aplica. -/
theorem cinco_nomeados_e_a_abertura :
    fundamentosDeDiscriminacao.length = 6 := rfl

end Constituicao.Titulo1
