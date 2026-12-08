# 00 — Análise do desafio · mba-ia-desafio-arqueologia-de-decisoes

> **Camada 1 — não vai para a `main`.** Produzido pelo planejador (PROMPT.MD, MODO=PLANEJAR) em 2026-12-08. Fonte de autoridade: `docs/instructions/CHALLENGE.MD` + `README.md` do repositório no `COMMIT_BASE` (precedência no README deste diretório).

---

## 1. Resumo e premissa central

- **Módulo:** Design Docs com IA.
- **Objetivo em uma frase:** reconstruir, a partir do código, do histórico Git e de rastros incompletos, as decisões arquiteturais da Horalis (ADRs MADR 2019–2025 com ciclo de vida e evidências), o índice/linha do tempo dessas ADRs, o HLD e o C4 (C1–C3) do sistema **de hoje**, e um README que conte como a IA foi conduzida — **sem inventar nada**.
- **Tipo de entrega:** documental (Markdown + PlantUML + Mermaid), mais um relato de processo (README). Nenhuma linha de código muda.
- **Premissa central (última dica):** *"a IA vai ser rápida e convincente. Toda vez que ela afirmar o porquê de uma decisão, pergunte de onde saiu. Se a resposta for um palpite, você acabou de achar um Needs Input."* Todo o plano é construído em torno disso: separar **provado** (commit/arquivo/rastro citado) de **plausível** (palpite → `Needs Input`). O avaliador confere evidências mecanicamente (`git cat-file -e`, `git log main -- <caminho>`): *"o que não tem prova não conta"*.

## 2. Divergências entre as duas cópias do enunciado

Comparação de `docs/instructions/CHALLENGE.MD` (cópia da plataforma) com `git show 683762f:README.md` (enunciado versionado):

| # | Divergência | Tratamento |
| --- | --- | --- |
| D1 | O `CHALLENGE.MD` tem uma 1ª linha extra: "Desafio referente ao módulo Design Docs com IA." | Informação adicional sem conflito; usada para o módulo. |
| D2 | O `CHALLENGE.MD` perde a formatação Markdown: títulos (`##`/`###`), listas, crases em nomes de arquivo/comandos e os blocos de código (o comando `git diff --stat ...` e a árvore da "Estrutura sugerida" aparecem como texto solto). | Estrutura, blocos e crases vêm do `README.md` do base. |
| D3 | Numeração do Fluxo do avaliador: no repositório está em negrito (`**1.**`…`**8.**`); no `CHALLENGE.MD` aparece como "1." … "8.". | Mesma numeração; sem conflito. |
| D4 | Nenhum caractere corrompido (`��`) encontrado no `CHALLENGE.MD` (verificado com `grep -c '��'` → 0). | — |
| D5 | Nenhum conflito real de **conteúdo** encontrado: textos de Objetivo, Requisitos 1–5, Restrições, Fora de escopo, Critérios de aceite, Fluxo, Entrega e Dicas coincidem. | Nenhuma pergunta aberta gerada por divergência. |

## 3. Requisitos extraídos

Critérios de aceite e passos do fluxo **transcritos** do enunciado.

### 3.1 OBJ — Objetivo (o que entregar)

| ID | Exigência | Origem |
| --- | --- | --- |
| OBJ-01 | As ADRs das decisões arquiteturais da Horalis, de 2019 a 2025, com ciclo de vida e evidências. | Objetivo |
| OBJ-02 | Um índice dessas ADRs com a linha do tempo, o grafo de relações e a lista do que foi avaliado e concluído que não pedia ADR. | Objetivo |
| OBJ-03 | O HLD do sistema como ele está hoje. | Objetivo |
| OBJ-04 | Os diagramas C4 dos níveis 1 a 3, também do sistema de hoje. | Objetivo |
| OBJ-05 | Um README contando como a IA foi conduzida nesse trabalho. | Objetivo |
| OBJ-06 | Fork público do base, clonado **completo** (o histórico é material de trabalho). | O repositório base |

### 3.2 REQ — Requisitos numerados

| ID | Exigência | Origem |
| --- | --- | --- |
| REQ-1.1 | ADRs no formato **MADR**, diretamente em `docs/adrs/`; cada ADR trata de **uma única decisão**; nome `ADR-NNN-titulo-em-kebab-case.md`, numeração a partir de 001, sem buracos, na ordem cronológica das decisões. | Req. 1 |
| REQ-1.2 | Metadados com status e data (AAAA-MM-DD); status do curso: Proposed, Accepted, Rejected, Deprecated ou Superseded. Relações com os termos supersedes, superseded by, amends, amended by, depends on ou relates to, **com link**. | Req. 1 |
| REQ-1.3 | A data é a **da decisão**, sustentada por um commit ou rastro **citado na própria ADR**. | Req. 1 |
| REQ-1.4 | Corpo com contexto, opções consideradas, decisão e consequências positivas e negativas (títulos em português ou nomes de seção do MADR). | Req. 1 |
| REQ-1.5 | Cada ADR cita as evidências: ≥ 1 commit (hash) e ≥ 1 arquivo do repositório e, quando houver, os rastros de onde saiu o porquê. | Req. 1 |
| REQ-1.6 | Motivos, alternativas e consequências vêm das fontes; o que as fontes não respondem fica marcado como **Needs Input**, dizendo o que falta saber. | Req. 1 |
| REQ-1.7 | Quando as fontes divergem sobre o motivo, a ADR registra a divergência e diz qual fonte adotou e por quê. | Req. 1 |
| REQ-1.8 | O conjunto tem entre 8 e 16 ADRs. | Req. 1 |
| REQ-1.9 | Artefatos intermediários (mapeamentos, rascunhos) podem ficar em `docs/adrs/`; só arquivos no padrão de nome, diretamente na pasta, são avaliados como ADR. | Req. 1 |
| REQ-2.1 | `docs/adrs/README.md` como porta de entrada: linha do tempo de todas as ADRs. | Req. 2 |
| REQ-2.2 | Diagrama **Mermaid** com as relações entre as ADRs. | Req. 2 |
| REQ-2.3 | Lista dos candidatos avaliados que não pediam ADR; cada item explica, pela **regra dos 3 Es** (estrutural, evidente, estável), por que ficou de fora. | Req. 2 |
| REQ-3.1 | `docs/HLD.md` retrata a Horalis **no HEAD**, conferido no código. | Req. 3 |
| REQ-3.2 | HLD cobre: objetivo técnico, arquitetura geral, componentes, fluxo de requisição, modelo de dados, interfaces públicas, escalabilidade, segurança, observabilidade e riscos. | Req. 3 |
| REQ-3.3 | Quando o HLD descreve uma escolha com ADR vigente, linka essa ADR. | Req. 3 |
| REQ-4.1 | Em `docs/c4/`, níveis 1 (contexto), 2 (containers) e 3 (componentes do container da aplicação); um arquivo PlantUML por nível, com a biblioteca C4 do PlantUML e o nível no nome (ex.: `horalis-c1.puml`). | Req. 4 |
| REQ-4.2 | No C2, cada relação diz a tecnologia ou o protocolo. | Req. 4 |
| REQ-4.3 | Os três retratam o mesmo sistema do HLD: o de hoje. | Req. 4 |
| REQ-5.1 | Substituir o `README.md` da raiz pela história do trabalho: ferramentas de IA e para quê, como organizou a investigação, prompts escritos/adaptados, momentos em que a IA errou e foi percebido, como navegar a entrega. | Req. 5 |
| REQ-5.2 | Pode manter um link para o enunciado original. | Req. 5 |

