import Constituicao.Basic

/-!
# Título II — Dos Direitos e Garantias Fundamentais

## Capítulo I — Dos Direitos e Deveres Individuais e Coletivos

## Art. 5º

> Todos são iguais perante a lei, sem distinção de qualquer
> natureza, garantindo-se aos brasileiros e aos estrangeiros
> residentes no País a inviolabilidade do direito à vida, à
> liberdade, à igualdade, à segurança e à propriedade, nos termos
> seguintes:

Fonte: texto compilado oficial do Planalto. Os incisos entram
dispositivo a dispositivo, cada um com o seu texto na docstring.
-/

namespace Constituicao.Titulo2

/-- Art. 5º, caput: os direitos cuja inviolabilidade é garantida.
    Lista fechada de cinco, na ordem do texto. O que cada um cobre
    é trabalho dos incisos — aqui registra-se o rol do caput. -/
inductive DireitoInviolavel where
  | vida
  | liberdade
  | igualdade
  | seguranca
  | propriedade
deriving DecidableEq, Repr

def direitosInviolaveis : List DireitoInviolavel :=
  [.vida, .liberdade, .igualdade, .seguranca, .propriedade]


theorem cinco_direitos : direitosInviolaveis.length = 5 := rfl

theorem direitos_sem_repeticao :
    direitosInviolaveis.Nodup := by decide

/-- Art. 5º, caput: a quem a inviolabilidade é garantida —
    brasileiros e estrangeiros residentes no País. O texto não
    diz "todas as pessoas" aqui; a igualdade da primeira frase é
    de "todos", a garantia nomeia dois titulares. A assimetria é
    do texto e fica registrada, não corrigida. -/
inductive TitularArt5 where
  | brasileiro
  | estrangeiroResidente
deriving DecidableEq, Repr

def titularesArt5 : List TitularArt5 :=
  [.brasileiro, .estrangeiroResidente]

theorem dois_titulares : titularesArt5.length = 2 := rfl

end Constituicao.Titulo2
