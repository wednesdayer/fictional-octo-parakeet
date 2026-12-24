import Constituicao.Basic

/-!
# Título II: Dos Direitos e Garantias Fundamentais

## Capítulo I: Dos Direitos e Deveres Individuais e Coletivos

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
    é trabalho dos incisos. Aqui registra-se o rol do caput. -/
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

/-- Art. 5º, caput: a quem a inviolabilidade é garantida:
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


/-- Art. 5º, caput: "todos são iguais perante a lei, sem distinção
    de qualquer natureza". Modelada como relação de equivalência
    parametrizada: quais condições contam como iguais é a vagueza
    do texto, registrada como parâmetro. A estrutura exige só a
    forma (reflexiva, simétrica, transitiva), não o critério. -/
structure IgualdadePeranteALei where
  iguais : Pessoa → Pessoa → Prop
  reflexiva : ∀ p, iguais p p
  simetrica : ∀ {p q}, iguais p q → iguais q p
  transitiva : ∀ {p q r}, iguais p q → iguais q r → iguais p r

theorem igualdade_reflexiva (e : IgualdadePeranteALei) (p : Pessoa) :
    e.iguais p p :=
  e.reflexiva p

theorem igualdade_simetrica (e : IgualdadePeranteALei)
    {p q : Pessoa} (h : e.iguais p q) : e.iguais q p :=
  e.simetrica h


/-- Art. 5º, I: "homens e mulheres são iguais em direitos e
    obrigações, nos termos desta Constituição". A igualdade é
    entre os dois grupos nomeados, e o conteúdo (quais direitos,
    quais obrigações) vem dos demais dispositivos. Por isso o
    parâmetro, não uma lista inventada aqui. -/
inductive GrupoIncisoI where
  | homens
  | mulheres
deriving DecidableEq, Repr

def MesmosDireitosEObrigacoes
    (direitos : GrupoIncisoI → Prop) : Prop :=
  direitos .homens ↔ direitos .mulheres

theorem igualdade_incisoI_simetrica
    {direitos : GrupoIncisoI → Prop}
    (h : MesmosDireitosEObrigacoes direitos) :
    direitos .mulheres ↔ direitos .homens :=
  h.symm


/-- Art. 5º, II: "ninguém será obrigado a fazer ou deixar de fazer
    alguma coisa senão em virtude de lei". A forma lógica é uma
    implicação: obrigação válida exige lei que a funde. Sem lei,
    a contrapositiva é o conteúdo do inciso. -/
def ObrigacaoFundada (obrigado temLei : Prop) : Prop :=
  obrigado → temLei

theorem sem_lei_ninguem_obrigado
    {obrigado temLei : Prop}
    (h : ObrigacaoFundada obrigado temLei)
    (semLei : ¬ temLei) : ¬ obrigado :=
  fun ho => semLei (h ho)


/-- Art. 5º, III: "ninguém será submetido a tortura nem a
    tratamento desumano ou degradante". Três condutas vedadas,
    sem exceção escrita no inciso. A lista é o rol do texto, e
    a vedação não carrega condição. -/
inductive TratamentoVedado where
  | tortura
  | desumano
  | degradante
deriving DecidableEq, Repr

def tratamentosVedados : List TratamentoVedado :=
  [.tortura, .desumano, .degradante]

theorem tres_tratamentos_vedados :
    tratamentosVedados.length = 3 := rfl

theorem tratamentos_vedados_sem_repeticao :
    tratamentosVedados.Nodup := by decide


/-- Art. 5º, IV: "é livre a manifestação do pensamento, sendo
    vedado o anonimato". Liberdade e limite no mesmo inciso: a
    manifestação é livre, a forma anônima é que não passa. -/
structure ManifestacaoDoPensamento where
  anonima : Bool

def ManifestacaoPermitida (m : ManifestacaoDoPensamento) : Prop :=
  m.anonima = false

theorem manifestacao_anonima_vedada
    (m : ManifestacaoDoPensamento) (h : m.anonima = true) :
    ¬ ManifestacaoPermitida m := by
  intro hp
  rw [ManifestacaoPermitida, h] at hp
  exact Bool.noConfusion hp

theorem manifestacao_identificada_permitida
    (m : ManifestacaoDoPensamento) (h : m.anonima = false) :
    ManifestacaoPermitida m :=
  h


/-- Art. 5º, V: "é assegurado o direito de resposta, proporcional
    ao agravo, além da indenização por dano material, moral ou à
    imagem". Os danos nomeados são três; a proporcionalidade é a
    vagueza do texto, registrada como parâmetro: medir agravo e
    resposta na mesma régua é decisão de quem aplica. -/
inductive DanoIndenizavel where
  | material
  | moral
  | imagem
deriving DecidableEq, Repr

def danosIndenizaveis : List DanoIndenizavel :=
  [.material, .moral, .imagem]

theorem tres_danos : danosIndenizaveis.length = 3 := rfl

structure DireitoDeResposta where
  proporcional : Nat → Nat → Prop
  respostaProporcional :
    ∀ agravo resposta, proporcional agravo resposta →
      proporcional agravo resposta


/-- Art. 5º, VI: "é inviolável a liberdade de consciência e de
    crença, sendo assegurado o livre exercício dos cultos
    religiosos e garantida, na forma da lei, a proteção aos
    locais de culto e a suas liturgias". Quatro objetos, dois
    regimes: inviolabilidade direta para consciência e crença;
    proteção "na forma da lei" para locais e liturgias. -/
inductive ObjetoIncisoVI where
  | consciencia
  | crenca
  | cultoReligioso
  | locaisDeCultoELiturgias
deriving DecidableEq, Repr

def objetosIncisoVI : List ObjetoIncisoVI :=
  [.consciencia, .crenca, .cultoReligioso, .locaisDeCultoELiturgias]

theorem quatro_objetos_incisoVI :
    objetosIncisoVI.length = 4 := rfl

/-- A proteção aos locais de culto depende da forma da lei; a
    inviolabilidade da consciência, não. O parâmetro marca onde
    o texto condiciona e onde não condiciona. -/
def ProtecaoNaFormaDaLei (formaDaLei : Prop) : Prop :=
  formaDaLei


/-- Art. 5º, VII: "é assegurada, nos termos da lei, a prestação
    de assistência religiosa nas entidades civis e militares de
    internação coletiva". Dois tipos de entidade, uma condição:
    os termos da lei. -/
inductive EntidadeDeInternacao where
  | civil
  | militar
deriving DecidableEq, Repr

def entidadesDeInternacao : List EntidadeDeInternacao :=
  [.civil, .militar]

theorem duas_entidades : entidadesDeInternacao.length = 2 := rfl

def AssistenciaReligiosaAssegurada
    (nosTermosDaLei : Prop) : Prop :=
  nosTermosDaLei


/-- Art. 5º, VIII: "ninguém será privado de direitos por motivo
    de crença religiosa ou de convicção filosófica ou política,
    salvo se as invocar para eximir-se de obrigação legal a todos
    imposta e recusar-se a cumprir prestação alternativa, fixada
    em lei". A exceção exige as duas coisas juntas: invocar a
    escusa E recusar a prestação alternativa. Uma só não basta.
    É o conteúdo lógico do "e" do texto. -/
inductive MotivoIncisoVIII where
  | crencaReligiosa
  | conviccaoFilosofica
  | conviccaoPolitica
deriving DecidableEq, Repr

def ExcecaoIncisoVIII
    (invocouEscusa recusouAlternativa : Prop) : Prop :=
  invocouEscusa ∧ recusouAlternativa

theorem sem_recusa_sem_excecao
    {invocouEscusa recusouAlternativa : Prop}
    (h : ¬ recusouAlternativa) :
    ¬ ExcecaoIncisoVIII invocouEscusa recusouAlternativa :=
  fun he => h he.2