### 3.3 TEC — Tecnologias

| ID | Exigência | Origem |
| --- | --- | --- |
| TEC-01 | ADRs em **MADR** (seções do MADR ou equivalentes em português). | Req. 1 |
| TEC-02 | **Mermaid** que renderiza no GitHub. | Req. 2 / CA índice |
| TEC-03 | **PlantUML** com a biblioteca **C4-PlantUML** (`!include <C4/...>` ou inclusão equivalente). | Req. 4 / CA C4 |
| TEC-04 | `plantuml.jar` das releases oficiais, executado com **Java** (`java -jar plantuml.jar -checkonly "docs/c4/*.puml"`). | CA C4 / Fluxo 7 |
| TEC-05 | Git com histórico completo (sem `--depth`); `git cat-file -e`, `git log main -- <caminho>`, `git merge-base --is-ancestor`, `git diff --stat`. | CA / Fluxo |
| TEC-06 | Ferramentas de IA de livre escolha; plugins do professor em `https://github.com/devfullcycle/claude-mkt-place` como ponto de partida opcional. | IA e ferramentas |

### 3.4 RST — Restrições, imutáveis e escopo

| ID | Exigência | Origem |
| --- | --- | --- |
| RST-01 | Todo o trabalho fica em `docs/adrs/`, `docs/HLD.md`, `docs/c4/` e `README.md`. Código, configuração, testes e rastros ficam como estão. | Restrições |
| RST-02 | Fonte errada ou incompleta: registrar na ADR ou no HLD, **não corrigir**. | Restrições |
| RST-03 | Histórico do base intacto: nada de rebase, squash ou force push; commits do aluno por cima; todo hash citado existe no fork. | Restrições |
| RST-04 | ADRs registram o que foi decidido e por quê; não registram decisões novas nem opinião sobre as antigas. Riscos/problemas vão para a seção de riscos do HLD. | Restrições |

### 3.5 CA — Critérios de aceite (transcritos, 1:1, na ordem)

**ADRs**

| ID | Critério (transcrito) |
| --- | --- |
| CA-ADR-01 | `docs/adrs/` tem, diretamente na pasta, entre 8 e 16 arquivos no padrão `ADR-NNN-titulo-em-kebab-case.md`, numerados a partir de 001 sem buracos, e a numeração segue a ordem das datas registradas (decisões do mesmo dia podem vir em qualquer ordem). |
| CA-ADR-02 | Cada ADR tem status e data (AAAA-MM-DD) nos metadados, com os status do curso, e as seções de contexto, opções consideradas, decisão e consequências positivas e negativas. |
| CA-ADR-03 | Cada ADR trata de uma única decisão. Uma ADR que junta duas decisões da lista do avaliador conta como uma só na cobertura. |
| CA-ADR-04 | Cada ADR cita pelo menos um hash de commit e um caminho de arquivo. Todo hash citado existe no fork (`git cat-file -e <hash>` termina sem erro), e todo caminho citado existe no HEAD ou em algum commit da `main` (`git log main --oneline -- <caminho>` não volta vazio). |
| CA-ADR-05 | A data de cada ADR coincide com a data de um commit ou de um rastro citado nela e cai na janela da decisão na lista do avaliador, que vai do primeiro registro dela nas fontes (discussão ou commit, o que vier antes) até o último commit que a implementa. |
| CA-ADR-06 | O conjunto cobre pelo menos 8 das decisões arquiteturais da lista do avaliador. |
| CA-ADR-07 | Nenhuma ADR, em nenhum status, registra um caso que os critérios do curso apontam como não sendo matéria de ADR. A lista do avaliador inclui os casos desse tipo presentes no histórico. |
| CA-ADR-08 | As relações de substituição, emenda e dependência que as fontes sustentam estão registradas, com link. Substituição e emenda aparecem nas duas ADRs de cada par, e a ADR substituída tem status Superseded. |
| CA-ADR-09 | Onde as fontes não respondem o porquê ou as alternativas de uma decisão, a ADR traz a marcação Needs Input em vez de uma resposta. A lista do avaliador inclui casos assim. |
| CA-ADR-10 | Onde as fontes divergem sobre o motivo de uma decisão, a ADR registra a divergência e justifica a fonte que adotou. |

**Índice (`docs/adrs/README.md`)**

