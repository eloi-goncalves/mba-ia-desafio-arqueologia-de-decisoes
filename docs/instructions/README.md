# Instruções de execução — mba-ia-desafio-arqueologia-de-decisoes

> **Camada 1 — não vai para a `main`.** Este diretório (`docs/instructions/`) existe só na `develop`. Nenhum arquivo de entrega pode referenciá-lo (I3).

## 1. Desafio

- **Nome:** Arqueologia de Decisões: Reconstruindo o Porquê de um Legado com IA.
- **Módulo:** Design Docs com IA.
- **Objetivo:** reconstruir, a partir do código, do histórico Git e de rastros incompletos, as decisões arquiteturais da Horalis (ADRs MADR 2019–2025 + índice com linha do tempo, grafo Mermaid e descartados), o HLD e o C4 (C1–C3, PlantUML) do sistema de hoje, e um README do processo com a IA — sem inventar nada.
- **Tipo de entrega:** documental + relato de processo. Só mudam `docs/adrs/**`, `docs/HLD.md`, `docs/c4/**` e `README.md`.

## 2. Autoridade e precedência

1. `docs/instructions/CHALLENGE.MD` (cópia da plataforma) — **autoridade declarada**;
2. enunciado versionado no `COMMIT_BASE`: `git show 683762ff17c93179b597bb06c703a80d82d82d06:README.md` — fornece a estrutura (títulos, crases, blocos de código) que o `CHALLENGE.MD` perde.

Some as duas; em conflito real de conteúdo, vale o `CHALLENGE.MD` (nenhum conflito encontrado — ver `00-analise.md` §2). Dentro do enunciado, Critérios de aceite, Fluxo do avaliador e Restrições prevalecem sobre o texto narrativo. O enunciado prevalece sobre estes planos.

## 3. Estado verificado do repositório (2026-12-08)

| Item | Valor |
| --- | --- |
| Caminho | `C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes` |
| Branches | `main` (local) = `origin/main`; nenhuma outra |
| Remote | `origin` → `https://github.com/eloi-goncalves/mba-ia-desafio-arqueologia-de-decisoes.git` (fork **público** de `devfullcycle/mba-ia-desafio-arqueologia-de-decisoes`) |
| Tags | nenhuma |
| **COMMIT_BASE** | `683762ff17c93179b597bb06c703a80d82d82d06` ("docs: enunciado do desafio", 2026-11-26) — igual ao `main` do upstream; sem commits do aluno |
| Histórico | 163 commits, linear (sem merges), 2019-04-01 → 2025-11-18 (+ export de contexto 2026-10-09 e enunciado 2026-11-26); clone **não** raso |
| Stack | PHP 8.2 / Laravel 10, Sanctum, Postgres 16, Redis 7.2, S3 (s3mock em dev), Sentry; compose com 7 serviços (`nginx`, `app`, `worker`, `scheduler`, `postgres`, `redis`, `s3`) |
| Particularidades | `README.md` da raiz é o enunciado (será substituído na Fase 08); rastros em `contexto/`, `docs/ARQUITETURA.md` (2019, desatualizado), `docs/postmortems/`; nenhum `CLAUDE.md`/`AGENTS.md` no repo; `.gitattributes` força LF |

## 4. Estratégia de Git: **A** (develop + cherry-pick)

- Justificativa: o enunciado não exige PRs, CI, tags nem estados intermediários da `main` — só a `main` final com a entrega e o base como ancestral (ver `00-analise.md` DEC-01).
- `develop`: branch de trabalho, checkout em `<repo>`, histórico linear, com commits de instruções (`docs/instructions/**`) e de entrega **separados** (I6).
- `main`: recebe, na Fase 09 e só com autorização, os commits de entrega por cherry-pick (receita no plano da Fase 09). Nenhum worktree extra.
- A `develop` **não** é publicada (premissa P1).
- Verificador mecânico: `docs/instructions/tools/verificar-entrega.sh` (uso no cabeçalho do script e no `EXECUTOR.md`).

## 5. Fases

| Fase | Foco | IDs cobertos | Depende de | Paralela com | Status |
| --- | --- | --- | --- | --- | --- |
| [01](plans/phase-01-reconhecimento-e-ferramentas.md) | Reconhecimento executável, PlantUML/Java, dossiê de fontes | OBJ-06, TEC-04/05/06, RST-03, CA-RST-01/02, FLX-01, DICA-01/02/03/05 | B-01 | — | pendente |
| [02](plans/phase-02-mapeamento-de-decisoes.md) | Mapeamento de candidatos, janelas, 3 Es, numeração congelada | OBJ-01, REQ-1.1/1.3/1.6/1.7/1.8/1.9, REQ-2.3, RST-04, CA-ADR-03/05/06/07/09/10, FLX-04, DICA-04 | 01 | — | pendente |
| [03](plans/phase-03-adrs-2019-2021.md) | ADRs 2019–2021 (redator × verificador) | OBJ-01, REQ-1.1–1.7, TEC-01, RST-02/04, CA-ADR-02/03/04/05/09/10, FLX-03, DICA-02/04 | 02 | — | pendente |
| [04](plans/phase-04-adrs-2022-2025-e-relacoes.md) | ADRs 2022–2025, relações recíprocas, gate completo das ADRs | OBJ-01, REQ-1.1–1.8, CA-ADR-01…10, FLX-02/03/04/09 | 03 | — | pendente |
| [05](plans/phase-05-indice-adrs.md) | Índice: linha do tempo, Mermaid, descartados | OBJ-02, REQ-2.1/2.2/2.3, TEC-02, CA-IDX-01/02/03, CA-ADR-07, FLX-05 | 04 | — | pendente |
| [06](plans/phase-06-hld-estado-atual.md) | HLD do HEAD | OBJ-03, REQ-3.1/3.2/3.3, RST-02/04, CA-HLD-01/02/03, FLX-06, FORA-01/06 | 05 | — | pendente |
| [07](plans/phase-07-c4-plantuml.md) | C4 C1/C2/C3 em PlantUML, `-checkonly` por nível | OBJ-04, REQ-4.1/4.2/4.3, TEC-03/04, CA-C4-01/02/03, FLX-07, DICA-02/03, FORA-02 | 06 | — | pendente |
| [08](plans/phase-08-readme-processo.md) | README do processo (substitui o enunciado) | OBJ-05, REQ-5.1/5.2, CA-RD-01…05, ENT-02/03, FLX-08, TEC-06 | 07 | — | pendente |
| [09](plans/phase-09-verificacao-final-e-publicacao.md) | Clone limpo + Fluxo do avaliador + invariantes + promoção/publicação | ENT-01/02, CA-RST-01/02, CA-ADR-01/04/05, CA-IDX-02, CA-C4-02, FLX-01…09, I1–I7 | 08 | — | pendente |