theorem sem_escusa_sem_excecao
    {invocouEscusa recusouAlternativa : Prop}
    (h : ¬ invocouEscusa) :
    ¬ ExcecaoIncisoVIII invocouEscusa recusouAlternativa :=
  fun he => h he.1


/-- Art. 5º, IX: "é livre a expressão da atividade intelectual,
    artística, científica e de comunicação, independentemente de
    censura ou licença". Quatro atividades; a liberdade não
    depende de autorização prévia. Censura e licença não são
    condições, são exatamente o que o inciso dispensa. -/
inductive AtividadeDeExpressao where
  | intelectual
  | artistica
  | cientifica
  | comunicacao
deriving DecidableEq, Repr

def atividadesDeExpressao : List AtividadeDeExpressao :=
  [.intelectual, .artistica, .cientifica, .comunicacao]

theorem quatro_atividades :
    atividadesDeExpressao.length = 4 := rfl

theorem expressao_sem_licenca
    (livre : AtividadeDeExpressao → Prop)
    (h : ∀ a, livre a) (a : AtividadeDeExpressao) : livre a :=
  h a


/-- Art. 5º, X: "são invioláveis a intimidade, a vida privada, a
    honra e a imagem das pessoas, assegurado o direito a
    indenização pelo dano material ou moral decorrente de sua
    violação". Quatro bens invioláveis; a indenização cobre dano
    material ou moral. Note que aqui a imagem é bem protegido,
    não tipo de dano, ao contrário do inciso V. -/
inductive BemInviolavelIncisoX where
  | intimidade
  | vidaPrivada
  | honra
  | imagem
deriving DecidableEq, Repr

def bensInviolaveisIncisoX : List BemInviolavelIncisoX :=
  [.intimidade, .vidaPrivada, .honra, .imagem]

theorem quatro_bens : bensInviolaveisIncisoX.length = 4 := rfl

theorem bens_sem_repeticao :
    bensInviolaveisIncisoX.Nodup := by decide

/-- Violação de bem do inciso X gera direito a indenização por
    dano material ou moral: dois dos três danos do inciso V. -/
def DanosDoIncisoX : List DanoIndenizavel :=
  [.material, .moral]

theorem dois_danos_incisoX : DanosDoIncisoX.length = 2 := rfl


/-- Art. 5º, XI: "a casa é asilo inviolável do indivíduo, ninguém
    nela podendo penetrar sem consentimento do morador, salvo em
    caso de flagrante delito ou desastre, ou para prestar socorro,
    ou, durante o dia, por determinação judicial". O consentimento
    é a via ordinária; as exceções são quatro e fechadas, e a
    última carrega condição própria, o dia, modelada a seguir. -/
inductive ExcecaoIncisoXI where
  | flagranteDelito
  | desastre
  | prestarSocorro
  | determinacaoJudicial
deriving DecidableEq, Repr

def excecoesIncisoXI : List ExcecaoIncisoXI :=
  [.flagranteDelito, .desastre, .prestarSocorro,
   .determinacaoJudicial]

theorem quatro_excecoes_incisoXI :
    excecoesIncisoXI.length = 4 := rfl

theorem excecoes_incisoXI_sem_repeticao :
    excecoesIncisoXI.Nodup := by decide


/-- O ingresso na casa exige consentimento do morador ou uma das
    exceções do inciso XI; a determinação judicial, sozinha, não
    basta. O texto a condiciona ao dia. As demais exceções não
    carregam essa condição: flagrante, desastre e socorro não
    esperam o amanhecer. -/
def IngressoPermitidoIncisoXI
    (consentimento flagranteDelito desastre socorro : Prop)
    (determinacaoJudicial duranteODia : Prop) : Prop :=
  consentimento ∨ flagranteDelito ∨ desastre ∨ socorro ∨
    (determinacaoJudicial ∧ duranteODia)

theorem ingresso_com_consentimento
    {consentimento flagranteDelito desastre socorro
     determinacaoJudicial duranteODia : Prop}
    (h : consentimento) :
    IngressoPermitidoIncisoXI consentimento flagranteDelito
      desastre socorro determinacaoJudicial duranteODia :=
  Or.inl h

theorem ingresso_judicial_durante_o_dia
    {consentimento flagranteDelito desastre socorro
     determinacaoJudicial duranteODia : Prop}
    (hordem : determinacaoJudicial) (hdia : duranteODia) :
    IngressoPermitidoIncisoXI consentimento flagranteDelito
      desastre socorro determinacaoJudicial duranteODia :=
  Or.inr (Or.inr (Or.inr (Or.inr ⟨hordem, hdia⟩)))

theorem determinacao_judicial_fora_do_dia_nao_basta
    {consentimento flagranteDelito desastre socorro
     determinacaoJudicial duranteODia : Prop}
    (hconsentimento : ¬ consentimento)
    (hflagrante : ¬ flagranteDelito)
    (hdesastre : ¬ desastre)
    (hsocorro : ¬ socorro)
    (hnoite : ¬ duranteODia) :
    ¬ IngressoPermitidoIncisoXI consentimento flagranteDelito
      desastre socorro determinacaoJudicial duranteODia := by
  intro hp
  rcases hp with h | h | h | h | h
  · exact hconsentimento h
  · exact hflagrante h
  · exact hdesastre h
  · exact hsocorro h
  · exact hnoite h.2


/-- Art. 5º, XII: "é inviolável o sigilo da correspondência e das
    comunicações telegráficas, de dados e das comunicações
    telefônicas, salvo, no último caso, por ordem judicial, nas
    hipóteses e na forma que a lei estabelecer para fins de
    investigação criminal ou instrução processual penal".
    Quatro sigilos; a exceção é só do último: o "no último caso"
    do texto é a assimetria que este passo registra. -/
inductive SigiloIncisoXII where
  | correspondencia
  | comunicacoesTelegraficas
  | dados
  | comunicacoesTelefonicas
deriving DecidableEq, Repr

def sigilosIncisoXII : List SigiloIncisoXII :=
  [.correspondencia, .comunicacoesTelegraficas, .dados,
   .comunicacoesTelefonicas]

theorem quatro_sigilos : sigilosIncisoXII.length = 4 := rfl

theorem sigilos_sem_repeticao :
    sigilosIncisoXII.Nodup := by decide

/-- Só o sigilo telefônico admite a exceção judicial do inciso;
    os outros três não têm "salvo" escrito. -/
def AdmiteExcecaoIncisoXII (s : SigiloIncisoXII) : Prop :=
  s = .comunicacoesTelefonicas

theorem telefonica_admite_excecao :
    AdmiteExcecaoIncisoXII .comunicacoesTelefonicas := rfl

theorem correspondencia_sem_excecao :
    ¬ AdmiteExcecaoIncisoXII .correspondencia := by
  simp [AdmiteExcecaoIncisoXII]

theorem dados_sem_excecao :
    ¬ AdmiteExcecaoIncisoXII .dados := by
  simp [AdmiteExcecaoIncisoXII]


/-- A quebra do sigilo telefônico exige três coisas juntas: ordem
    judicial, as hipóteses e a forma que a lei estabelecer, e uma
    das duas finalidades penais nomeadas. Quais hipóteses e qual
    forma são da lei ordinária, registradas como parâmetro, sem precisão fingida. -/
def QuebraDeSigiloTelefonico
    (ordemJudicial hipotesesEFormaDaLei : Prop)
    (investigacaoCriminal instrucaoProcessualPenal : Prop) : Prop :=
  ordemJudicial ∧ hipotesesEFormaDaLei ∧
    (investigacaoCriminal ∨ instrucaoProcessualPenal)

theorem sem_ordem_judicial_sem_quebra
    {ordemJudicial hipotesesEFormaDaLei
     investigacaoCriminal instrucaoProcessualPenal : Prop}
    (h : ¬ ordemJudicial) :
    ¬ QuebraDeSigiloTelefonico ordemJudicial
      hipotesesEFormaDaLei investigacaoCriminal
      instrucaoProcessualPenal :=
  fun hq => h hq.1