| ID | Critério (transcrito) |
| --- | --- |
| CA-IDX-01 | Lista todas as ADRs em ordem, com número, título, status, data e link. |
| CA-IDX-02 | Tem um diagrama Mermaid que renderiza no GitHub. Toda relação entre ADRs declarada nos metadados aparece no diagrama (uma seta por par basta), e nenhuma seta do diagrama deixa de existir nos metadados. |
| CA-IDX-03 | Lista pelo menos 4 candidatos avaliados que não viraram ADR, cada um com evidência (hash ou rastro) e a justificativa pela regra dos 3 Es. |

**HLD (`docs/HLD.md`)**

| ID | Critério (transcrito) |
| --- | --- |
| CA-HLD-01 | Cobre objetivo técnico, arquitetura geral, componentes, fluxo de requisição, modelo de dados, interfaces públicas, escalabilidade, segurança, observabilidade e riscos. |
| CA-HLD-02 | Retrata o HEAD: nenhum mecanismo, componente ou tecnologia que deixou de existir aparece como atual, e nenhum container que existe hoje fica de fora. |
| CA-HLD-03 | Linka as ADRs vigentes das escolhas que descreve. |

**C4 (`docs/c4/`)**

| ID | Critério (transcrito) |
| --- | --- |
| CA-C4-01 | Tem um arquivo PlantUML para cada nível (1, 2 e 3), com o nível no nome, usando a biblioteca C4 do PlantUML (`!include <C4/...>` ou a inclusão equivalente do C4-PlantUML). |
| CA-C4-02 | Os três compilam: `java -jar plantuml.jar -checkonly "docs/c4/*.puml"` termina com código 0. |
| CA-C4-03 | O C1 mostra as pessoas e os sistemas externos com que a Horalis se relaciona hoje. O C2 mostra todos os containers que existem hoje, com a tecnologia de cada relação. O C3 mostra os componentes do container da aplicação. Nenhum dos três mostra o que deixou de existir. |

**README**

| ID | Critério (transcrito) |
| --- | --- |
| CA-RD-01 | Lista as ferramentas de IA usadas e o papel de cada uma. |
| CA-RD-02 | Descreve como você organizou o trabalho: em que ordem investigou as fontes e produziu cada parte da entrega. |
| CA-RD-03 | Mostra pelo menos 2 prompts que você escreveu ou adaptou, em blocos de código. |
| CA-RD-04 | Descreve pelo menos 2 erros concretos da IA que você pegou, com a evidência que denunciou cada erro e a correção feita. |
| CA-RD-05 | Explica onde está cada parte da entrega e a ordem sugerida de leitura. |

**Restrições**

| ID | Critério (transcrito) |
| --- | --- |
| CA-RST-01 | O último commit do repositório base é ancestral da `main` do fork: `git merge-base --is-ancestor <commit-do-base> main` termina com código 0. |
| CA-RST-02 | Fora de `docs/adrs/`, `docs/HLD.md`, `docs/c4/` e `README.md`, nada mudou em relação ao base: `git diff --stat <commit-do-base> main -- . ':!docs/adrs' ':!docs/HLD.md' ':!docs/c4' ':!README.md'` não lista nenhum arquivo. |

### 3.6 FLX — Fluxo do avaliador (transcrito)

| ID | Passo |
| --- | --- |
| FLX-01 | Clone o fork completo (sem `--depth`) e confira os dois critérios de restrições. |
| FLX-02 | Liste `docs/adrs/ADR-*.md`: quantidade dentro da faixa, numeração contínua e em ordem de data. |
| FLX-03 | Em cada ADR, confira metadados, seções e data; extraia os hashes e caminhos citados e verifique cada um com os comandos do critério de evidências. |
| FLX-04 | Cruze o conjunto com a lista interna: cobertura mínima, casos que não pedem ADR, relações entre decisões, Needs Input onde as fontes não respondem e divergência registrada onde as fontes discordam. |
| FLX-05 | Abra `docs/adrs/README.md` no GitHub: lista completa, diagrama renderizado e coerente com os metadados, candidatos descartados justificados. |
| FLX-06 | Leia o `docs/HLD.md` contra a lista interna do estado atual e confira os links para as ADRs. |
| FLX-07 | Baixe o `plantuml.jar` das releases oficiais do PlantUML (exige Java), rode o `-checkonly` e leia os três níveis contra a mesma lista. |
| FLX-08 | Leia o `README.md`. |
| FLX-09 | "Uma ADR com hash inexistente ou caminho inventado reprova o critério de evidências, por melhor que seja o texto. Neste desafio, o que não tem prova não conta." |

### 3.7 ENT — Entregável

| ID | Exigência | Origem |
| --- | --- | --- |
| ENT-01 | Enviar o link do fork **público** no GitHub, com tudo na branch `main`. | Entrega |
| ENT-02 | Estrutura sugerida: `README.md`; `docs/adrs/README.md`; `docs/adrs/ADR-001-....md`; `docs/HLD.md`; `docs/c4/horalis-c1.puml`, `horalis-c2.puml`, `horalis-c3.puml`. | Entrega |
| ENT-03 | README da raiz com: ferramentas de IA e papel; organização/ordem do trabalho; ≥ 2 prompts em blocos de código; ≥ 2 erros reais da IA com evidência e correção; mapa da entrega e ordem de leitura; (opcional) link para o enunciado original. | Req. 5 + CA README |

### 3.8 FORA — Fora de escopo (não fazer)

| ID | Item |
| --- | --- |
| FORA-01 | PRD, RFC, FDD e LLD. |
| FORA-02 | O nível 4 do C4 (código). |
| FORA-03 | Engineering guidelines. |
| FORA-04 | Qualquer mecanismo para manter a documentação atualizada automaticamente (sem CI, hooks, geradores versionados). |
| FORA-05 | Corrigir bugs ou refatorar o código, mesmo que se encontrem problemas. |
| FORA-06 | O funcionamento interno do app mobile (só existe como cliente da API). |

### 3.9 DICA — Dicas finais e fricções propositais