Sem paralelismo (DEC-10): um único checkout na estratégia A e relações entre ADRs que atravessam lotes.

## 6. Protocolo de execução

Prompt de orquestração, pronto para colar numa sessão **nova** (Claude Code aberto em `C:/Dev/mba` ou `C:/Dev/mba/challengs`, nunca de dentro do repositório):

```text
ultrathink. Você é o orquestrador da execução do desafio mba-ia-desafio-arqueologia-de-decisoes. Leia C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes/docs/instructions/README.md,
EXECUTOR.md e delivery.md. Você não implementa nada: delega, confere e registra.
1. Escolha a próxima fase "pendente" cujas dependências estão "verificado". Fases marcadas como paralelas
   podem rodar juntas, cada uma no seu worktree.
2. Para cada fase, dispare um subagente executor de contexto novo (nunca um fork do seu contexto) com:
   "Leia C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes/docs/instructions/EXECUTOR.md e execute integralmente
   C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes/docs/instructions/plans/phase-NN-<slug>.md. Ao final, devolva o relatório da regra 12 do EXECUTOR.md."
3. Quando ele terminar, dispare um subagente verificador, também de contexto novo e diferente do executor.
   Ele só roda a seção "Critérios de pronto" do plano e devolve PASS/FAIL por item, com evidência, sem corrigir nada.
4. FAIL: dispare um novo executor com os achados (no máximo 2 ciclos). Se persistir, pare e reporte ao usuário.
5. PASS: marque os IDs como "verificado" em delivery.md, atualize a tabela de fases do README e registre
   em history.md, num commit só de instruções.
6. Pare ao fim de cada fase e reporte ao usuário, a menos que ele tenha autorizado execução contínua.
   Nunca execute uma ação da tabela Autorizações sem a marca de autorizado.
7. Concluídas todas as fases, peça a auditoria independente numa sessão nova:
   "ultrathink. Leia e execute C:/Dev/mba/ANALYZER.MD com DESAFIO=mba-ia-desafio-arqueologia-de-decisoes".
   Havendo pendências, rode C:/Dev/mba/PROMPT.MD com DESAFIO=mba-ia-desafio-arqueologia-de-decisoes MODO=REPLANEJAR.
```

Observação específica: os "erros da IA" que o README de entrega exige (≥ 2) saem dos achados reais dos verificadores (passo 3 do protocolo e verificadores internos das fases). O orquestrador garante que cada FAIL/achado confirmado seja registrado em `history.md` na hora.

## 7. Autorizações (I7)

| # | Ação | Comando | Fase | Autorizado em (data) ou pendente |
| --- | --- | --- | --- | --- |
| A1 | Criar a branch `develop` a partir da `main` (pré-requisito B-01; pode ser feito pelo próprio usuário) | `git -C C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes switch -c develop` | antes da 01 | pendente |
| A2 | Promover a entrega para a `main` local (cherry-pick dos commits de entrega) | `git switch main` + receita do passo 2 do plano da Fase 09 + `git switch develop` | 09 | pendente |
| A3 | Publicar a `main` no fork público (fast-forward, sem `--force`) | `git -C C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes push origin main` | 09 | pendente |
| A4 | (Opcional, não recomendado — P1) publicar a `develop` | `git push origin develop` | — | pendente (premissa: não fazer) |
| A5 | (Opcional — P5) instalar plugins do professor no Claude Code | `/plugin install <plugin>@fullcycle-claude-marketplace` | 01–07 | pendente (premissa: não fazer) |

## 8. Pré-requisitos e bloqueios

| # | Bloqueio / pré-requisito | Ação que resolve | Quem | Fase |
| --- | --- | --- | --- | --- |
| B-01 | Não existe a branch `develop` | A1; depois `git add docs/instructions && git commit -m "docs(instructions): plano de execução inicial"` | usuário | antes da 01 |
| B-02 | (potencial) Java 1.8 no Windows pode não rodar o `plantuml.jar` da release atual; WSL sem Java | Fase 01 testa. Se falhar: instalar JRE ≥ 11 (ex.: `winget install EclipseAdoptium.Temurin.21.JRE`) ou, no WSL, `sudo apt-get install -y default-jre-headless` | usuário | 01 (bloqueia 07 e 09) |
| B-03 | Docker ausente no host | **Não bloqueia** (rodar a app não é requisito — DICA-05) | — | — |
| B-04 | Confirmação visual do Mermaid no GitHub depende do push (A3) | autorizar A3 ou o usuário confere a página após publicar | usuário | 09 |

Perguntas abertas e premissas: `00-analise.md` §10 (P1–P8).