theorem sem_finalidade_penal_sem_quebra
    {ordemJudicial hipotesesEFormaDaLei
     investigacaoCriminal instrucaoProcessualPenal : Prop}
    (hinvestigacao : ¬ investigacaoCriminal)
    (hinstrucao : ¬ instrucaoProcessualPenal) :
    ¬ QuebraDeSigiloTelefonico ordemJudicial
      hipotesesEFormaDaLei investigacaoCriminal
      instrucaoProcessualPenal := by
  intro hq
  rcases hq.2.2 with h | h
  · exact hinvestigacao h
  · exact hinstrucao h


/-- Art. 5º, XIII: "é livre o exercício de qualquer trabalho,
    ofício ou profissão, atendidas as qualificações profissionais
    que a lei estabelecer". Três atividades nomeadas e uma
    condição: as qualificações que a lei estabelecer. Quais são
    elas, para cada profissão, é da lei ordinária. O parâmetro
    marca o lugar da vagueza sem preenchê-la. -/
inductive AtividadeProfissional where
  | trabalho
  | oficio
  | profissao
deriving DecidableEq, Repr

def atividadesProfissionais : List AtividadeProfissional :=
  [.trabalho, .oficio, .profissao]

theorem tres_atividades_profissionais :
    atividadesProfissionais.length = 3 := rfl

def ExercicioPermitidoIncisoXIII
    (qualificacoesAtendidas : Prop) : Prop :=
  qualificacoesAtendidas

theorem exercicio_atendidas_as_qualificacoes
    {qualificacoesAtendidas : Prop}
    (h : qualificacoesAtendidas) :
    ExercicioPermitidoIncisoXIII qualificacoesAtendidas :=
  h

theorem sem_qualificacao_exigida_sem_exercicio
    {qualificacoesAtendidas : Prop}
    (h : ¬ qualificacoesAtendidas) :
    ¬ ExercicioPermitidoIncisoXIII qualificacoesAtendidas :=
  h


/-- Art. 5º, XIV: "é assegurado a todos o acesso à informação e
    resguardado o sigilo da fonte, quando necessário ao exercício
    profissional". Duas garantias, regimes distintos: o acesso é
    assegurado a todos, sem condição escrita; o sigilo da fonte
    é resguardado quando necessário ao exercício profissional.
    A condição é do texto e fica no modelo. -/
inductive GarantiaIncisoXIV where
  | acessoAInformacao
  | sigiloDaFonte
deriving DecidableEq, Repr

def garantiasIncisoXIV : List GarantiaIncisoXIV :=
  [.acessoAInformacao, .sigiloDaFonte]

theorem duas_garantias_incisoXIV :
    garantiasIncisoXIV.length = 2 := rfl

def SigiloDaFonteResguardado
    (necessarioAoExercicioProfissional : Prop) : Prop :=
  necessarioAoExercicioProfissional

theorem sigilo_resguardado_quando_necessario
    {necessarioAoExercicioProfissional : Prop}
    (h : necessarioAoExercicioProfissional) :
    SigiloDaFonteResguardado
      necessarioAoExercicioProfissional :=
  h


/-- Art. 5º, XV: "é livre a locomoção no território nacional em
    tempo de paz, podendo qualquer pessoa, nos termos da lei,
    nele entrar, permanecer ou dele sair com seus bens". Três
    movimentos nomeados (entrar, permanecer, sair, com os bens),
    e duas condições escritas: tempo de paz e os termos da lei. -/
inductive MovimentoIncisoXV where
  | entrar
  | permanecer
  | sair
deriving DecidableEq, Repr

def movimentosIncisoXV : List MovimentoIncisoXV :=
  [.entrar, .permanecer, .sair]

theorem tres_movimentos : movimentosIncisoXV.length = 3 := rfl

theorem movimentos_sem_repeticao :
    movimentosIncisoXV.Nodup := by decide

def LocomocaoLivreIncisoXV
    (tempoDePaz nosTermosDaLei : Prop) : Prop :=
  tempoDePaz ∧ nosTermosDaLei

theorem locomocao_em_paz_nos_termos_da_lei
    {tempoDePaz nosTermosDaLei : Prop}
    (hpaz : tempoDePaz) (hlei : nosTermosDaLei) :
    LocomocaoLivreIncisoXV tempoDePaz nosTermosDaLei :=
  ⟨hpaz, hlei⟩

theorem fora_do_tempo_de_paz_o_inciso_nao_garante
    {tempoDePaz nosTermosDaLei : Prop}
    (h : ¬ tempoDePaz) :
    ¬ LocomocaoLivreIncisoXV tempoDePaz nosTermosDaLei :=
  fun hl => h hl.1


/-- Art. 5º, XVI: "todos podem reunir-se pacificamente, sem
    armas, em locais abertos ao público, independentemente de
    autorização, desde que não frustrem outra reunião
    anteriormente convocada para o mesmo local, sendo apenas
    exigido prévio aviso à autoridade competente". Cinco
    condições escritas, e autorização não é uma delas: o
    "independentemente" e o "apenas" do texto fazem esse
    trabalho. -/
def ReuniaoPermitidaIncisoXVI
    (pacifica semArmas localAbertoAoPublico
     naoFrustraOutraAnterior avisoPrevio : Prop) : Prop :=
  pacifica ∧ semArmas ∧ localAbertoAoPublico ∧
    naoFrustraOutraAnterior ∧ avisoPrevio

theorem reuniao_independe_de_autorizacao
    {pacifica semArmas localAbertoAoPublico
     naoFrustraOutraAnterior avisoPrevio : Prop}
    (_autorizacao : Prop)
    (h : ReuniaoPermitidaIncisoXVI pacifica semArmas
      localAbertoAoPublico naoFrustraOutraAnterior avisoPrevio) :
    ReuniaoPermitidaIncisoXVI pacifica semArmas
      localAbertoAoPublico naoFrustraOutraAnterior avisoPrevio :=
  h

theorem sem_aviso_previo_sem_reuniao
    {pacifica semArmas localAbertoAoPublico
     naoFrustraOutraAnterior avisoPrevio : Prop}
    (h : ¬ avisoPrevio) :
    ¬ ReuniaoPermitidaIncisoXVI pacifica semArmas
      localAbertoAoPublico naoFrustraOutraAnterior avisoPrevio :=
  fun hr => h hr.2.2.2.2

theorem reuniao_armada_fora_do_inciso
    {pacifica semArmas localAbertoAoPublico
     naoFrustraOutraAnterior avisoPrevio : Prop}
    (h : ¬ semArmas) :
    ¬ ReuniaoPermitidaIncisoXVI pacifica semArmas
      localAbertoAoPublico naoFrustraOutraAnterior avisoPrevio :=
  fun hr => h hr.2.1


/-- Art. 5º, XVII: "é plena a liberdade de associação para fins
    lícitos, vedada a de caráter paramilitar". A liberdade é
    plena dentro de um limite duplo: fins lícitos e nada de
    caráter paramilitar. O que conta como fim lícito é vagueza
    do texto, registrada como parâmetro. -/
def AssociacaoPermitidaIncisoXVII
    (finsLicitos caraterParamilitar : Prop) : Prop :=
  finsLicitos ∧ ¬ caraterParamilitar

theorem liberdade_plena_para_fins_licitos
    {finsLicitos caraterParamilitar : Prop}
    (hfins : finsLicitos) (hnaoParamilitar : ¬ caraterParamilitar) :
    AssociacaoPermitidaIncisoXVII finsLicitos
      caraterParamilitar :=
  ⟨hfins, hnaoParamilitar⟩

theorem associacao_paramilitar_vedada
    {finsLicitos caraterParamilitar : Prop}
    (h : caraterParamilitar) :
    ¬ AssociacaoPermitidaIncisoXVII finsLicitos
      caraterParamilitar :=
  fun ha => ha.2 h