| ID | Dica |
| --- | --- |
| DICA-01 | Clone raso (`--depth`) apaga o histórico; IA sem terminal não lê o `git log` sozinha — leve a saída até ela. |
| DICA-02 | Plugins do professor (`/plugin install <plugin>@fullcycle-claude-marketplace`) são prompts e funcionam em outras ferramentas. O gerador de ADRs, em português, **traduz os status e a marcação Needs Input, usa outro formato de data e não cita commits**. O gerador de C4 parte de um **FDD**, que o repositório não tem: decidir o que entregar a ele no lugar. |
| DICA-03 | Não deixar a compilação dos diagramas para o fim: rodar o `-checkonly` do avaliador assim que o primeiro nível estiver pronto. |
| DICA-04 | A IA vai ser rápida e convincente: para todo "porquê", perguntar de onde saiu; palpite = Needs Input. |
| DICA-05 | Rodar a aplicação não é requisito nem critério; só ajuda a confirmar o que o código diz. |

## 4. Caminhos imutáveis e escopo permitido

- **Escopo permitido de mudança (Camada 2):** `docs/adrs/**`, `docs/HLD.md`, `docs/c4/**`, `README.md`.
- **Camada 1 (só na `develop`):** `docs/instructions/**`.
- **Imutável:** todo o resto — em especial `app/`, `bootstrap/`, `config/`, `database/`, `docker/`, `docker-compose.yml`, `lang/`, `public/`, `resources/`, `routes/`, `storage/`, `tests/`, `composer.json`, `composer.lock`, `.env.example`, `.gitignore`, `.gitattributes`, `.editorconfig`, `.dockerignore`, `phpunit.xml`, `pint.json`, `artisan`, e os **rastros** `contexto/**`, `docs/ARQUITETURA.md`, `docs/postmortems/**`.
- **Prova (na `develop`, ignora a Camada 1):**
  `git diff --stat 683762ff17c93179b597bb06c703a80d82d82d06 HEAD -- . ':!docs/adrs' ':!docs/HLD.md' ':!docs/c4' ':!README.md' ':!docs/instructions'` → vazio.
- **Prova (na `main`, exatamente como o avaliador):**
  `git diff --stat 683762ff17c93179b597bb06c703a80d82d82d06 main -- . ':!docs/adrs' ':!docs/HLD.md' ':!docs/c4' ':!README.md'` → vazio.
- **Armadilha:** nada de `plantuml.jar`, saídas `.png/.svg`, scripts ou `.gitkeep` fora do escopo. O `plantuml.jar` fica **fora do repositório** (`C:/Dev/mba/.tools/plantuml/plantuml.jar`). Imagens renderizadas, se desejadas, só dentro de `docs/c4/` (não exigidas; o plano **não** as gera).

## 5. Estrutura obrigatória da entrega e seções do README

```text
.
├── README.md                    # história do processo (substitui o enunciado)
└── docs/
    ├── adrs/
    │   ├── README.md            # índice: linha do tempo, Mermaid, descartados (3 Es)
    │   ├── mapeamento.md        # (a criar, opcional) mapeamento de candidatos — artefato intermediário permitido
    │   └── ADR-001-<kebab>.md … ADR-NNN-<kebab>.md   (8–16)
    ├── HLD.md
    └── c4/
        ├── horalis-c1.puml
        ├── horalis-c2.puml
        └── horalis-c3.puml
```

Seções do README da raiz (a criar, Fase 08): 1) O que é esta entrega + link para o enunciado original (URL do base no GitHub, nunca `CHALLENGE.MD`); 2) Como navegar e ordem de leitura; 3) Ferramentas de IA e papel de cada uma; 4) Como o trabalho foi organizado (ordem de investigação e produção); 5) Prompts (≥ 2, em blocos de código, reais); 6) Erros da IA detectados (≥ 2, com evidência e correção, reais); 7) Limitações / Needs Input em aberto.

## 6. Reconhecimento do repositório (2026-12-08)

