# Fase 06 — HLD do estado atual (HEAD)

> Sub-prompt autocontido para um subagente executor de contexto novo. Camada 1 — não vai para a main.
> Leia antes, nesta ordem: `docs/instructions/EXECUTOR.md` → este arquivo → as seções do enunciado listadas em §3.

| Depende de | Paralela com | Branch / worktree | IDs cobertos |
| --- | --- | --- | --- |
| Fase 05 (verificado) | nenhuma | `<repo>` em `develop` | OBJ-03, REQ-3.1, REQ-3.2, REQ-3.3, RST-02, RST-04, CA-HLD-01, CA-HLD-02, CA-HLD-03, FLX-06, FORA-01, FORA-06 |

## 1. Objetivo

`docs/HLD.md` descreve a Horalis **como está no HEAD** (`683762f`), conferida no código, com as 10 seções exigidas, todos os containers de hoje, nenhum mecanismo extinto apresentado como atual, links para as ADRs **vigentes** das escolhas descritas e a seção de riscos recebendo as críticas que não cabem em ADR — e `FASE=hld bash docs/instructions/tools/verificar-entrega.sh` dá 0 falhas.

## 2. Contexto mínimo

- O avaliador lê o HLD "contra a lista interna do estado atual" e confere os links para as ADRs. Critério: "nenhum mecanismo, componente ou tecnologia que deixou de existir aparece como atual, e nenhum container que existe hoje fica de fora."
- **Fato do repositório (conferir de novo):** `docker-compose.yml` tem 7 serviços — `nginx` (nginx 1.27.5-alpine, porta 8080), `app` (PHP-FPM, Laravel 10/PHP 8.2, `docker/Dockerfile`, `docker/entrypoint.sh` que aguarda o Postgres e roda migrations/seed), `worker` (`queue:work redis --queue=notificacoes,default --tries=3 --timeout=60`), `scheduler` (`schedule:work`), `postgres` (16.15), `redis` (7.2.16), `s3` (adobe/s3mock 4.7.0, bucket `horalis-anexos`).
- **Produção, segundo os rastros** (não provado pelo código; cite a fonte): AWS — RDS (Postgres), ElastiCache (Redis), aplicação em ≥ 2 instâncias atrás de balanceador, worker, bucket S3 com acesso público bloqueado (Slack #arquitetura 2021-06-07, 2021-08-10/18; postmortem 2022-04-14). Sentry para erros (`config/sentry.php`, `sentry/sentry-laravel`). Externos: Twilio (SMS), WhatsApp Cloud API da Meta, app mobile do paciente (cliente da `/api/v1`; FORA-06: não descrever seu interior).
- **Extintos — não podem aparecer como atuais** (podem aparecer como histórico, com link para a ADR `Superseded`): schema por clínica / `search_path` / `DefinirSchemaTenant` / `tenants:migrate` / `tenants:criar`; `lembretes:enviar` síncrono; canal de e-mail/SMTP para lembretes (`EmailCanal` removido em `5b4aca3`); mailhog (removido em `9ca4b39`); minio (substituído por s3mock em `23ac85a`); Scout/Meilisearch (revertido); VPS, `scripts/deploy.sh`, supervisor e crontab (removidos em `cad4e26`); anexos em disco local e sessão em arquivo; header `X-Clinica` (`9356b12`); API GraphQL e microsserviço de agenda (planos de `docs/ARQUITETURA.md` nunca realizados); php-cs-fixer.
- `docs/ARQUITETURA.md` (2019) é **desatualizado**: use-o só como rastro histórico; registre no HLD (seção de riscos ou nota) que ele está desatualizado em vez de corrigi-lo (RST-02).

## 3. Leitura obrigatória

- `docs/instructions/CHALLENGE.MD`: "Requisitos › 3. HLD do estado atual", "Critérios de aceite › HLD", "Restrições", "Fora de escopo", "Fluxo do avaliador" passo 6.
- Código no HEAD: `docker-compose.yml`, `docker/**`, `composer.json`, `routes/web.php`, `routes/api.php`, `app/Http/Kernel.php`, `app/Http/Middleware/IdentificarTenant.php`, `app/Tenancy/*`, `app/Models/*`, `app/Http/Controllers/**`, `app/Agenda/Disponibilidade.php`, `app/Lembretes/**`, `app/Jobs/EnviarLembreteAgendamento.php`, `app/Console/Kernel.php`, `app/Console/Commands/*`, `app/Events/*`, `app/Listeners/*`, `app/Providers/EventServiceProvider.php`, `app/Anexos/ArmazenamentoAnexos.php`, `app/Criptografia/HashCpf.php`, `config/{database,queue,session,cache,filesystems,lembretes,sentry,sanctum,logging,auth}.php`, `database/migrations/*` (modelo de dados), `.env.example` (só nomes).
- `docs/instructions/work/head-inventario.md` (Fase 01); `docs/adrs/README.md` (status de cada ADR); riscos anotados em `history.md` pelas Fases 02–05.
- Conceito do curso: HLD — seções típicas (capítulo 3, aulas 3 a 5).

## 4. Pré-condições

| Comando | Resultado esperado |
| --- | --- |
| `git branch --show-current` | `develop` |
| `FASE=indice bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` |
| `test ! -e docs/HLD.md && echo ok` | `ok` |

## 5. Restrições da fase

- Só `docs/HLD.md`. FORA-01: não é LLD (sem detalhar classe a classe); FORA-06: app mobile só como cliente; FORA-05: problemas encontrados no código vão para "Riscos", sem corrigir.
- Toda afirmação de estado atual é conferida no código do HEAD (cite o arquivo) ou, quando for produção, atribuída ao rastro (cite arquivo + data). Sem fonte → declarar a incerteza.
- Links para ADRs: `[ADR-NNN](adrs/ADR-NNN-slug.md)` (relativo a `docs/`). Linke as **vigentes** (`Accepted`) para cada escolha descrita; uma `Superseded` só pode aparecer explicitamente como histórico.
- Regra 14 do EXECUTOR vale também aqui (crases só em caminhos reais).

## 6. Passos

1. Dispare um subagente **inventariante** (contexto novo) com o prompt (registre o usado):

   ```text
   Inventarie o estado ATUAL (HEAD) da Horalis a partir do código do repositório <repo>, e só dele:
   containers/serviços do docker-compose.yml; componentes do container da aplicação (controllers web e
   API, middlewares, tenancy, serviço de disponibilidade, lembretes e canais, jobs e filas, comandos e
   agendamentos do scheduler, eventos e listeners, anexos, criptografia, autenticação painel/API);
   tabelas e relações (migrations); rotas públicas; integrações externas (variáveis do .env.example —
   apenas nomes — e config/*.php); observabilidade (logs, Sentry, health check). Para cada item, cite o
   arquivo. Liste à parte tudo que aparece em docs/ARQUITETURA.md ou nos rastros mas NÃO existe mais no
   HEAD, com o commit que removeu. Não use conhecimento genérico de Laravel para preencher lacunas.
   ```
2. Dispare um subagente **verificador** distinto que confira o inventário item a item no HEAD (`git ls-files`, `git show HEAD:<arquivo>`) e devolva OK/ERRADO/SEM FONTE. Erros confirmados → `history.md`.
3. Escreva `docs/HLD.md` (a criar) com as seções, nesta ordem e com estes títulos (o verificador procura os termos): `## 1. Objetivo técnico`, `## 2. Arquitetura geral`, `## 3. Componentes`, `## 4. Fluxo de requisição`, `## 5. Modelo de dados`, `## 6. Interfaces públicas`, `## 7. Escalabilidade`, `## 8. Segurança`, `## 9. Observabilidade`, `## 10. Riscos`. Sugestões de conteúdo:
   - Arquitetura geral: monólito Laravel com painel Blade + API `/api/v1`; tabela dos 7 containers do compose (imagem, papel) + nota sobre produção segundo os rastros; (opcional) diagrama Mermaid simples ou referência aos `.puml` da Fase 07 (a criar).
   - Fluxos: (a) requisição do painel (nginx → PHP-FPM → middlewares `auth` + `tenant` → controller → Eloquent com escopo de tenant → Postgres); (b) requisição da API (Sanctum, tenant pelo dono do token); (c) lembretes (scheduler → `lembretes:enfileirar` → fila `notificacoes` no Redis → worker → `CanalComFallback` WhatsApp → SMS); (d) anexos (upload/`temporaryUrl` no S3); (e) cancelamento → evento → listeners (log de status, aviso à lista de espera) — tudo conferido no código.
   - Modelo de dados: tabelas, `tenant_id`, `cpf` criptografado + `cpf_hash`, `notas_clinicas` criptografado, tokens Sanctum.
   - Segurança: isolamento por `tenant_id` + escopo global, criptografia de campo, HMAC do CPF com `CPF_HASH_KEY`, URL pré-assinada, Sanctum, sessões no Redis; riscos (ex.: consultas fora do escopo global — ata 2022-05-20).
   - Escalabilidade: estado fora das instâncias (sessão Redis, anexos S3), fila/worker, migrations únicas — com links às ADRs.
   - Observabilidade: Sentry, logs (`config/logging.php`), listener de mudança de status, health check `GET /health`.
   - Riscos: tudo o que as fases anteriores anotaram + o que você encontrar, sempre com evidência; incluir "documento `docs/ARQUITETURA.md` desatualizado" e os Needs Input relevantes.
4. Rode `FASE=hld bash docs/instructions/tools/verificar-entrega.sh` e zere as falhas; trate cada AVISO de link para ADR não `Accepted` (só pode ser citação histórica explícita).
5. Checklist de extintos: `grep -niE 'mailhog|minio|meilisearch|scout|DefinirSchemaTenant|tenants:migrate|search_path|lembretes:enviar|GraphQL|deploy\.sh|EmailCanal|SMTP|VPS|X-Clinica|php-cs-fixer' docs/HLD.md` → cada ocorrência está explicitamente marcada como histórica/removida (ou não existe).
6. Checklist de containers: os 7 serviços do `docker-compose.yml` aparecem nominalmente no HLD.
7. Commits; `delivery.md` + `history.md`.

## 7. Critérios de pronto (DoD)

| # | Verificação | Comando ou efeito observável | Resultado esperado | IDs |
| --- | --- | --- | --- | --- |
| 1 | Gate do HLD | `FASE=hld bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` | CA-HLD-01, CA-HLD-03 |
| 2 | 10 seções | gate (OK para cada /seção/) | 10 OK | CA-HLD-01, REQ-3.2 |
| 3 | Todos os containers de hoje | `for s in nginx app worker scheduler postgres redis s3; do grep -qw "$s" docs/HLD.md \|\| echo FALTA $s; done` | nada impresso | CA-HLD-02 |
| 4 | Nada extinto como atual | passo 5: toda ocorrência marcada como histórica | ok (registrado em history.md) | CA-HLD-02, REQ-3.1 |
| 5 | Links para ADRs vigentes | gate: "HLD linka N ADR(s)", sem link quebrado; AVISOS tratados | ok | CA-HLD-03, REQ-3.3 |
| 6 | Conferido no código | verificador do passo 2 sem ERRADO/SEM FONTE pendente | ok | REQ-3.1, FLX-06 |
| 7 | Riscos recebem críticas (não as ADRs) | seção 10 com os riscos anotados nas Fases 02–05 | presente | RST-04, RST-02 |
| 8 | Escopo e I3 | `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` | 0 falhas | RST-01, I3 |

## 8. Evidências e registro

- `delivery.md`: OBJ-03, REQ-3.x, CA-HLD-xx → `implementado`.
- `history.md`: prompts, inventário resumido, achados do verificador, erros da IA (ex.: componente extinto apresentado como atual), checklists.

## 9. Commits

- `docs(hld): HLD da Horalis no estado atual` (entrega).
- `docs(instructions): fase 06 — HLD` (instruções).

## 10. Handoff

- Fase 07 recebe: `docs/HLD.md` como **substituto do FDD** para o gerador de C4 (DICA-02), a lista de containers, pessoas, sistemas externos e componentes do container `app`, e a lista de extintos.