theorem fins_ilicitos_fora_do_inciso
    {finsLicitos caraterParamilitar : Prop}
    (h : ¬ finsLicitos) :
    ¬ AssociacaoPermitidaIncisoXVII finsLicitos
      caraterParamilitar :=
  fun ha => h ha.1


/-- Art. 5º, XVIII: "a criação de associações e, na forma da
    lei, a de cooperativas independem de autorização, sendo
    vedada a interferência estatal em seu funcionamento". O
    "na forma da lei" qualifica as cooperativas, não as
    associações. A assimetria gramatical do texto vira a
    diferença entre os dois casos do modelo. E, criadas,
    interferência estatal no funcionamento é vedada. -/
inductive CriacaoIncisoXVIII where
  | associacao
  | cooperativa
deriving DecidableEq, Repr

def criacoesIncisoXVIII : List CriacaoIncisoXVIII :=
  [.associacao, .cooperativa]

theorem duas_criacoes : criacoesIncisoXVIII.length = 2 := rfl

def CriacaoPermitidaIncisoXVIII
    (c : CriacaoIncisoXVIII) (naFormaDaLei : Prop) : Prop :=
  match c with
  | .associacao => True
  | .cooperativa => naFormaDaLei

theorem associacao_independe_de_autorizacao
    (naFormaDaLei : Prop) :
    CriacaoPermitidaIncisoXVIII .associacao naFormaDaLei :=
  trivial

theorem cooperativa_na_forma_da_lei
    {naFormaDaLei : Prop} (h : naFormaDaLei) :
    CriacaoPermitidaIncisoXVIII .cooperativa naFormaDaLei :=
  h

/-- Vedada a interferência estatal no funcionamento: a vedação
    não carrega condição escrita no inciso. -/
def InterferenciaEstatalVedada (interferencia : Prop) : Prop :=
  ¬ interferencia

theorem interferencia_estatal_nao_passa
    {interferencia : Prop} (h : interferencia) :
    ¬ InterferenciaEstatalVedada interferencia :=
  fun hv => hv h


/-- Art. 5º, XIX: "as associações só poderão ser compulsoriamente
    dissolvidas ou ter suas atividades suspensas por decisão
    judicial, exigindo-se, no primeiro caso, o trânsito em
    julgado". Duas medidas nomeadas. O trânsito em julgado é
    exigência só da primeira, e o passo seguinte registra isso. -/
inductive MedidaCompulsoriaIncisoXIX where
  | dissolucao
  | suspensaoDasAtividades
deriving DecidableEq, Repr

def medidasCompulsoriasIncisoXIX :
    List MedidaCompulsoriaIncisoXIX :=
  [.dissolucao, .suspensaoDasAtividades]

theorem duas_medidas_compulsorias :
    medidasCompulsoriasIncisoXIX.length = 2 := rfl

theorem medidas_compulsorias_sem_repeticao :
    medidasCompulsoriasIncisoXIX.Nodup := by decide


/-- A decisão judicial é exigência das duas medidas do inciso XIX.
    O trânsito em julgado entra só na dissolução, porque o texto
    diz "no primeiro caso". Suspensão com decisão judicial passa
    sem trânsito. Dissolução sem trânsito fica fora. -/
def MedidaPermitidaIncisoXIX (m : MedidaCompulsoriaIncisoXIX)
    (decisaoJudicial transitoEmJulgado : Prop) : Prop :=
  match m with
  | .dissolucao => decisaoJudicial ∧ transitoEmJulgado
  | .suspensaoDasAtividades => decisaoJudicial

theorem dissolucao_exige_transito_em_julgado
    {decisaoJudicial transitoEmJulgado : Prop}
    (h : MedidaPermitidaIncisoXIX .dissolucao decisaoJudicial
      transitoEmJulgado) :
    transitoEmJulgado :=
  h.2

theorem suspensao_exige_decisao_judicial
    {decisaoJudicial transitoEmJulgado : Prop}
    (h : MedidaPermitidaIncisoXIX .suspensaoDasAtividades
      decisaoJudicial transitoEmJulgado) :
    decisaoJudicial :=
  h

theorem sem_decisao_judicial_sem_medida
    {decisaoJudicial transitoEmJulgado : Prop}
    (h : ¬ decisaoJudicial) (m : MedidaCompulsoriaIncisoXIX) :
    ¬ MedidaPermitidaIncisoXIX m decisaoJudicial
      transitoEmJulgado := by
  cases m <;> simp [MedidaPermitidaIncisoXIX, h]


/-- Art. 5º, XX: "ninguém poderá ser compelido a associar-se ou a
    permanecer associado". Duas condutas protegidas, entrar e
    ficar. A vedação cobre as duas sem condição escrita. -/
inductive CondutaProtegidaIncisoXX where
  | associarSe
  | permanecerAssociado
deriving DecidableEq, Repr

def condutasProtegidasIncisoXX :
    List CondutaProtegidaIncisoXX :=
  [.associarSe, .permanecerAssociado]

theorem duas_condutas_protegidas :
    condutasProtegidasIncisoXX.length = 2 := rfl

def CompulsaoVedadaIncisoXX
    (compelido : CondutaProtegidaIncisoXX → Prop) : Prop :=
  ∀ c, ¬ compelido c

theorem ninguem_compelido_a_associar_se
    {compelido : CondutaProtegidaIncisoXX → Prop}
    (h : CompulsaoVedadaIncisoXX compelido) :
    ¬ compelido .associarSe :=
  h .associarSe

theorem ninguem_compelido_a_permanecer_associado
    {compelido : CondutaProtegidaIncisoXX → Prop}
    (h : CompulsaoVedadaIncisoXX compelido) :
    ¬ compelido .permanecerAssociado :=
  h .permanecerAssociado


/-- Art. 5º, XXI: "as entidades associativas, quando expressamente
    autorizadas, têm legitimidade para representar seus filiados
    judicial ou extrajudicialmente". Duas vias de representação e
    uma condição, a autorização expressa. Autorização tácita o
    texto não menciona, então o modelo pede a expressa. -/
inductive ViaRepresentacaoIncisoXXI where
  | judicial
  | extrajudicial
deriving DecidableEq, Repr

def viasRepresentacaoIncisoXXI :
    List ViaRepresentacaoIncisoXXI :=
  [.judicial, .extrajudicial]

theorem duas_vias_de_representacao :
    viasRepresentacaoIncisoXXI.length = 2 := rfl

def LegitimidadeIncisoXXI (autorizacaoExpressa : Prop) : Prop :=
  autorizacaoExpressa

theorem legitimidade_com_autorizacao_expressa
    {autorizacaoExpressa : Prop} (h : autorizacaoExpressa) :
    LegitimidadeIncisoXXI autorizacaoExpressa :=
  h

theorem sem_autorizacao_expressa_sem_legitimidade
    {autorizacaoExpressa : Prop} (h : ¬ autorizacaoExpressa) :
    ¬ LegitimidadeIncisoXXI autorizacaoExpressa :=
  h


/-- Art. 5º, XXII: "é garantido o direito de propriedade". O inciso
    é curto e sem condição escrita. A propriedade já aparece no
    rol de direitos invioláveis do caput. Aqui a garantia ganha
    nome próprio, para os incisos seguintes falarem dela. -/
theorem propriedade_entre_os_inviolaveis :
    DireitoInviolavel.propriedade ∈ direitosInviolaveis := by
  decide

def DireitoDePropriedadeGarantido
    (direitoDePropriedade : Prop) : Prop :=
  direitoDePropriedade

theorem garantia_de_propriedade_sem_condicao_escrita
    {direitoDePropriedade : Prop} (h : direitoDePropriedade) :
    DireitoDePropriedadeGarantido direitoDePropriedade :=
  h


/-- Art. 5º, XXIII: "a propriedade atenderá a sua função social".
    O que conta como função social o texto não define. A vagueza
    fica como parâmetro, para a lei e o caso concreto preencherem.
    Garantia do inciso XXII e função social deste inciso andam
    juntas no modelo, como andam juntas no texto. -/