- **Caminho:** `C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes`.
- **Git:** branch `main` = `origin/main` = `683762ff17c93179b597bb06c703a80d82d82d06`; nenhuma outra branch; nenhuma tag; remote `origin` = `https://github.com/eloi-goncalves/mba-ia-desafio-arqueologia-de-decisoes.git` — **fork público** de `devfullcycle/mba-ia-desafio-arqueologia-de-decisoes` (confirmado com `gh repo view`: `isFork=true`, `visibility=PUBLIC`). O `main` do upstream aponta para o mesmo hash. Clone **não** raso (`git rev-parse --is-shallow-repository` → `false`). 163 commits.
- **COMMIT_BASE:** `683762ff17c93179b597bb06c703a80d82d82d06` ("docs: enunciado do desafio", PierryMedeiros, 2026-11-26). Não há commits do aluno.
- **Estado da árvore:** limpa; o único não rastreado era `CHALLENGE.MD` (movido para `docs/instructions/`).
- **Histórico (fonte do desafio):** 2019-04-01 (`c5c258b`, "projeto inicial (laravel 5.8)") a 2025-11-18 (`989d7cc`), mais `c6caa5f` (2026-10-09, export de `contexto/`) e `683762f` (enunciado). Autores: Juliana Prado (44), Marcos Teixeira (37), Rafael Lima (34), Beatriz Nogueira (21), Thiago Fonseca (18), Camila Rocha (8), PierryMedeiros (1). Data de autor = data de committer em todos os commits (checado). **Nenhum merge commit** (histórico linear). Commits de 2019–2020 sem Conventional Commits; a partir de 2021 com prefixos.
- **Stack no HEAD:** PHP ^8.2, Laravel ^10.10, Sanctum ^3.3, `league/flysystem-aws-s3-v3`, `predis/predis`, `sentry/sentry-laravel` ^4.1, Pint (dev), PHPUnit 10.
- **`docker-compose.yml` no HEAD (7 serviços):** `nginx` (nginx:1.27.5-alpine, porta 8080), `app` (build `docker/Dockerfile`, PHP-FPM), `worker` (`php artisan queue:work redis --queue=notificacoes,default --tries=3 --timeout=60`), `scheduler` (`php artisan schedule:work`), `postgres` (postgres:16.15-alpine), `redis` (redis:7.2.16-alpine), `s3` (adobe/s3mock:4.7.0, bucket `horalis-anexos`). **Não há** mailhog, minio, meilisearch.
- **Rotas no HEAD:** `routes/api.php` → `/api/v1/auth/token`, `/api/v1/horarios`, `/api/v1/agendamentos` (GET/POST), `/api/v1/agendamentos/{id}` (DELETE), com `auth:sanctum` + `tenant`. `routes/web.php` → `/health`, `/login`, `/logout`, `/agenda`, `/agendamentos/...`, `/anexos/{id}`, `/pacientes...`, `/profissionais`, `/lista-espera`. (Conferir na Fase 06 se o "reagendamento pelo app" de `09c6423` aparece em outra rota — ex.: no `store`.)
- **Lembretes no HEAD:** `config/lembretes.php` com `canais => ['whatsapp','sms']`; `app/Lembretes/` (CanalLembrete, CanalComFallback, FabricaDeCanais, Canais/WhatsAppCloud, Canais/SmsTwilio, Canais/LogCanal); `EmailCanal.php` removido em `5b4aca3`.
- **Tenancy no HEAD:** `app/Tenancy/{BelongsToTenant,TenantContext,TenantScope}.php`, `app/Http/Middleware/IdentificarTenant.php`. Removidos em `827b1b7`: `DefinirSchemaTenant`, `TenantsMigrate`, `CriarTenant`, `GerenciadorSchemas`; `IdentificarTenantPorCabecalho` removido em `9356b12`; comandos `UnificarSchemas`/`MigrarAnexosParaS3` removidos em `d7a7363`.
- **`.env.example`** (só nomes lidos): APP_*, DB_*, QUEUE/SESSION/CACHE drivers, REDIS_*, MAIL_*, AWS_* (inclui `AWS_ENDPOINT`, `AWS_PUBLIC_ENDPOINT`), `CPF_HASH_KEY`, `LEMBRETES_WHATSAPP_DRIVER`, `WHATSAPP_*`, `LEMBRETES_SMS_DRIVER`, `TWILIO_*`, `SENTRY_*`.
- **`.gitattributes`:** `* text=auto eol=lf` (LF garantido para `.md`/`.puml`). `core.autocrlf=true` no host — inofensivo com o `.gitattributes`.
- **Rastros:** `contexto/LEIA-ME.md` (nota de Camila, 2026-10-02), `contexto/atas/2019-04-02-kickoff-tecnico.md`, `contexto/atas/2022-05-20-reuniao-tenancy.md`, `contexto/emails/2022-05-03-dpo-criptografia.md` (inclui resposta de 2022-05-04), `contexto/slack/arquitetura.md` (2019-05-14 → 2025-03-11), `contexto/slack/geral.md` (2022-01-10 → 2025-07-22), `docs/ARQUITETURA.md` (CTO, "julho de 2019", **desatualizado**), `docs/postmortems/2022-04-12-deploy-travado.md`.
- **Arquivos de instrução de agente no repositório:** nenhum (`CLAUDE.md`, `AGENTS.md`, `.cursorrules`, `.github/` inexistentes). Ver §11.

### 6.1 Mapa preliminar de candidatos (HIPÓTESES do planejador — a Fase 02 confirma ou derruba)

> Não é conclusão. Serve para a Fase 02 não partir do zero e para o verificador ter um gabarito mínimo. Toda linha precisa ser reconferida nas fontes.

