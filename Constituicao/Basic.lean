/-!
# Ontologia mínima

Vocabulário compartilhado da formalização. Começa pequeno de propósito:
cada conceito novo entra quando um artigo pedir, não antes.
Identificadores sem acento; o texto oficial, com acento, vive nas
docstrings de cada artigo.
-/

namespace Constituicao

/-- Uma pessoa, titular potencial de direitos e deveres.
    O que conta como pessoa para cada dispositivo é decisão de
    modelagem registrada no artigo correspondente, não aqui. -/
structure Pessoa where
  id : Nat
deriving DecidableEq, Repr

/-- Os entes da federação (CF, art. 1º e art. 18). -/
inductive EnteFederativo where
  | uniao
  | estado
  | distritoFederal
  | municipio
deriving DecidableEq, Repr

/-- Os Poderes da União (CF, art. 2º). -/
inductive Poder where
  | legislativo
  | executivo
  | judiciario
deriving DecidableEq, Repr

/-- Modalidades deônticas: o que a norma faz com uma conduta. -/
inductive Modalidade where
  | obrigatorio
  | permitido
  | vedado
  | facultativo
deriving DecidableEq, Repr

/-- Uma norma deôntica sobre uma conduta, parametrizada pelo tipo
    de conduta do artigo que a enuncia. -/
structure Norma (Conduta : Type) where
  modalidade : Modalidade
  conduta : Conduta

/-- Direito como relação: um titular, um sujeito do dever e um
    conteúdo. Direito sem sujeito do dever é slogan, não norma. -/
structure Direito (Conteudo : Type) where
  titular : Pessoa
  sujeitoDoDever : EnteFederativo
  conteudo : Conteudo

end Constituicao