def PropriedadeConformeIncisoXXIII (funcaoSocial : Prop) : Prop :=
  funcaoSocial

theorem propriedade_que_atende_a_funcao_social
    {funcaoSocial : Prop} (h : funcaoSocial) :
    PropriedadeConformeIncisoXXIII funcaoSocial :=
  h

theorem sem_funcao_social_fora_do_inciso
    {funcaoSocial : Prop} (h : ¬ funcaoSocial) :
    ¬ PropriedadeConformeIncisoXXIII funcaoSocial :=
  h

theorem garantia_e_funcao_social
    {direitoDePropriedade funcaoSocial : Prop}
    (hdireito : direitoDePropriedade) (hfuncao : funcaoSocial) :
    DireitoDePropriedadeGarantido direitoDePropriedade ∧
      PropriedadeConformeIncisoXXIII funcaoSocial :=
  ⟨hdireito, hfuncao⟩


/-- Art. 5º, XXIV: "a lei estabelecerá o procedimento para
    desapropriação por necessidade ou utilidade pública, ou por
    interesse social, mediante justa e prévia indenização em
    dinheiro, ressalvados os casos previstos nesta Constituição".
    Três motivos nomeados. Necessidade e utilidade levam o
    "pública" grudado, interesse leva "social". -/
inductive MotivoDesapropriacaoIncisoXXIV where
  | necessidadePublica
  | utilidadePublica
  | interesseSocial
deriving DecidableEq, Repr

def motivosDesapropriacaoIncisoXXIV :
    List MotivoDesapropriacaoIncisoXXIV :=
  [.necessidadePublica, .utilidadePublica, .interesseSocial]

theorem tres_motivos_de_desapropriacao :
    motivosDesapropriacaoIncisoXXIV.length = 3 := rfl

theorem motivos_de_desapropriacao_sem_repeticao :
    motivosDesapropriacaoIncisoXXIV.Nodup := by decide


/-- A desapropriação do inciso XXIV pede procedimento previsto em
    lei e indenização com três qualidades juntas, justa, prévia e
    em dinheiro. Os casos ressalvados pela própria Constituição
    escapam da indenização nesses termos. O procedimento em lei
    o texto não ressalva. -/
def DesapropriacaoConformeIncisoXXIV
    (procedimentoDaLei justa previa emDinheiro
     casoRessalvado : Prop) : Prop :=
  procedimentoDaLei ∧
    (casoRessalvado ∨ (justa ∧ previa ∧ emDinheiro))

theorem sem_procedimento_da_lei_sem_desapropriacao
    {procedimentoDaLei justa previa emDinheiro
     casoRessalvado : Prop}
    (h : ¬ procedimentoDaLei) :
    ¬ DesapropriacaoConformeIncisoXXIV procedimentoDaLei justa
      previa emDinheiro casoRessalvado :=
  fun hd => h hd.1

theorem fora_da_ressalva_indenizacao_e_previa
    {procedimentoDaLei justa previa emDinheiro
     casoRessalvado : Prop}
    (hressalva : ¬ casoRessalvado)
    (h : DesapropriacaoConformeIncisoXXIV procedimentoDaLei justa
      previa emDinheiro casoRessalvado) :
    previa := by
  rcases h.2 with hr | hi
  · exact absurd hr hressalva
  · exact hi.2.1


/-- Art. 5º, XXV: "no caso de iminente perigo público, a autoridade
    competente poderá usar de propriedade particular, assegurada
    ao proprietário indenização ulterior, se houver dano". O uso
    pede duas coisas juntas, o perigo iminente e a autoridade
    competente. Perigo comum ou autoridade qualquer ficam fora. -/
def UsoPermitidoIncisoXXV
    (iminentePerigoPublico autoridadeCompetente : Prop) : Prop :=
  iminentePerigoPublico ∧ autoridadeCompetente

theorem uso_em_perigo_iminente_pela_autoridade_competente
    {iminentePerigoPublico autoridadeCompetente : Prop}
    (hperigo : iminentePerigoPublico)
    (hautoridade : autoridadeCompetente) :
    UsoPermitidoIncisoXXV iminentePerigoPublico
      autoridadeCompetente :=
  ⟨hperigo, hautoridade⟩

theorem sem_perigo_iminente_sem_uso
    {iminentePerigoPublico autoridadeCompetente : Prop}
    (h : ¬ iminentePerigoPublico) :
    ¬ UsoPermitidoIncisoXXV iminentePerigoPublico
      autoridadeCompetente :=
  fun hu => h hu.1


/-- No inciso XXV a indenização vem depois do uso e só se houver
    dano. O contraste com o inciso XXIV é do texto: lá a
    indenização é prévia, aqui é ulterior. Sem dano, o inciso
    não assegura indenização nenhuma. -/
def IndenizacaoIncisoXXV
    (dano indenizacaoUlterior : Prop) : Prop :=
  dano → indenizacaoUlterior

theorem com_dano_indenizacao_ulterior
    {dano indenizacaoUlterior : Prop}
    (h : IndenizacaoIncisoXXV dano indenizacaoUlterior)
    (hdano : dano) :
    indenizacaoUlterior :=
  h hdano

theorem sem_dano_o_inciso_nao_exige_indenizacao
    {dano indenizacaoUlterior : Prop}
    (h : ¬ dano) :
    IndenizacaoIncisoXXV dano indenizacaoUlterior :=
  fun hdano => absurd hdano h


/-- Art. 5º, XXVI: "a pequena propriedade rural, assim definida em
    lei, desde que trabalhada pela família, não será objeto de
    penhora para pagamento de débitos decorrentes de sua
    atividade produtiva, dispondo a lei sobre os meios de
    financiar o seu desenvolvimento". Duas condições definem a
    propriedade protegida. O tamanho do "pequena" é da lei. -/
def PequenaPropriedadeRuralIncisoXXVI
    (definidaEmLei trabalhadaPelaFamilia : Prop) : Prop :=
  definidaEmLei ∧ trabalhadaPelaFamilia

theorem pequena_propriedade_trabalhada_pela_familia
    {definidaEmLei trabalhadaPelaFamilia : Prop}
    (hlei : definidaEmLei) (hfamilia : trabalhadaPelaFamilia) :
    PequenaPropriedadeRuralIncisoXXVI definidaEmLei
      trabalhadaPelaFamilia :=
  ⟨hlei, hfamilia⟩

theorem sem_trabalho_da_familia_sem_protecao_do_inciso
    {definidaEmLei trabalhadaPelaFamilia : Prop}
    (h : ¬ trabalhadaPelaFamilia) :
    ¬ PequenaPropriedadeRuralIncisoXXVI definidaEmLei
      trabalhadaPelaFamilia :=
  fun hp => h hp.2


/-- A proteção do inciso XXVI mira um débito específico, o que
    decorre da atividade produtiva da propriedade. Débito de
    outra origem o texto não alcança. A segunda metade do inciso
    manda a lei dispor sobre os meios de financiar o
    desenvolvimento. Quais meios são da lei ordinária. -/
def PenhoraVedadaIncisoXXVI
    (pequenaPropriedade debitoDaAtividadeProdutiva
     penhora : Prop) : Prop :=
  pequenaPropriedade → debitoDaAtividadeProdutiva → ¬ penhora

theorem penhora_vedada_para_debito_da_atividade
    {pequenaPropriedade debitoDaAtividadeProdutiva
     penhora : Prop}
    (h : PenhoraVedadaIncisoXXVI pequenaPropriedade
      debitoDaAtividadeProdutiva penhora)
    (hpropriedade : pequenaPropriedade)
    (hdebito : debitoDaAtividadeProdutiva) :
    ¬ penhora :=
  h hpropriedade hdebito

def FinanciamentoIncisoXXVI
    (meiosPrevistosEmLei : Prop) : Prop :=
  meiosPrevistosEmLei

