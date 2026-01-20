Artifact Oriented Agentic Programming (AOAP)

A Evolução da Engenharia de Software na Era dos LLMs

1. O Problema do "Vibe Coding"

O termo "Vibe Coding" ganhou popularidade recente para descrever o ato de programar assistido por IA de forma intuitiva, rápida e conversacional. É o processo de abrir um chat (ChatGPT, Claude, Cursor) e pedir: "Crie um app de to-do list que pareça moderno".

Embora excelente para scripts rápidos ou exploração, o Vibe Coding é incipiente e perigoso para projetos complexos (Greenfield).

Por que o Vibe Coding falha em escala?

Quando não existem artefatos de definição — como um Documento de Requisitos do Produto (PRD) ou Diagramas de Entidade-Relacionamento (ERD) — o LLM é forçado a operar em um vácuo de contexto.

Dedução Forçada: O LLM precisa "adivinhar" funcionalidades não especificadas.

Alucinação de Regras de Negócio: Sem restrições claras, a IA inventa regras que podem não fazer sentido para o negócio (ex: permitir que um usuário delete a conta de outro admin sem validação).

Dívida Técnica Instantânea: Ao pedir "Adicione um chat agora" em um projeto a meio caminho andado, o LLM pode implementar uma estrutura de dados precária ("gambiarra") para fazer funcionar rápido, ignorando a integridade referencial ou a escalabilidade.

O Pesadelo da Refatoração: Mudar uma feature simples pode exigir que o LLM reescreva todo o backend, pois a estrutura inicial foi baseada em "vibes" e não em arquitetura planejada.

flowchart TD
    subgraph Vibe_Coding_Chaos [O Ciclo do Caos no Vibe Coding]
        A[Prompt Vago: 'Crie um SaaS tipo Uber'] -->|LLM Deduz Regras| B(Código Inicial Gerado)
        B -->|Falta de PRD| C{Nova Feature Solicitada}
        C -->|Conflito de Lógica| D[LLM Inventa 'Patch' no Banco]
        D -->|Estrutura Frágil| E[Refatoração Massiva Necessária]
        E -->|Perda de Contexto| F(Colapso do Projeto / Loop de Erros)
    end
    style Vibe_Coding_Chaos fill:#fff5f5,stroke:#ff0000,stroke-width:2px


2. A Solução: Artifact Oriented Agentic Programming (AOAP)

A Programação Agêntica Orientada a Artefatos propõe que o código é apenas um subproduto do artefato. O artefato (geralmente um PRD técnico, especificações de API ou Schemas de Banco de Dados) é a "Fonte da Verdade".

Nesta metodologia, você não pede código diretamente. Você usa Prompts para gerar Artefatos, e usa Artefatos para gerar Prompts de Código.

O Fluxo de Valor

Ideação: Prompt para expandir a ideia.

Consolidação: Prompt para gerar o Artefato Mestre (PRD).

Atomização: O Artefato é fatiado em instruções menores.

Implementação: Agentes (como Lovable, Cursor, Windsurf, Antigravity) consomem partes do artefato para gerar código preciso.

3. Estudo de Caso 1: Do Prompt ao Protótipo (Fluxo Lovable)

Este processo funciona como uma "refinaria de contexto". Para visualizar a aplicação prática desta metodologia, consulte este fluxo de criação detalhado no Notion.

Esse exemplo demonstra uma sequência de prompts onde o output de um estágio serve de input para o próximo, culminando num PRD pronto para implementação. O objetivo não é codar na primeira interação, mas sim criar um documento robusto que servirá de cérebro para o agente de codificação.

Diagrama do Fluxo: O Artefato como Ponte

flowchart TD
    %% Definição de Estilos
    classDef prompt fill:#e1f5fe,stroke:#01579b,stroke-width:2px,color:#000
    classDef artifact fill:#fff9c4,stroke:#fbc02d,stroke-width:2px,stroke-dasharray: 5 5,color:#000
    classDef action fill:#e8f5e9,stroke:#2e7d32,stroke-width:2px,color:#000
    classDef output fill:#f3e5f5,stroke:#7b1fa2,stroke-width:4px,color:#000

    subgraph Phase1 [Fase 1: Refinaria de Contexto]
        P1(Prompt 1: Ideação & Brainstorm) -->|Gera| A1[Artefato A: Lista de Features Brutas]
        A1 -->|Input para| P2(Prompt 2: Estruturação & Regras)
        P2 -->|Gera| A2[Artefato B: User Stories & Fluxos]
    end

    subgraph Phase2 [Fase 2: A Criação do Mestre]
        A2 -->|Input para| P3(Prompt 3: O Arquiteto de PRD)
        P3 -->|CONSOLIDAÇÃO| MASTER_ARTIFACT{{ARTEFATO MESTRE: O PRD TÉCNICO}}
        
        note1[Contém: Schema do DB,\nRegras de Negócio,\nFluxo de UI/UX,\nTech Stack] -.-> MASTER_ARTIFACT
    end

    subgraph Phase3 [Fase 3: O Artefato vira Prompt]
        MASTER_ARTIFACT -->|Quebra Lógica| S1[Seção 1: Setup & DB]
        MASTER_ARTIFACT -->|Quebra Lógica| S2[Seção 2: Autenticação]
        MASTER_ARTIFACT -->|Quebra Lógica| S3[Seção 3: Core Features]
        
        S1 -->|Injetado em| FINAL_P1(Prompt de Implementação 1)
        S2 -->|Injetado em| FINAL_P2(Prompt de Implementação 2)
        S3 -->|Injetado em| FINAL_P3(Prompt de Implementação 3)
    end

    subgraph Phase4 [Fase 4: Execução]
        FINAL_P1 -->|Gera| CODE1[Tabelas Supabase + Types]
        FINAL_P2 -->|Gera| CODE2[Telas de Login + RLS Policies]
        FINAL_P3 -->|Gera| CODE3[Dashboard + Lógica de Negócio]
        
        CODE1 & CODE2 & CODE3 --> APP_FINAL((App Funcional e Escalável))
    end

    class P1,P2,P3,FINAL_P1,FINAL_P2,FINAL_P3 prompt;
    class A1,A2,MASTER_ARTIFACT,S1,S2,S3 artifact;
    class CODE1,CODE2,CODE3 action;
    class APP_FINAL output;


