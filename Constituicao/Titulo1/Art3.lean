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


end Constituicao.Titulo1