theorem financiamento_nos_meios_da_lei
    {meiosPrevistosEmLei : Prop} (h : meiosPrevistosEmLei) :
    FinanciamentoIncisoXXVI meiosPrevistosEmLei :=
  h


/-- Art. 5º, XXVII: "aos autores pertence o direito exclusivo de
    utilização, publicação ou reprodução de suas obras,
    transmissível aos herdeiros pelo tempo que a lei fixar".
    Três usos nomeados sob o direito exclusivo. A transmissão
    aos herdeiros tem prazo, e o passo seguinte cuida dele. -/
inductive UsoDeObraIncisoXXVII where
  | utilizacao
  | publicacao
  | reproducao
deriving DecidableEq, Repr

def usosDeObraIncisoXXVII : List UsoDeObraIncisoXXVII :=
  [.utilizacao, .publicacao, .reproducao]

theorem tres_usos_da_obra :
    usosDeObraIncisoXXVII.length = 3 := rfl

theorem usos_da_obra_sem_repeticao :
    usosDeObraIncisoXXVII.Nodup := by decide


/-- O direito do inciso XXVII passa aos herdeiros, mas com relógio.
    O tempo é o que a lei fixar, então o prazo entra como número
    dado de fora. Dentro do prazo o direito transmitido vale.
    Passado o prazo, o modelo registra o fim sem inventar o
    número de anos. -/
def DireitoTransmitidoIncisoXXVII
    (tempoFixadoEmLei anosDecorridos : Nat) : Prop :=
  anosDecorridos ≤ tempoFixadoEmLei

theorem transmissao_vale_dentro_do_tempo_da_lei
    (tempoFixadoEmLei : Nat) :
    DireitoTransmitidoIncisoXXVII tempoFixadoEmLei
      tempoFixadoEmLei :=
  Nat.le_refl tempoFixadoEmLei

theorem transmissao_acaba_depois_do_tempo_da_lei
    (tempoFixadoEmLei : Nat) :
    ¬ DireitoTransmitidoIncisoXXVII tempoFixadoEmLei
      (tempoFixadoEmLei + 1) :=
  Nat.not_succ_le_self tempoFixadoEmLei


/-- Art. 5º, XXVIII: "são assegurados, nos termos da lei: a) a
    proteção às participações individuais em obras coletivas e à
    reprodução da imagem e voz humanas, inclusive nas atividades
    desportivas". O caput remete aos termos da lei. A alínea a
    protege duas coisas, e o "inclusive" estende a proteção da
    imagem e da voz às atividades desportivas. -/
inductive ProtecaoIncisoXXVIIIa where
  | participacoesIndividuaisEmObrasColetivas
  | reproducaoDaImagemEVozHumanas
deriving DecidableEq, Repr

def protecoesIncisoXXVIIIa : List ProtecaoIncisoXXVIIIa :=
  [.participacoesIndividuaisEmObrasColetivas,
   .reproducaoDaImagemEVozHumanas]

theorem duas_protecoes_da_alinea_a :
    protecoesIncisoXXVIIIa.length = 2 := rfl

def ProtecaoAsseguradaIncisoXXVIII
    (nosTermosDaLei : Prop) : Prop :=
  nosTermosDaLei

theorem protecao_inclui_atividade_desportiva
    {nosTermosDaLei : Prop} (_atividadeDesportiva : Prop)
    (h : nosTermosDaLei) :
    ProtecaoAsseguradaIncisoXXVIII nosTermosDaLei :=
  h


/-- Art. 5º, XXVIII, b: "o direito de fiscalização do
    aproveitamento econômico das obras que criarem ou de que
    participarem aos criadores, aos intérpretes e às respectivas
    representações sindicais e associativas". Três titulares
    nomeados. O direito alcança a obra criada e também a obra de
    que a pessoa participou, sempre nos termos da lei do caput. -/
inductive TitularFiscalizacaoIncisoXXVIII where
  | criadores
  | interpretes
  | representacoesSindicaisEAssociativas
deriving DecidableEq, Repr

def titularesFiscalizacaoIncisoXXVIII :
    List TitularFiscalizacaoIncisoXXVIII :=
  [.criadores, .interpretes,
   .representacoesSindicaisEAssociativas]

theorem tres_titulares_da_fiscalizacao :
    titularesFiscalizacaoIncisoXXVIII.length = 3 := rfl

def FiscalizacaoIncisoXXVIII
    (nosTermosDaLei criaram participaram : Prop) : Prop :=
  nosTermosDaLei ∧ (criaram ∨ participaram)

theorem fiscalizacao_de_quem_participou
    {nosTermosDaLei criaram participaram : Prop}
    (hlei : nosTermosDaLei) (hparticiparam : participaram) :
    FiscalizacaoIncisoXXVIII nosTermosDaLei criaram
      participaram :=
  ⟨hlei, Or.inr hparticiparam⟩

theorem sem_criacao_nem_participacao_sem_fiscalizacao
    {nosTermosDaLei criaram participaram : Prop}
    (hcriaram : ¬ criaram) (hparticiparam : ¬ participaram) :
    ¬ FiscalizacaoIncisoXXVIII nosTermosDaLei criaram
      participaram := by
  intro hf
  rcases hf.2 with h | h
  · exact hcriaram h
  · exact hparticiparam h


/-- Art. 5º, XXIX: "a lei assegurará aos autores de inventos
    industriais privilégio temporário para sua utilização, bem
    como proteção às criações industriais, à propriedade das
    marcas, aos nomes de empresas e a outros signos distintivos,
    tendo em vista o interesse social e o desenvolvimento
    tecnológico e econômico do País". A lista de proteções fecha
    com "outros signos distintivos". O caso final registra essa
    abertura em vez de fingir lista fechada. -/
inductive ProtecaoIncisoXXIX where
  | criacoesIndustriais
  | propriedadeDasMarcas
  | nomesDeEmpresas
  | outrosSignosDistintivos
deriving DecidableEq, Repr

def protecoesIncisoXXIX : List ProtecaoIncisoXXIX :=
  [.criacoesIndustriais, .propriedadeDasMarcas,
   .nomesDeEmpresas, .outrosSignosDistintivos]

theorem quatro_itens_de_protecao :
    protecoesIncisoXXIX.length = 4 := rfl

theorem protecoes_incisoXXIX_sem_repeticao :
    protecoesIncisoXXIX.Nodup := by decide


/-- O privilégio do autor de invento industrial é temporário, com
    prazo que a lei assegura. E o inciso inteiro aponta uma
    finalidade, o interesse social junto do desenvolvimento
    tecnológico e econômico do País. Prazo e finalidade entram
    como parâmetros, porque o texto não fixa nenhum dos dois. -/
def PrivilegioIncisoXXIX
    (tempoAsseguradoEmLei anosDecorridos : Nat) : Prop :=
  anosDecorridos ≤ tempoAsseguradoEmLei

theorem privilegio_acaba_depois_do_tempo_da_lei
    (tempoAsseguradoEmLei : Nat) :
    ¬ PrivilegioIncisoXXIX tempoAsseguradoEmLei
      (tempoAsseguradoEmLei + 1) :=
  Nat.not_succ_le_self tempoAsseguradoEmLei

def FinalidadeIncisoXXIX
    (interesseSocial desenvolvimentoTecnologico
     desenvolvimentoEconomico : Prop) : Prop :=
  interesseSocial ∧ desenvolvimentoTecnologico ∧
    desenvolvimentoEconomico

theorem sem_interesse_social_fora_da_finalidade
    {interesseSocial desenvolvimentoTecnologico
     desenvolvimentoEconomico : Prop}
    (h : ¬ interesseSocial) :
    ¬ FinalidadeIncisoXXIX interesseSocial
      desenvolvimentoTecnologico desenvolvimentoEconomico :=
  fun hf => h hf.1


/-- Art. 5º, XXX: "é garantido o direito de herança". Inciso curto,
    sem condição escrita, vizinho do direito de propriedade do
    inciso XXII. Quem herda e em que ordem são perguntas dos
    dispositivos seguintes e da lei ordinária. -/