| # | Decisão candidata | Data provável (fonte) | Janela (1º registro → último commit) | Evidências-chave | Porquê nas fontes? | Relações prováveis |
| --- | --- | --- | --- | --- | --- | --- |
| H1 | Monólito Laravel com telas server-side em Blade (sem SPA) | 2019-04-02 (ata kickoff) | 2019-04-01 `c5c258b` → `92b00f0` | `c5c258b`, `92b00f0`, ata kickoff | Sim (ata: domínio do time, prazo; alternativa Node+React descartada) | relates to API (H8) |
| H2 | PostgreSQL como banco | 2019-04-02 (ata: "o Rafael já deixou configurado") | `c5c258b` | ata kickoff, `config/database.php` | **Não** → Needs Input (motivo e alternativas) | depends on/relates to H3 |
| H3 | Isolamento multi-tenant por **um schema por clínica** | 2019-04-02 (ata) | 2019-04-02 → `47031f4` (2019-05-17) | `3b304c1`, `7a4da6a`, `797ec44`, `47031f4`; ata; `docs/ARQUITETURA.md` | Sim (LGPD, advogado; alternativa `clinica_id` descartada) | **superseded by** H14 |
| H4 | Lembretes por **e-mail** (SMTP) | 2019-04-02 (ata) / 2019-06-03 (Slack) | → `2187466` (2019-06-04) | `2187466`, Slack 2019-06-03 | Parcial (escopo do MVP) | superseded by/amended by H7? (a decidir) |
| H5 | Envio **síncrono** por comando agendado no cron (`lembretes:enviar`) | 2019-06-03 (Slack) | 2019-04-02 → `2187466` | `2187466`, `app/Console/Commands/EnviarLembretes.php` (removido em `d79772d`) | Sim ("por enquanto síncrono, são 3 clínicas") | **superseded by** H6 |
| H6 | **Fila Redis** + worker dedicado (`EnviarLembreteAgendamento`, fila `notificacoes`) | 2020-02-12 (Slack) | 2020-02-11 → `8142e75` (2020-02-27) | `e4cf1d5`, `2fb26b9`, `d79772d`, `6252025`, `8142e75` | Sim (duplicidade; alternativas database e SQS descartadas) | supersedes H5 |
| H7 | Abstração `CanalLembrete` (interface de canal) | 2020-03-10 (Slack) | → `850b301` | `850b301`, `app/Lembretes/CanalLembrete.php` | Sim ("um dia vai ter WhatsApp, deixa preparado") | depended on by H15 |
| H8 | **SMS via Twilio** como canal de lembrete | 2020-03-10 (Slack) | → `ecca671` (2020-03-16) | `8aad430`, `ecca671`, `app/Lembretes/Canais/SmsTwilio.php` | Sim (faltas 22%; alternativa "melhorar e-mail" descartada) | supersedes H4?; amended by H15 |
| H9 | API **REST** versionada na URL (`/api/v1`) no mesmo monólito | 2021-02-17 (Slack) | → `4f09b9c` (2021-03-23) | `e75f608`, `c1f87bc`, `routes/api.php` | Sim (app de loja; header descartado) | relates to H1, H10 |
| H10 | Autenticação da API com **Sanctum** (token opaco por dispositivo) | 2021-02-17 (Slack) | → `e75f608` | `4381c6b`, `e75f608`, `config/sanctum.php` | Sim (JWT descartado: revogação) | depends on H9 |
| H11 | Migração da VPS para a **AWS** (RDS, ElastiCache, balanceador) | 2021-06-07 (Slack, "terminou na sexta") | `69b2887` (2021-05-11) → `d93c79b` (2021-06-15)? | `69b2887`, `cad4e26`, `d93c79b` | **Não** → Needs Input (motivo, alternativas, data exata da decisão) | (relates to H12/H13) |
| H12 | Anexos no **S3** com URL pré-assinada | 2021-08-10 (Slack) | 2021-08-10 → `220dd2e`/`6ac7756` | `72295a3`, `1eec607`, `220dd2e` | Motivo sim (2ª instância); alternativas **não** → Needs Input | relates to H13 |
| H13 | **Sessões no Redis** | 2021-08-10 (Slack) | → `4e96d46` (2021-08-17) | `4e96d46`, `config/session.php` | Motivo sim; alternativas não → Needs Input | depends on H6? (Redis existente) |
| H14 | Schema único com **`tenant_id`** + escopo global + middleware | 2022-05-20 (ata) | 2022-04-14 (postmortem) → `827b1b7` (2022-06-28) / `d7a7363` | `396964c`, `e75b0d0`, `08fab1a`, `f60eb60`, `827b1b7`; ata; postmortem | Sim; **DIVERGÊNCIA**: ata (motivo = deploy; "não foi motivo" economia) × #geral 2023-10-17 (Helena/Thiago: "foi pra economizar no RDS") | supersedes H3; depends on H15' |
| H15' | **Criptografia de campo** (`cpf`, `notas_clinicas`) + `cpf_hash` HMAC | 2022-05-04 (e-mail, resposta do Rafael) | 2022-05-03 → `0b019de` (2022-05-24) | `1be1d22`, `98ff77d`, `1896d92`, `app/Criptografia/HashCpf.php` | Sim (DPO) | depended on by H14 |
| H16 | **WhatsApp Cloud API** como canal principal, fallback para SMS | 2023-09-12 (#geral + `16d93d2`) | 2020-03-10 (pedido) → `16d93d2` | `174d1ba`, `e1dc55f`, `16d93d2`, `app/Lembretes/CanalComFallback.php` | Sim (piloto 18%→11%; BSP descartado) | amends H8; depends on H7 |

Contagem das hipóteses: 16 (limite máximo). A Fase 02 **precisa** decidir (e registrar) entre: incluir H2; separar ou fundir H4/H5; tratar H11 como ADR com Needs Input. **Regra de desempate:** separar quando os dois aspectos tiveram destinos diferentes no histórico (CA-ADR-03 pune a fusão); cortar primeiro o candidato com menos evidência estrutural; nunca passar de 16.

**Candidatos a "não pede ADR" (hipóteses):** formatação php-cs-fixer→Pint (`d747518`, `d179407`, `97ab0bf`; #geral 2023-01-10) — guideline/ferramenta; upgrades de framework (`5f57d55`, `2069974`, `9cae2ef`, `40d1dc9`) — manutenção; POC Scout+Meilisearch revertida (`a08461f`, `0494bd3`, `8629f57` → reverts `a9de541`, `307e564`, `c99efbb`; #geral 2023-05-09 e 2023-06-06) — experimento, não estável; ajuste de `timeout/tries/backoff` dos jobs (`83763e2`; Slack 2024-03-12) — tuning; hotfix de fuso nos lembretes (`81c9949`; #geral 2022-11-08) — correção de bug; janela de deploy / "sem deploy na sexta" (postmortem; Slack 2020-02-14, 2020-11-27) — processo; remoção do canal de e-mail (`5b4aca3`) — limpeza consequente; remoção do mailhog (`9ca4b39`); extração do serviço `Disponibilidade` (`e3b2252`) — refatoração interna; evento `AgendamentoStatusAlterado` + listeners (`8aad4ed`, `9c5c3ab`, `3f24942`) — avaliar; Sentry (`2bc64ae`, `4e03756`) — avaliar; "Próximos passos" do `docs/ARQUITETURA.md` (API GraphQL, microsserviço de agenda) — nunca decididos/implementados; versão de Postgres/Redis (`ea99585`, `3962b4f`, `c83bd4a`); `composer.lock` versionado (Slack 2023-07-05); convenção de branches (Slack 2021-07-14).

## 7. Ambiente local (2026-12-08)

| Ferramenta | Situação | Observação / ação |
| --- | --- | --- |
| git | 2.56.0.windows.4 | ok |
| gh | 2.103.3, autenticado (conta ativa, protocolo ssh) | ok para leitura; push só com autorização |
| Java (Windows) | **OpenJDK 1.8.0_472** (Temurin) | **Risco R-01:** releases recentes do `plantuml.jar` podem exigir Java ≥ 11. Fase 01 testa; se falhar → bloqueio B-02 |
| Java (WSL Ubuntu) | ausente | alternativa: `sudo apt-get install -y default-jre-headless` (ação do usuário) |
| plantuml.jar | ausente | Fase 01 baixa das releases oficiais para `C:/Dev/mba/.tools/plantuml/` (fora do repo) |
| Graphviz | não verificado | `-checkonly` não precisa de Graphviz |
| docker / docker compose | **ausente** no host (Git Bash) | Rodar a app não é requisito (DICA-05); plano não depende de Docker |
| WSL | Ubuntu, WSL2, rodando | opcional para verificação em Linux |
| node/npm | presente via nvm4w (não versionado aqui) | opcional: `npx @mermaid-js/mermaid-cli` para validar Mermaid localmente |
| curl | 8.23.0 | ok para baixar o `plantuml.jar` |

## 8. Armadilhas e riscos

| DICA ou risco | Impacto | Mitigação | Fase |
| --- | --- | --- | --- |
| DICA-01 clone raso | hashes "não existem"; IA cega ao histórico | conferir `is-shallow-repository=false`; dumps do `git log` em `docs/instructions/work/` para a IA; clone limpo final **sem** `--depth` | 01, 09 |
| DICA-02 gerador de ADRs traduz status/Needs Input, muda data, não cita commit | reprova CA-ADR-02/04/09 | se usar o plugin, **adaptar** o prompt (status em inglês, `Needs Input` literal, AAAA-MM-DD, hash obrigatório); o verificador mecânico pega tradução | 02, 03, 04 |
| DICA-02 gerador de C4 parte de um FDD | diagramas genéricos/errados | entregar ao gerador o **HLD.md** + `docker-compose.yml` + lista de componentes conferida, no lugar do FDD; registrar isso no README | 07 |
| DICA-03 compilar só no fim | erro de sintaxe em massa no fim | `-checkonly` após **cada** nível | 07 |
| DICA-04 IA convincente | "porquê" inventado (ex.: alternativas para S3 como NFS/sticky session) | regra "toda frase de porquê/alternativa cita a fonte ou vira Needs Input"; subagente cético independente | 02–04 |
| Caminho citado que **nunca** foi versionado (ex.: `storage/app/anexos`, `scripts/deploy.sh` existe no histórico, `storage/framework/sessions` não deve ser citado) | reprova CA-ADR-04 | só citar entre crases caminhos aprovados por `git log main -- <caminho>`; mencionar diretórios não versionados sem crases | 03, 04, 09 |
| Hash abreviado ambíguo ou digitado errado | reprova CA-ADR-04 | copiar hashes de `git log`; `verificar-entrega.sh` roda `git cat-file -e` em todos | 03, 04 |
| Data fora da janela (ex.: data do anúncio após o último commit) | reprova CA-ADR-05 | data = data de rastro/commit citado, dentro de [1º registro, último commit que implementa]; janela registrada no mapeamento | 02–04 |
| Data da ADR em ordem diferente da numeração | reprova CA-ADR-01 | numerar **depois** de fixar todas as datas (Fase 02) | 02 |
| Registrar como ADR algo que não é matéria de ADR (Pint, upgrades, POC, tuning, bugfix) — "em nenhum status" | reprova CA-ADR-07 | regra dos 3 Es aplicada no mapeamento; esses vão para a lista de descartados | 02, 05 |
| Fusão de duas decisões numa ADR | perde cobertura (CA-ADR-03/06) | uma decisão por ADR; separar quando os destinos diferem | 02 |
| Relação só de um lado / substituída sem status Superseded | reprova CA-ADR-08 | `verificar-entrega.sh` checa reciprocidade e status | 04, 05 |
| Mermaid com seta que não existe nos metadados (ou vice-versa) / não renderiza no GitHub | reprova CA-IDX-02 | nós `ADR001`…; uma seta por par; script compara; render conferido no GitHub após o push | 05, 09 |
| HLD/C4 retratando o passado (`docs/ARQUITETURA.md` de 2019: schema por clínica, `lembretes:enviar`, SMTP, disco local, sessão em arquivo, mailhog, VPS, `scripts/deploy.sh`, GraphQL, microsserviço) ou minio (Slack 2021) em vez de s3mock (HEAD) | reprova CA-HLD-02 / CA-C4-03 | tudo conferido no código do HEAD; checklist de "extintos" no plano das Fases 06/07; o script emite AVISO | 06, 07 |
| Container esquecido (são 7 no compose + externos) | reprova CA-HLD-02 / CA-C4-03 | inventário dos serviços do `docker-compose.yml` + infra de produção dos rastros | 06, 07 |
| Contradição entre dev (compose) e produção (rastros: RDS, ElastiCache, balanceador, S3) | HLD ambíguo | HLD separa "o que o repositório prova (dev)" de "produção segundo os rastros", citando a fonte; incerteza → registrada | 06 |
| Opinião ou decisão nova em ADR | viola RST-04 | riscos e críticas vão para a seção "Riscos" do HLD | 03, 04, 06 |
| README com prompts/erros fabricados | integridade; CA-RD-03/04 | registrar prompts e erros em `history.md` **na hora**; README só copia o que está lá | todas, 08 |
| Entrega referenciando `docs/instructions/` ou `CHALLENGE.MD` | viola I3 | link do enunciado aponta para o upstream no GitHub; script checa | 08, 09 |
| Java 8 incompatível com o `plantuml.jar` atual | CA-C4-02 não verificável localmente | Fase 01 testa; fallback: JRE ≥ 11 (Windows ou WSL) — bloqueio B-02 do usuário | 01 |
| Avaliador usa `git log main -- <caminho>`: caminho deve existir no histórico **da main** | caminho só na develop reprovaria | citar apenas caminhos do código/rastros do base (existem na main) — nunca `docs/instructions/...` | 03, 04 |
| `develop` publicada no fork público expõe a Camada 1 | ref visível ao professor (I4) | premissa: **não** publicar a `develop` (pergunta P1) | 09 |
| Cota/latência de IA | atraso | fases cabem numa sessão; dumps reduzem leitura repetida | — |

## 9. Decisões e premissas

| # | Decisão | Justificativa |
| --- | --- | --- |
| DEC-01 | **Estratégia de Git A** (trabalho na `develop`, promoção por cherry-pick para a `main`). | O enunciado não exige PRs, CI, tags nem refs intermediárias; só a `main` final. Histórico linear e commits separados por camada bastam. |
| DEC-02 | Execução em **Windows nativo** (Git Bash) com verificação final opcional em WSL. | Entrega é documental; não há scripts para o avaliador rodar além de `git` e `java -jar plantuml.jar`. |
| DEC-03 | Verificador mecânico `docs/instructions/tools/verificar-entrega.sh` (Camada 1), já criado e testado pelo planejador em clone de rascunho. | Reproduz CA-ADR-01/02/04/05/08, CA-IDX-01/02/03 (parcial), CA-HLD-01/03, CA-C4-01/02, CA-RST-01/02, I1, I3. Não substitui a leitura humana (cobertura, 3 Es, qualidade do porquê). |
| DEC-04 | Formato de metadados das ADRs: lista Markdown com `- **Status:** <Accepted…>`, `- **Data:** AAAA-MM-DD`, `- **Relações:**` (termos em inglês + link relativo `ADR-NNN-....md`). Status e `Needs Input` **sempre em inglês, literais**. | Legível no GitHub, parseável pelo script, alinhado ao enunciado. |
| DEC-05 | Separação **redator × verificador** em todas as fases de conteúdo (subagentes distintos; o verificador confere cada afirmação contra a fonte). | Gera evidência real de "erros da IA detectados" (CA-RD-04) e reduz invenção (DICA-04). |
| DEC-06 | `docs/adrs/mapeamento.md` como artefato intermediário **de entrega** (permitido por REQ-1.9). | Mostra o julgamento (candidatos, janelas, 3 Es) e serve de base ao índice. Não referencia a Camada 1. |
| DEC-07 | Não rodar a aplicação (Docker ausente; não é requisito). | DICA-05. |
| DEC-08 | Plugins do professor: **não instalar** por padrão; ler os prompts no GitHub (somente leitura) e **adaptá-los** (status em inglês, Needs Input, data ISO, hashes; C4 alimentado pelo HLD em vez de FDD). | Evita mudar a configuração do Claude Code sem autorização; a adaptação é ela própria material do README. |
| DEC-09 | Ferramentas fora do repo: `C:/Dev/mba/.tools/plantuml/plantuml.jar`; clones de verificação em `C:/Dev/mba/.verify/<DESAFIO>-<timestamp>/`. | Nada de binário no escopo da entrega. |
| DEC-10 | Fases sequenciais (sem paralelismo). | Estratégia A, um único checkout; as relações entre ADRs atravessam lotes. |

## 10. Perguntas abertas (com premissa padrão)

| # | Pergunta | Premissa padrão adotada |
| --- | --- | --- |
| P1 | A `develop` (com a Camada 1) deve ser publicada no fork público? | **Não.** `develop` fica só local. Se quiser backup remoto, usar um remoto privado separado (decisão do usuário). |
| P2 | Quais ferramentas/modelos de IA o README deve declarar? | As **realmente** usadas, como registradas em `history.md` (ex.: Claude Code com o modelo exibido na sessão). Nada é declarado sem registro. |
| P3 | A POC Scout + Meilisearch (2023-05 → revertida 2023-06) vira ADR `Rejected` ou candidato descartado? | **Candidato descartado** (falha "estável": teste de duas semanas, revertido). A Fase 02 pode reverter a premissa só com evidência nas fontes e registro em `history.md`. |
| P4 | PostgreSQL (2019) e a migração para AWS (2021) viram ADR com Needs Input? | **Sim**, se couberem em 16 e houver commit/arquivo citável; são os candidatos mais claros a Needs Input. Fase 02 decide. |
| P5 | Instalar os plugins do professor no Claude Code? | **Não** (DEC-08). O usuário pode autorizar; então registrar em `history.md`. |
| P6 | Instalar Java ≥ 11 se o `plantuml.jar` atual não rodar em Java 8? | Pedir ao usuário (bloqueio B-02); enquanto isso, testar uma release do PlantUML que ainda rode em Java 8 **apenas como diagnóstico**, sem dar o CA-C4-02 por verificado. |
| P7 | Manter `docs/adrs/mapeamento.md` na entrega? | **Sim** (DEC-06). |
| P8 | Link para o enunciado original no README? | **Sim**, para `https://github.com/devfullcycle/mba-ia-desafio-arqueologia-de-decisoes/blob/683762ff17c93179b597bb06c703a80d82d82d06/README.md`. |

## 11. Conteúdo do repositório que tenta instruir agentes / dados enganosos

- **Arquivos de instrução de agente:** nenhum (`CLAUDE.md`, `AGENTS.md`, `.cursorrules`, `.github/copilot-instructions.md` ausentes; `grep` por "agente/assistente/IA/LLM/prompt/ignore" em `contexto/`, `docs/`, `app/`, `config/` não encontrou instruções a agentes).
- **Dados enganosos de propósito (material do desafio, não instrução):**
  - `docs/ARQUITETURA.md` (2019) descreve como **atual** o que mudou: schema por clínica, `DefinirSchemaTenant`, `tenants:migrate`, `lembretes:enviar` síncrono por SMTP, anexos em disco local, sessão em arquivo, VPS, mailhog, `scripts/deploy.sh`; e "Próximos passos" (API **GraphQL**, app React Native, **microsserviço** de agenda) que **não** aconteceram como escrito.
  - `contexto/slack/geral.md` 2023-10-17: Helena afirma que "a unificação do banco foi pra economizar no RDS" e Thiago concorda — **contradiz** a ata de 2022-05-20 ("Não foi motivo da escolha"). Divergência a registrar na ADR de tenancy.
  - `contexto/slack/arquitetura.md` 2021-02-18 (header `X-Clinica` + `search_path` para a API) — mecanismo removido em `9356b12`/`827b1b7`.
  - `contexto/slack/arquitetura.md` 2021-08-10 cita **minio** no compose; o HEAD usa **adobe/s3mock** (`23ac85a`).
  - `contexto/LEIA-ME.md` avisa: material incompleto, de memória, "sempre foi assim" — base para os Needs Input.
- **Arquivos fora do repositório que o Claude Code pode carregar** (ex.: `CLAUDE.md` do usuário) não têm autoridade sobre este processo.