4. Estudo de Caso 2: Escala e Complexidade (Antigravity & Claude Sonnet 4.5)

Conforme os projetos crescem, IDEs agênticas (Cursor, Antigravity, Manus) enfrentam um problema crítico: perda de contexto global. Sem um mapa claro, agentes começam a criar funções duplicadas, reescrever utilitários que já existem e introduzir redundâncias.

Para remediar isso, utiliza-se uma abordagem de Mapeamento Agêntico via Artefatos.

O Problema da Duplicação

Em códigos grandes, o agente "esquece" que já existe um formatDate.ts em /utils e cria um novo em /components/helpers. Isso incha o código e dificulta a manutenção.

A Solução: Documentação Agêntica Prévia

Utilizando modelos com alta capacidade de raciocínio, como o Claude Sonnet 4.5 (Thinking) dentro da IDE Antigravity:

Geração de Mapa (Chat 1): Solicita-se à IA que analise a codebase e gere artefatos documentando:

APIs e Rotas existentes.

Lógica das Engines centrais.

Pontos de conexão entre Back-end e Componentes de Front-end.

Implementação Cirúrgica (Chat 2): Inicia-se uma nova instância limpa. Alimenta-se a IDE com esses artefatos gerados.

Resultado: A IDE sabe exatamente onde codar, reutilizando funções existentes e evitando duplicação.

Eficiência em Troubleshooting

O uso de artefatos de contexto também acelera drasticamente a correção de bugs.

Comparativo de Integração: O troubleshoot de uma falha de integração foi resolvido em 1 tentativa usando Antigravity + Claude Sonnet 4.5 com artefatos de contexto, contra ~7 tentativas na Manus.AI operando sem esse preparo documental prévio.

5. Taxonomia dos Artefatos

Para organizar essa metodologia, dividimos os artefatos em duas categorias principais:

A. Artefatos Centrais (Long-Term Memory)

São a espinha dorsal do projeto. Devem refletir a realidade atual do sistema.

Exemplos: PRDs, Regras de Negócio, Documentação de Arquitetura, Guia de Estilos de Componentes.

Risco Crítico: Se desatualizados, tornam-se vetores de alucinação (a IDE codará baseada em uma verdade que não existe mais).

Boas Práticas: Ao criar ou atualizar um Artefato Central, oriente a IDE a inspecionar apenas o código-fonte e ignorar documentações antigas para garantir que o novo artefato reflita a verdade nua e crua do código.

B. Artefatos Provisórios (Disposable Context)

São artefatos táticos, criados para durar apenas o tempo de uma implementação específica.

Objetivo: Delimitar escopo. "Vamos criar a função X; toque apenas nos arquivos A e B."

Função: Orientam a IDE a focar sua atenção e evitar "side-effects" indesejados em outras partes do sistema.

Use Cases de Artefatos Provisórios:

Delimitação de Escopo de Feature: Um resumo rápido das conexões necessárias para uma nova feature, descartado após o merge.

Snapshot de Debugging (Contexto Isolado): Em vez de alimentar a IA com todo o projeto para corrigir um bug, cria-se um artefato provisório contendo apenas o stack trace, o conteúdo das variáveis no momento do erro e os 2 ou 3 arquivos relevantes. Isso impede que a IA tente refatorar o sistema inteiro quando o erro é apenas um typo ou uma condição de corrida local.

6. Anatomia da Transformação: Artefato -> Prompt

O segredo do AOAP é que o PRD não é apenas um documento de leitura, é uma fornalha de prompts.

Imagine que o seu PRD (Artefato Mestre) gerado no passo 2 do diagrama acima tenha a seguinte estrutura:

PRD Seção 4.1: Modelo de Dados (Supabase)

Tabela: projects

Colunas: id (uuid), title (text), owner_id (fk auth.users), status (enum).

Regra RLS: Usuários só veem seus próprios projetos.

No Vibe Coding, você diria ao Lovable: "Cria um banco aí pra salvar projetos".
No AOAP, você copia a Seção 4.1 e cria o prompt de implementação:

Prompt Derivado do Artefato:

@Contexto: Use o stack definido no PRD.
@Tarefa: Implemente a tabela 'projects' estritamente conforme a Seção 4.1 do artefato abaixo.
@Restrição: NÃO crie colunas adicionais. A política RLS deve ser 'auth.uid() = owner_id'.

[COLAR SEÇÃO 4.1 DO PRD AQUI]


7. Conclusão

Utilizar artefatos lado a lado com prompts remove a necessidade de "sorte" no desenvolvimento com IA.

Consistência: O LLM não precisa deduzir o schema do banco a cada prompt; ele apenas consulta o artefato.

Iteração: Se a regra de negócio mudar, você atualiza o Artefato (PRD) primeiro, e pede para a IA refatorar baseada na nova versão do documento, mantendo a coerência sistêmica.

Escalabilidade: Permite que ferramentas de prototipagem rápida gerem código que já nasce pronto para produção, pois as regras de segurança e dados foram definidas antes da primeira linha de código ser escrita.