def DireitoDeHerancaGarantido (direitoDeHeranca : Prop) : Prop :=
  direitoDeHeranca

theorem garantia_de_heranca_sem_condicao_escrita
    {direitoDeHeranca : Prop} (h : direitoDeHeranca) :
    DireitoDeHerancaGarantido direitoDeHeranca :=
  h

theorem propriedade_e_heranca_garantidas
    {direitoDePropriedade direitoDeHeranca : Prop}
    (hpropriedade : direitoDePropriedade)
    (hheranca : direitoDeHeranca) :
    DireitoDePropriedadeGarantido direitoDePropriedade ∧
      DireitoDeHerancaGarantido direitoDeHeranca :=
  ⟨hpropriedade, hheranca⟩


/-- Art. 5º, XXXI: "a sucessão de bens de estrangeiros situados no
    País será regulada pela lei brasileira em benefício do cônjuge
    ou dos filhos brasileiros, sempre que não lhes seja mais
    favorável a lei pessoal do de cujus". O âmbito pede duas
    coisas, dono estrangeiro e bem situado no País. Os
    beneficiários nomeados são o cônjuge e os filhos brasileiros. -/
inductive BeneficiarioIncisoXXXI where
  | conjugeBrasileiro
  | filhosBrasileiros
deriving DecidableEq, Repr

def beneficiariosIncisoXXXI : List BeneficiarioIncisoXXXI :=
  [.conjugeBrasileiro, .filhosBrasileiros]

theorem dois_beneficiarios_nomeados :
    beneficiariosIncisoXXXI.length = 2 := rfl

def AmbitoIncisoXXXI
    (estrangeiro bemSituadoNoPais : Prop) : Prop :=
  estrangeiro ∧ bemSituadoNoPais

theorem bem_fora_do_pais_fora_do_ambito
    {estrangeiro bemSituadoNoPais : Prop}
    (h : ¬ bemSituadoNoPais) :
    ¬ AmbitoIncisoXXXI estrangeiro bemSituadoNoPais :=
  fun ha => h ha.2


/-- A regra do inciso XXXI tem uma válvula. A lei brasileira regula
    a sucessão em benefício do cônjuge ou dos filhos brasileiros,
    salvo quando a lei pessoal do de cujus for mais favorável a
    eles. O juízo de "mais favorável" é do caso concreto e fica
    como parâmetro. -/
def RegraDaLeiBrasileiraIncisoXXXI
    (leiPessoalMaisFavoravel : Prop) : Prop :=
  ¬ leiPessoalMaisFavoravel

theorem lei_brasileira_quando_a_pessoal_nao_favorece_mais
    {leiPessoalMaisFavoravel : Prop}
    (h : ¬ leiPessoalMaisFavoravel) :
    RegraDaLeiBrasileiraIncisoXXXI leiPessoalMaisFavoravel :=
  h

theorem lei_pessoal_mais_favoravel_afasta_a_regra
    {leiPessoalMaisFavoravel : Prop}
    (h : leiPessoalMaisFavoravel) :
    ¬ RegraDaLeiBrasileiraIncisoXXXI leiPessoalMaisFavoravel :=
  fun hr => hr h


/-- Art. 5º, XXXII: "o Estado promoverá, na forma da lei, a defesa
    do consumidor". O sujeito da frase é o Estado, e a forma é a
    da lei. O que conta como defesa do consumidor em cada caso
    fica para a lei ordinária preencher. -/
def DefesaDoConsumidorIncisoXXXII
    (promovidaPeloEstado naFormaDaLei : Prop) : Prop :=
  promovidaPeloEstado ∧ naFormaDaLei

theorem defesa_promovida_pelo_estado_na_forma_da_lei
    {promovidaPeloEstado naFormaDaLei : Prop}
    (hestado : promovidaPeloEstado) (hlei : naFormaDaLei) :
    DefesaDoConsumidorIncisoXXXII promovidaPeloEstado
      naFormaDaLei :=
  ⟨hestado, hlei⟩

theorem sem_promocao_do_estado_sem_inciso
    {promovidaPeloEstado naFormaDaLei : Prop}
    (h : ¬ promovidaPeloEstado) :
    ¬ DefesaDoConsumidorIncisoXXXII promovidaPeloEstado
      naFormaDaLei :=
  fun hd => h hd.1


/-- Art. 5º, XXXIII: "todos têm direito a receber dos órgãos
    públicos informações de seu interesse particular, ou de
    interesse coletivo ou geral, que serão prestadas no prazo da
    lei, sob pena de responsabilidade, ressalvadas aquelas cujo
    sigilo seja imprescindível à segurança da sociedade e do
    Estado". Três interesses nomeados. O titular é "todos", sem
    recorte escrito neste inciso. -/
inductive InteresseIncisoXXXIII where
  | particular
  | coletivo
  | geral
deriving DecidableEq, Repr

def interessesIncisoXXXIII : List InteresseIncisoXXXIII :=
  [.particular, .coletivo, .geral]

theorem tres_interesses_nomeados :
    interessesIncisoXXXIII.length = 3 := rfl

theorem interesses_incisoXXXIII_sem_repeticao :
    interessesIncisoXXXIII.Nodup := by decide


/-- A informação do inciso XXXIII sai no prazo da lei, sob pena de
    responsabilidade. A ressalva cobre a informação cujo sigilo
    seja imprescindível à segurança da sociedade e do Estado.
    Fora da ressalva, ou a informação é prestada no prazo ou a
    responsabilidade aparece. -/
def DeverDeInformarIncisoXXXIII
    (sigiloImprescindivel prestadaNoPrazoDaLei
     responsabilidade : Prop) : Prop :=
  sigiloImprescindivel ∨ prestadaNoPrazoDaLei ∨
    responsabilidade

theorem sem_sigilo_e_sem_prazo_responsabilidade
    {sigiloImprescindivel prestadaNoPrazoDaLei
     responsabilidade : Prop}
    (hsigilo : ¬ sigiloImprescindivel)
    (hprazo : ¬ prestadaNoPrazoDaLei)
    (h : DeverDeInformarIncisoXXXIII sigiloImprescindivel
      prestadaNoPrazoDaLei responsabilidade) :
    responsabilidade := by
  rcases h with hs | hp | hr
  · exact absurd hs hsigilo
  · exact absurd hp hprazo
  · exact hr

theorem sigilo_imprescindivel_ressalva_o_dever
    {sigiloImprescindivel prestadaNoPrazoDaLei
     responsabilidade : Prop}
    (h : sigiloImprescindivel) :
    DeverDeInformarIncisoXXXIII sigiloImprescindivel
      prestadaNoPrazoDaLei responsabilidade :=
  Or.inl h


/-- Art. 5º, XXXIV: "são a todos assegurados, independentemente do
    pagamento de taxas: a) o direito de petição aos Poderes
    Públicos em defesa de direitos ou contra ilegalidade ou abuso
    de poder". Três frentes para a petição. Taxa paga ou não paga
    não muda o direito, porque o caput diz "independentemente". -/
inductive FrentePeticaoIncisoXXXIV where
  | defesaDeDireitos
  | contraIlegalidade
  | contraAbusoDePoder
deriving DecidableEq, Repr

def frentesPeticaoIncisoXXXIV :
    List FrentePeticaoIncisoXXXIV :=
  [.defesaDeDireitos, .contraIlegalidade, .contraAbusoDePoder]

theorem tres_frentes_da_peticao :
    frentesPeticaoIncisoXXXIV.length = 3 := rfl

def PeticaoIncisoXXXIV
    (defesaDeDireitos contraIlegalidade
     contraAbusoDePoder : Prop) : Prop :=
  defesaDeDireitos ∨ contraIlegalidade ∨ contraAbusoDePoder

