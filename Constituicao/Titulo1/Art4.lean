import Constituicao.Basic

/-!
# Título I — Dos Princípios Fundamentais

## Art. 4º

> A República Federativa do Brasil rege-se nas suas relações
> internacionais pelos seguintes princípios:
>
> I – independência nacional;
> II – prevalência dos direitos humanos;
> III – autodeterminação dos povos;
> IV – não-intervenção;
> V – igualdade entre os Estados;
> VI – defesa da paz;
> VII – solução pacífica dos conflitos;
> VIII – repúdio ao terrorismo e ao racismo;
> IX – cooperação entre os povos para o progresso da humanidade;
> X – concessão de asilo político.
>
> Parágrafo único. A República Federativa do Brasil buscará a
> integração econômica, política, social e cultural dos povos da
> América Latina, visando à formação de uma comunidade
> latino-americana de nações.

Fonte: texto compilado oficial do Planalto.
-/

namespace Constituicao.Titulo1

/-- Art. 4º, I–X: os princípios das relações internacionais.
    Lista fechada de dez, na ordem do texto. -/
inductive PrincipioInternacional where
  | independenciaNacional
  | prevalenciaDosDireitosHumanos
  | autodeterminacaoDosPovos
  | naoIntervencao
  | igualdadeEntreEstados
  | defesaDaPaz
  | solucaoPacificaDosConflitos
  | repudioAoTerrorismoEAoRacismo
  | cooperacaoEntreOsPovos
  | concessaoDeAsiloPolitico
deriving DecidableEq, Repr

def principiosInternacionais : List PrincipioInternacional :=
  [.independenciaNacional, .prevalenciaDosDireitosHumanos,
   .autodeterminacaoDosPovos, .naoIntervencao,
   .igualdadeEntreEstados, .defesaDaPaz,
   .solucaoPacificaDosConflitos, .repudioAoTerrorismoEAoRacismo,
   .cooperacaoEntreOsPovos, .concessaoDeAsiloPolitico]

theorem dez_principios : principiosInternacionais.length = 10 := rfl

theorem principios_sem_repeticao :
    principiosInternacionais.Nodup := by decide


/-- Parágrafo único: as dimensões da integração buscada. Lista
    fechada de quatro — econômica, política, social e cultural.
    O verbo é "buscará": direção imposta ao Estado, não resultado
    garantido. A formalização registra as dimensões; o quanto de
    integração basta é decisão política, não teorema. -/
inductive DimensaoDaIntegracao where
  | economica
  | politica
  | social
  | cultural
deriving DecidableEq, Repr

def dimensoesDaIntegracao : List DimensaoDaIntegracao :=
  [.economica, .politica, .social, .cultural]

theorem quatro_dimensoes : dimensoesDaIntegracao.length = 4 := rfl

theorem dimensoes_sem_repeticao :
    dimensoesDaIntegracao.Nodup := by decide

/-- Parágrafo único, a meta: "visando à formação de uma comunidade
    latino-americana de nações". Um único destino nomeado — os
    povos são o sujeito da integração, a comunidade de nações é a
    forma visada. -/
inductive MetaDaIntegracao where
  | comunidadeLatinoAmericanaDeNacoes
deriving DecidableEq, Repr

theorem meta_unica (m : MetaDaIntegracao) :
    m = .comunidadeLatinoAmericanaDeNacoes := by
  cases m
  rfl

end Constituicao.Titulo1