theorem peticao_independe_do_pagamento_de_taxas
    {defesaDeDireitos contraIlegalidade contraAbusoDePoder : Prop}
    (_taxaPaga : Prop)
    (h : PeticaoIncisoXXXIV defesaDeDireitos contraIlegalidade
      contraAbusoDePoder) :
    PeticaoIncisoXXXIV defesaDeDireitos contraIlegalidade
      contraAbusoDePoder :=
  h


/-- Art. 5º, XXXIV, b: "a obtenção de certidões em repartições
    públicas, para defesa de direitos e esclarecimento de
    situações de interesse pessoal". Duas finalidades nomeadas.
    Vale o caput do inciso, sem pagamento de taxas. -/
inductive FinalidadeCertidaoIncisoXXXIV where
  | defesaDeDireitos
  | esclarecimentoDeSituacaoPessoal
deriving DecidableEq, Repr

def finalidadesCertidaoIncisoXXXIV :
    List FinalidadeCertidaoIncisoXXXIV :=
  [.defesaDeDireitos, .esclarecimentoDeSituacaoPessoal]

theorem duas_finalidades_da_certidao :
    finalidadesCertidaoIncisoXXXIV.length = 2 := rfl

def CertidaoIncisoXXXIV
    (reparticaoPublica finalidadeNomeada : Prop) : Prop :=
  reparticaoPublica ∧ finalidadeNomeada

theorem certidao_independe_do_pagamento_de_taxas
    {reparticaoPublica finalidadeNomeada : Prop}
    (_taxaPaga : Prop)
    (h : CertidaoIncisoXXXIV reparticaoPublica
      finalidadeNomeada) :
    CertidaoIncisoXXXIV reparticaoPublica finalidadeNomeada :=
  h

theorem certidao_fora_de_reparticao_publica_fora_do_inciso
    {reparticaoPublica finalidadeNomeada : Prop}
    (h : ¬ reparticaoPublica) :
    ¬ CertidaoIncisoXXXIV reparticaoPublica finalidadeNomeada :=
  fun hc => h hc.1


/-- Art. 5º, XXXV: "a lei não excluirá da apreciação do Poder
    Judiciário lesão ou ameaça a direito". A proteção cobre o
    dano feito e o dano anunciado. Lei que exclua qualquer um
    dos dois da apreciação judicial fica fora do inciso. -/
inductive DanoIncisoXXXV where
  | lesao
  | ameaca
deriving DecidableEq, Repr

def danosIncisoXXXV : List DanoIncisoXXXV :=
  [.lesao, .ameaca]

theorem lesao_e_ameaca :
    danosIncisoXXXV.length = 2 := rfl

def ApreciacaoJudicialIncisoXXXV
    (excluidaPorLei : Prop) : Prop :=
  ¬ excluidaPorLei

theorem lei_que_exclui_fica_fora_do_inciso
    {excluidaPorLei : Prop} (h : excluidaPorLei) :
    ¬ ApreciacaoJudicialIncisoXXXV excluidaPorLei :=
  fun ha => ha h


/-- Art. 5º, XXXVI: "a lei não prejudicará o direito adquirido, o
    ato jurídico perfeito e a coisa julgada". Três situações
    protegidas contra a lei nova. A lista é fechada no texto.
    O passo seguinte transforma a vedação em regra sobre a lei. -/
inductive SituacaoProtegidaIncisoXXXVI where
  | direitoAdquirido
  | atoJuridicoPerfeito
  | coisaJulgada
deriving DecidableEq, Repr

def situacoesProtegidasIncisoXXXVI :
    List SituacaoProtegidaIncisoXXXVI :=
  [.direitoAdquirido, .atoJuridicoPerfeito, .coisaJulgada]

theorem tres_situacoes_protegidas :
    situacoesProtegidasIncisoXXXVI.length = 3 := rfl

theorem situacoes_protegidas_sem_repeticao :
    situacoesProtegidasIncisoXXXVI.Nodup := by decide


/-- A lei conforme o inciso XXXVI deixa as três situações intactas.
    Prejudicar qualquer uma delas já tira a lei do inciso. O que
    conta como prejudicar em cada caso é pergunta do caso
    concreto, registrada aqui como parâmetro. -/
def LeiConformeIncisoXXXVI
    (prejudicaDireitoAdquirido prejudicaAtoJuridicoPerfeito
     prejudicaCoisaJulgada : Prop) : Prop :=
  ¬ prejudicaDireitoAdquirido ∧
    ¬ prejudicaAtoJuridicoPerfeito ∧
    ¬ prejudicaCoisaJulgada

theorem lei_conforme_nao_prejudica_direito_adquirido
    {prejudicaDireitoAdquirido prejudicaAtoJuridicoPerfeito
     prejudicaCoisaJulgada : Prop}
    (h : LeiConformeIncisoXXXVI prejudicaDireitoAdquirido
      prejudicaAtoJuridicoPerfeito prejudicaCoisaJulgada) :
    ¬ prejudicaDireitoAdquirido :=
  h.1

theorem lei_que_prejudica_coisa_julgada_fora_do_inciso
    {prejudicaDireitoAdquirido prejudicaAtoJuridicoPerfeito
     prejudicaCoisaJulgada : Prop}
    (h : prejudicaCoisaJulgada) :
    ¬ LeiConformeIncisoXXXVI prejudicaDireitoAdquirido
      prejudicaAtoJuridicoPerfeito prejudicaCoisaJulgada :=
  fun hl => hl.2.2 h


/-- Art. 5º, XXXVII: "não haverá juízo ou tribunal de exceção".
    Dois nomes para o órgão vedado, juízo e tribunal. A vedação
    não carrega condição escrita. Juiz natural é o assunto que
    os incisos seguintes retomam por outro ângulo. -/
inductive OrgaoVedadoIncisoXXXVII where
  | juizoDeExcecao
  | tribunalDeExcecao
deriving DecidableEq, Repr

def orgaosVedadosIncisoXXXVII :
    List OrgaoVedadoIncisoXXXVII :=
  [.juizoDeExcecao, .tribunalDeExcecao]

theorem dois_nomes_do_orgao_vedado :
    orgaosVedadosIncisoXXXVII.length = 2 := rfl

def VedacaoIncisoXXXVII
    (existe : OrgaoVedadoIncisoXXXVII → Prop) : Prop :=
  ∀ o, ¬ existe o

theorem nenhum_juizo_de_excecao
    {existe : OrgaoVedadoIncisoXXXVII → Prop}
    (h : VedacaoIncisoXXXVII existe) :
    ¬ existe .juizoDeExcecao :=
  h .juizoDeExcecao

theorem nenhum_tribunal_de_excecao
    {existe : OrgaoVedadoIncisoXXXVII → Prop}
    (h : VedacaoIncisoXXXVII existe) :
    ¬ existe .tribunalDeExcecao :=
  h .tribunalDeExcecao
/-- Art. 5º, XXXVIII: "é reconhecida a instituição do júri, com a
    organização que lhe der a lei, assegurados: a) a plenitude de
    defesa; b) o sigilo das votações; c) a soberania dos
    veredictos; d) a competência para o julgamento dos crimes
    dolosos contra a vida". Quatro alíneas nomeadas. A organização
    fica com a lei. As quatro garantias vêm escritas no inciso. -/
inductive GarantiaJuriIncisoXXXVIII where
  | plenitudeDeDefesa
  | sigiloDasVotacoes
  | soberaniaDosVeredictos
  | competenciaCrimesDolososContraAVida
deriving DecidableEq, Repr

def garantiasJuriIncisoXXXVIII :
    List GarantiaJuriIncisoXXXVIII :=
  [.plenitudeDeDefesa, .sigiloDasVotacoes,
   .soberaniaDosVeredictos,
   .competenciaCrimesDolososContraAVida]

theorem quatro_garantias_do_juri :
    garantiasJuriIncisoXXXVIII.length = 4 := rfl

theorem garantias_do_juri_sem_repeticao :
    garantiasJuriIncisoXXXVIII.Nodup := by decide

end Constituicao.Titulo2
