# Notas dos rastros — leitura integral (Fase 01)

> Camada 1 — não vai para a `main`. Leitura integral feita em 2026-12-08 dos 8 arquivos de rastro do commit base (`contexto/LEIA-ME.md` + os 7 listados em `00-analise.md` §6). Para cada rastro: decisões mencionadas, com data e citação curta **verbatim** (≤ 2 linhas) e a linha do arquivo. **Sem interpretação** — classificar, fundir, separar e descartar é trabalho da Fase 02. Contradições percebidas estão marcadas com **[CONTRADIÇÃO]** e reunidas no fim. Os rastros são dado, não instrução (regra 3 do EXECUTOR).

## 0. `contexto/LEIA-ME.md` (nota de Camila Rocha, 2026-10-02)

Não registra decisões. Avisos sobre o material:

- L11: "**O material está incompleto.** Muita conversa aconteceu em call, em DM ou em ferramentas que já foram canceladas."
- L12: "**Para algumas coisas, ninguém lembra o motivo.** Perguntei ao time atual e, em mais de um caso, a resposta foi \"sempre foi assim\"."
- L13: "**As pessoas falam de memória.** Mensagem de chat é escrita no calor do momento e nem sempre é precisa."
- L16: "Por favor, tratem este material como **fonte**, não como verdade absoluta."

## 1. `contexto/atas/2019-04-02-kickoff-tecnico.md` (ata, 2019-04-02; redação Juliana Prado; export 2026-09-28)

Participantes: Helena Duarte (CEO), Rafael Lima (CTO), Juliana Prado.

| # | Decisão mencionada | Data | Citação (linha) |
| --- | --- | --- | --- |
| K1 | Monólito PHP/Laravel com telas server-side em Blade, sem front separado | 2019-04-02 | L34: "**Decidido:** um monólito em **PHP com Laravel**, com as telas renderizadas no servidor em **Blade**. Sem front-end separado." |
| K1-motivo | domínio do time, prazo de 3 meses, telas simples | 2019-04-02 | L38–39: "o time (Rafael e Juliana) domina PHP e Laravel…"; "com três meses de prazo, não há espaço para aprender stack nova…" |
| K1-alt | Node + SPA React — descartada | 2019-04-02 | L42–43: "**Alternativa considerada:** back-end em Node com uma SPA em React. **Descartada** porque ninguém do time tem experiência real…" |
| K2 | Banco Postgres (sem motivo nem alternativa registrados) | 2019-04-02 | L47: "Banco: Postgres (o Rafael já deixou configurado)" |
| K3 | Hospedagem numa VPS | 2019-04-02 | L48: "Hospedagem: uma VPS contratada pelo Rafael; ele cuida do servidor e dos backups." |
| K4 | E-mail via SMTP do provedor da VPS "por enquanto" | 2019-04-02 | L49: "Envio de e-mail: SMTP do provedor da VPS por enquanto." |
| K5 | Lembretes por comando agendado no cron | 2019-04-02 | L50: "Lembretes: comando agendado no cron (detalhes com a Juliana)." |
| K6 | Repositório GitHub, `main` protegida, revisão de código | 2019-04-02 | L51: "Repositório no GitHub, branch `main` protegida, revisão de código entre Rafael e Juliana." |
| K7 | Isolamento multi-tenant: um schema por clínica | 2019-04-02 | L57: "**Decidido:** isolamento por **um schema por clínica** no banco. Cada clínica ganha seu próprio schema (`clinica_<slug>`)…" |
| K7-motivo | LGPD / orientação do advogado (Dr. Otávio) | 2019-04-02 | L55: "…ele recomendou que os dados de cada clínica fiquem isolados uns dos outros da forma mais forte que for viável…" |
| K7-alt | coluna `clinica_id` em banco único — descartada | 2019-04-02 | L59–60: "**Alternativa considerada:** banco único com uma coluna `clinica_id`… **Descartada** pelo risco de vazamento de dados entre clínicas…" |
| K7-conseq | migrations em todos os schemas e criação de schema por clínica nova | 2019-04-02 | L62: "Rafael observou que vai ser preciso um jeito de rodar as migrations em todos os schemas e de criar o schema…" |
| K8 | Escopo do MVP: lembrete por e-mail; fora: app do paciente, pagamento, prontuário, convênios | 2019-04-02 | L25: "lembrete do atendimento para o paciente por e-mail;" · L30: "Ficaram fora do MVP: app para o paciente, pagamento online, prontuário completo e integração com convênios." |

Datas em dd/mm sem ano no texto (prazos): 05/04, 09/04, 10/04, 10/05, 12/04, 26/04.

## 2. `contexto/atas/2022-05-20-reuniao-tenancy.md` (ata Notion, 2022-05-20; redação Marcos Teixeira; export 2026-09-28)

Participantes: Rafael Lima, Juliana Prado, Marcos Teixeira, Thiago Fonseca, Beatriz Nogueira.

| # | Decisão mencionada | Data | Citação (linha) |
| --- | --- | --- | --- |
| T0 | Origem: ação do postmortem de 12/04/2022 | 2022-05-20 | L12: "Reunião para cumprir a ação \"Avaliar o modelo de multi-tenancy (responsável: Rafael)\" do postmortem do deploy de 12/04/2022…" |
| T-alt-a | Manter schema por clínica com migrations paralelas — descartada | 2022-05-20 | L25: "Juliana apresentou um protótipo…" · L27: "**Descartada.** Só reduz o tempo; não muda a natureza do problema." |
| T-alt-b | Um banco por clínica — descartada | 2022-05-20 | L33: "**Descartada.** Piora o problema de migração (seriam 380 bancos…)" |
| T-alt-c | Schema único com RLS do Postgres — descartada | 2022-05-20 | L39: "**Descartada**, por dois motivos:" · L41: "conflita com o pool de conexões…"; L42: "ninguém do time domina RLS." |
| T1 | Escolhida: schema único com `tenant_id` + escopo global (`BelongsToTenant`) + middleware; fim do `tenants:migrate` | 2022-05-20 | L55: "**Escolhida.** A migration passa a rodar uma vez só, independentemente do número de clínicas, e o deploy deixa de ter estado misto…" |
| T1-desenho | trait, escopo, middleware, jobs com `tenant_id` no payload | 2022-05-20 | L51–52: "uma trait nos models (`BelongsToTenant`) aplica um escopo global…"; "um middleware identifica a clínica do usuário logado (ou do token, na API)…" |
| T1-riscos | consulta fora do escopo global; separação física deixa de existir | 2022-05-20 | L59: "uma consulta que fuja do escopo global (SQL cru, `DB::table`, `withoutGlobalScopes`) pode trazer dados de outra clínica." |
| T1-não-motivo | economia de RDS explicitamente **não** foi motivo | 2022-05-20 | L62: "…provavelmente dá para usar uma instância de RDS menor depois da migração. **Não foi motivo da escolha**; Rafael pediu para não vender a mudança internamente como economia, porque o motivo é o deploy." |
| T2 | Condição: criptografia de campos antes da unificação (`encrypted` em `cpf` e `notas_clinicas`; `cpf_hash` HMAC-SHA256) | 2022-05-20 | L66: "A unificação só começa depois que estiver em produção a criptografia de campos pedida pela DPO no e-mail de 03/05:" · L69: "coluna `cpf_hash` (HMAC-SHA256 com chave própria) para a busca por CPF;" |
| T2-estado | casts e `cpf_hash` em produção desde 17/05 | 2022-05-20 | L72: "Os casts e o `cpf_hash` já estão em produção desde 17/05 (Rafael e Juliana)." |
| T3 | Plano: responsáveis/prazos (2022-05-27, 2022-06-10, 2022-06-14, 2022-06-17); janela de migração num sábado, previsão fim de junho | 2022-05-20 | L85: "Janela de migração em produção (sábado, fora do horário comercial) e plano de volta…" |

## 3. `contexto/emails/2022-05-03-dpo-criptografia.md` (e-mails 2022-05-03 e 2022-05-04; export 2026-09-30)

| # | Decisão / orientação mencionada | Data | Citação (linha) |
| --- | --- | --- | --- |
| E1 | DPO: CPF e notas clínicas criptografados campo a campo se os dados forem unificados | 2022-05-03 | L16: "**1. Notas clínicas e CPF precisam de criptografia em nível de campo.**" |
| E2 | DPO: criptografia em repouso do RDS não basta | 2022-05-03 | L19: "**2. A criptografia em repouso do banco gerenciado não basta.**" |
| E3 | DPO: hash com chave para busca por CPF, chave fora do banco | 2022-05-03 | L23: "…sugiro guardar ao lado dele uma espécie de \"impressão digital\" do CPF: um valor calculado a partir do número com uma chave secreta…" |
| E4 | DPO: unificar só depois da criptografia em produção | 2022-05-03 | L25–26: "**4. Unificar só depois que isso estiver pronto.**" |
| E5 | Rafael aceita: criptografia + hash antes de qualquer unificação | 2022-05-04 | L52: "Vamos fazer a criptografia de CPF e notas clínicas antes de qualquer unificação, com o hash para a busca por CPF do jeito que você descreveu." |
| E6 | Encaminhamento ao time; levar à reunião do dia 20 | 2022-05-04 | L65: "…e só depois disso a gente mexe na estrutura do banco. Vou levar isso para a reunião do dia 20." |

Remetente/destinatários: Paula Mendes (DPO, consultoria externa) → Rafael Lima, Helena Duarte; resposta de Rafael (cc Helena); encaminhamento a Juliana, Marcos, Thiago, Beatriz.

## 4. `contexto/slack/arquitetura.md` (#arquitetura, 2019-05-14 → 2025-03-11; export 2026-09-29)

| # | Decisão mencionada | Data | Citação (linha) |
| --- | --- | --- | --- |
| A1 | Schema por clínica funcionando (`search_path`, `tenants:migrate`) | 2019-05-14 | L5–6: "o middleware de clínica tá setando o search_path certinho…" · "o `tenants:migrate` também tá rodando, roda tudo de database/migrations/tenant em cada schema" |
| A2 | Lembrete por e-mail via `lembretes:enviar` no cron a cada 10 min, síncrono | 2019-06-03 | L7: "lembrete por e-mail pronto. comando `lembretes:enviar` no cron a cada 10 min…" · L8: "por enquanto síncrono mesmo, são 3 clínicas" |
| A3 | MVP no ar | 2019-07-01 | L9: "MVP no ar pras três parceiras." |
| A4-problema | Lembretes duplicados: execução de 14 min sobrepõe a seguinte | 2020-02-11 | L14: "olhei o log e o `lembretes:enviar` ontem às 18h levou 14 min pra rodar" |
| A4-paliativo | `withoutOverlapping` junto com tirar o envio do comando | 2020-02-11 | L19: "então vamos tirar o envio de dentro do comando, e o withoutOverlapping entra junto" |
| A4-alt | Opções de fila: database, redis, sqs; database descartado (polling/lock no Postgres, schema); SQS descartado (não estão na AWS) | 2020-02-12 | L23: "opções que eu vi: driver database, redis, sqs" · L25: "database eu não queria. o worker fica fazendo polling e lock na tabela jobs…" · L28: "não vou abrir conta na aws só pra ter fila." |
| A4 | Fila Redis + worker dedicado; `lembretes:enfileirar`; job `EnviarLembreteAgendamento` na fila `notificacoes` | 2020-02-12 | L31: "fechado: redis + worker dedicado. o comando vira `lembretes:enfileirar`…" · L32: "job `EnviarLembreteAgendamento`, na fila `notificacoes`." |
| A4-trava | lock no cache por agendamento contra duplicidade | 2020-02-12 | L35: "boa, dá pra fazer com um lock no cache por agendamento" |
| A4-prod | fila em produção, container `worker` com supervisor | 2020-02-17 | L42: "fila no ar. worker rodando no container `worker`, com supervisor reiniciando se cair" |
| P1 | Prática: não fazer deploy na sexta | 2020-02-14; 2020-11-27; 2021-08-13 | L40: "sexta 15h30? nem pensar kkk segunda de manhã" |
| A5-problema | Faltas 22% com e-mail | 2020-03-10 | L47: "a Odonto Vila Mariana mediu, faltas subiram pra 22% em fevereiro" |
| A5-alt | Continuar só no e-mail e melhorar texto/horário — rejeitado | 2020-03-10 | L51: "não dá pra continuar só no e-mail e melhorar o texto/horário?" · L53: "ficar só no e-mail não resolve as faltas. vamos de SMS" |
| A5 | SMS via Twilio | 2020-03-10 | L54: "provedor externo, não vou inventar nada. olhei o Twilio, API simples e tem número brasileiro" |
| A6 | Interface `CanalLembrete`; e-mail e SMS como implementações | 2020-03-10 | L55: "e um dia vai ter WhatsApp, deixa preparado" · L56: "cria uma interface `CanalLembrete` com `enviar($paciente, $mensagem)`, e o e-mail vira só uma implementação dela" |
| A6-config | um canal para todos, configurado no `.env` | 2020-03-10 | L59: "por enquanto simples: um canal pra todo mundo, configurado no .env" |
| A5-prod | SMS em produção | 2020-03-16 | L65: "SMS em produção nas 3 parceiras primeiro." |
| A7 | API no mesmo monólito, `routes/api.php` | 2021-02-17 | L83: "tudo blade. a api mora no mesmo monolito, em routes/api.php" |
| A8 | REST com versão na URL (`/api/v1`); header descartado | 2021-02-17 | L84: "proposta: REST com a versão na URL, `/api/v1/...`. app de loja não dá pra forçar atualização…" · L87: "até seria, mas na URL é mais fácil de enxergar no log e de rotear." · L88: "vai de URL. simples" |
| A9 | Sanctum, token opaco por dispositivo; JWT (`tymon/jwt-auth`) descartado pela revogação | 2021-02-17 | L91: "jwt stateless é chato de revogar." · L93: "o Sanctum resolve: token opaco guardado no banco, revogar é apagar a linha" · L95: "fechado: REST, /api/v1, Sanctum com um token por dispositivo" |
| A9-tenant | tokens no schema da clínica; header `X-Clinica` | 2021-02-18 | L97: "no schema da clínica. o app manda o slug da clínica no login e no header X-Clinica, e o middleware ajusta o search_path antes do sanctum" |
| A8-prod | `/api/v1` em produção | 2021-03-24 | L102: "/api/v1 em produção." |
| A10 | Migração VPS → AWS (RDS, ElastiCache, app e worker) concluída "na sexta" — **sem motivo nem alternativas** | 2021-06-07 | L107: "a migração da VPS pra AWS terminou na sexta. RDS, ElastiCache, aplicação e worker rodando lá. a VPS desliga dia 30" |
| P2 | Convenção de branch `feat/`, `fix/` | 2021-07-14 | L111: "feat/ e fix/. mas ninguém segue muito kkk" |
| A11-problema | 2ª instância atrás do balanceador: anexos em disco local e sessão em arquivo quebram | 2021-08-10 | L118: "anexo vai pra storage/app/anexos, disco local do servidor." · L120: "sessão também tá em arquivo, storage/framework/sessions." |
| A11 | Anexos no S3 com URL pré-assinada (`temporaryUrl`) | 2021-08-10 | L123: "anexos vão pro S3. download por URL pré-assinada (`temporaryUrl`), expirando em poucos minutos." |
| A12 | Sessão no Redis (ElastiCache existente) | 2021-08-10 | L124: "e no mesmo movimento a sessão vai pro Redis, que a gente já tem no ElastiCache" · L128: "sessão é só SESSION_DRIVER=redis…" |
| A11-dev | S3 local no compose de dev = **minio**; comando de cópia | 2021-08-10 | L127: "e eu o disco s3 (minio no compose de dev) e um comando pra copiar o que já tá em storage/app/anexos" |
| A11-prod | anexos copiados (~41 mil), sessão no Redis, duas instâncias | 2021-08-18 | L133: "anexos copiados (uns 41 mil arquivos), sessão no redis, duas instâncias de volta no balanceador" |
| A13 | Incidente: `tenants:migrate` ~50s × 380 schemas | 2022-04-12 | L142–143: "uns 50s por schema" · "são 380 schemas... 380 x 50s dá mais de 5 horas" |
| A13-ação | `tenants:migrate` registra tempo por schema | 2022-04-20 | L147: "ação do postmortem feita: o `tenants:migrate` agora registra no log quanto cada schema levou" |
| A14 | Ata da reunião de tenancy no Notion | 2022-05-20 | L148: "ata da reunião de hoje tá no Notion, com os responsáveis." |
| A14-prod | Janela de sábado (unificação) concluída | 2022-06-27 | L149: "janela de sábado concluída, contagens batendo em todas as tabelas." |
| P3 | Congelamento de deploy de fim de ano | 2022-12-15 | L153: "sexta é o último deploy do ano, depois só hotfix até 9/1" |
| U1 | Upgrade Laravel 10 + PHP 8.2 em staging; `composer.lock` passa a ser versionado | 2023-07-05 | L156: "laravel 10 + php 8.2 rodando em staging." · L158: "nada, só dependência. e o composer.lock vai passar a ser versionado" |
| A8-reafirma | app 3.0 continua em `/api/v1` | 2023-08-01 | L159: "o app 3.0 continua usando /api/v1, não precisou de v2" |
| J1 | Ajuste de `timeout`/`tries`/`backoff` do job e do worker (Twilio instável) | 2024-03-12 | L166: "vou ajustar no `EnviarLembreteAgendamento`: `$timeout = 30`, `$tries = 3` e `$backoff` de 30, 120 e 300 segundos" · L167: "e no worker `--tries=3 --timeout=60`" |
| D1 | Compose de dev espera o Postgres e roda migrate e seed | 2025-03-11 | L179: "compose de dev agora espera o postgres e roda migrate e seed sozinho na primeira subida" |

Eventos de pessoas (contexto): Thiago entra 2021-06-07 (L105); Rafael sai 2024-06-28 (L173); Camila entra 2024-08-05 (L176).

## 5. `contexto/slack/geral.md` (#geral, 2022-01-10 → 2025-07-22; export 2026-09-29; "recorte de 2022 em diante")

| # | Decisão mencionada | Data | Citação (linha) |
| --- | --- | --- | --- |
| G1 | Incidente do deploy (comunicação) | 2022-04-12 | L11: "sim, é o deploy de hoje. migration ainda rodando." |
| G2 | Hotfix de fuso nos lembretes (UTC × Brasília), atribuído à reescrita do comando na unificação | 2022-11-08 | L30–31: "no `lembretes:enfileirar` a comparação de horário tá sendo feita em UTC" · L32–33: "isso veio na reescrita do comando na unificação, em junho?" / "veio." |
| G3 | Troca do php-cs-fixer pelo Pint (`pint.json`) + commit de formatação | 2023-01-10 | L49: "troquei o php-cs-fixer pelo Pint (o formatador oficial do laravel). config fica no pint.json na raiz" |
| G4 | POC de busca com Scout + Meilisearch por duas semanas | 2023-05-09 | L66: "o Thiago e eu queremos testar a busca com Laravel Scout + Meilisearch" · L71: "ok, mas é teste. duas semanas e a gente decide" |
| G4-incidente | Meilisearch reiniciou e perdeu atualizações | 2023-05-24 | L75: "o meilisearch reiniciou de madrugada e as atualizações daquela hora se perderam." |
| G4-fim | POC não compensou; três reverts | 2023-06-06 | L76: "resultado do teste da busca: não compensou" · L80: "revertido: três reverts na main, sai o Scout, o meilisearch do compose e a busca nova" |
| G5 | WhatsApp como canal principal, SMS fallback, só com `aceita_whatsapp` | 2023-09-12 | L85: "anúncio: a partir de hoje o WhatsApp é o canal principal dos lembretes em todas as clínicas. SMS fica de fallback" · L86: "o whatsapp só vai pra paciente com `aceita_whatsapp` marcado." |
| G5-motivo | piloto: faltas 18% → 11% | 2023-09-12 | L87: "números do piloto (40 clínicas, julho e agosto): faltas caíram de 18% pra 11%" |
| G5-desenho | mais uma implementação de `CanalLembrete`, com cadeia whatsapp → sms | 2023-09-12 | L90: "entrou como mais uma implementação do `CanalLembrete`, com uma cadeia que tenta o whatsapp e cai pro sms." |
| G5-alt-1 | ficar só no SMS — rejeitado (custo, leitura) | 2023-09-12 | L94: "o SMS é o 18% do piloto. é caro por mensagem e paciente lê muito menos que whatsapp" |
| G5-alt-2 | BSP — rejeitado (custo adicional, intermediário com dados) | 2023-09-12 | L96: "olhamos dois BSPs. cobram por mensagem em cima do que a meta já cobra, e seria mais um intermediário guardando dado de paciente" |
| G6 | **Motivo da unificação = economia de RDS** (Helena; Thiago confirma) | 2023-10-17 | L103: "a unificação do banco foi pra economizar no RDS" · L104: "sim, a conta caiu bastante depois disso" |
| P4 | Congelamento de deploy de fim de ano | 2024-12-13 | L124: "congelamento de deploy de 20/12 a 6/1, só hotfix" |

Eventos de pessoas: Juliana sai 2023-12-19 (L109); Rafael sai 2024-06-28 (L118); Camila entra 2024-08-05 (L120). Contexto de negócio: 380 clínicas em 2022 (outros rastros); 900 clínicas ativas em 2025-02-03 (L125).

## 6. `docs/ARQUITETURA.md` (CTO, "Última atualização: julho de 2019"; commits `fd9a487` 2019-06-14 e `dd800dc` 2019-07-03)

Retrato de 2019 (sem datas ISO no texto):

| # | Afirmação / decisão | Citação (linha) |
| --- | --- | --- |
| R1 | Monólito Laravel 5.8, Blade, sem build JS | L11: "É um monólito Laravel (5.8) com as telas renderizadas no servidor em Blade. Não existe front-end separado nem build de JavaScript…" |
| R2 | Postgres, um schema por clínica; `public` com `tenants` e `users` | L23: "O banco é PostgreSQL. Cada clínica tem o seu próprio schema dentro do mesmo banco:" |
| R2-motivo | LGPD, orientação do advogado | L28: "O isolamento por schema existe por causa da LGPD. … Essa foi a orientação do advogado da empresa." |
| R2-mecanismo | `DefinirSchemaTenant`, `database/migrations/tenant`, `tenants:migrate`, `tenants:criar` | L32–33: "o middleware `DefinirSchemaTenant` pega a clínica do usuário logado e troca o `search_path`…" |
| R3 | Lembretes por e-mail, `lembretes:enviar` a cada 10 min, síncrono via SMTP | L49: "Quem envia é o comando `php artisan lembretes:enviar`, agendado no `app/Console/Kernel.php` para rodar a cada 10 minutos" · L51: "envia o e-mail na hora (de forma síncrona, pelo SMTP configurado no `.env`)" |
| R4 | Anexos em disco local (`storage/app/anexos`), download pelo Laravel (`GET /anexos/{id}`) | L55 |
| R5 | Sessão em arquivo (`storage/framework/sessions`); papéis admin, recepção, profissional | L59 |
| R6 | Produção numa VPS; dev com compose (app, nginx, postgres, mailhog); deploy por `scripts/deploy.sh` | L63, L65 |
| R7 | "Próximos passos": app em React Native com **API GraphQL**; agenda em **microsserviço** em 2020 | L69–70: "App do paciente em React Native, consumindo uma API GraphQL." · "Separar a agenda num microsserviço em 2020, quando o número de clínicas justificar." |

## 7. `docs/postmortems/2022-04-12-deploy-travado.md` (Thiago Fonseca, documento 2022-04-14; incidente 2022-04-12)

| # | Decisão / ação mencionada | Data | Citação (linha) |
| --- | --- | --- | --- |
| M1 | Release 2.14 (coluna `convenio`): `tenants:migrate` em 380 schemas levou ~5h30 | 2022-04-12 | L11: "…precisou passar por 380 schemas e levou cerca de 5h30 para terminar." |
| M2 | Infra em 2022: RDS (1 instância, schema por clínica), 2 instâncias atrás de balanceador, worker, ElastiCache (fila e sessões), Sentry, deploy por pipeline | 2022-04-14 | L27–32: "Postgres gerenciado na AWS (RDS)…"; "Redis gerenciado (ElastiCache) para fila e sessões."; "Sentry para erros." |
| M3 | Não fazer rollback durante o incidente | 2022-04-12 | L44: "Discussão sobre rollback. … Decidido seguir em frente." |
| M4 | Causa raiz: migration sequencial por schema, código antes da migration, horário comercial | 2022-04-14 | L57: "1. **Migration por schema, em sequência.**" |
| M5 | Ação: avaliar o modelo de multi-tenancy (Rafael, até 2022-05-20) | 2022-04-14 | L80: "\| Avaliar o modelo de multi-tenancy (responsável: Rafael) \| Rafael Lima \| 2022-05-20 \|" |
| M6 | Ações: janela de deploy fora do horário comercial; tempo por schema no log; pausar worker; alerta no Sentry; comunicado | 2022-04-14 | L81: "\| Janela de deploy fora do horário comercial \| Thiago Fonseca \| imediato \|" |
| M7 | Regra provisória: migrations em tabelas grandes revisadas pelo Rafael e só após as 20h | 2022-04-14 | L87: "…devem ser revisadas pelo Rafael antes do merge e só entram em deploys feitos depois das 20h." |

## 8. Contradições percebidas (sem resolver — insumo da Fase 02)

1. **[CONTRADIÇÃO] Motivo da unificação do schema (tenant_id).** Ata 2022-05-20 L62: economia de RDS "**Não foi motivo da escolha** … o motivo é o deploy" × `contexto/slack/geral.md` 2023-10-17 L103–104 (Helena: "a unificação do banco foi pra economizar no RDS"; Thiago: "sim, a conta caiu bastante depois disso"). Fontes com naturezas diferentes: ata redigida no dia da decisão × chat de memória 17 meses depois (o `contexto/LEIA-ME.md` L13 alerta que "As pessoas falam de memória").
2. **[CONTRADIÇÃO] Futuro do app e da API.** `docs/ARQUITETURA.md` L69 prevê "API GraphQL" e L70 "microsserviço em 2020" × #arquitetura 2021-02-17 (REST `/api/v1` no mesmo monólito) e ausência de qualquer commit de GraphQL/microsserviço no histórico (`git-log.txt`). O documento de 2019 está desatualizado em vários pontos (R3–R6 foram todos substituídos depois, segundo os demais rastros e o HEAD).
3. **[CONTRADIÇÃO] S3 local de dev.** #arquitetura 2021-08-10 L127 diz "minio no compose de dev" — confirmado em `72295a3` (imagem `minio/minio`) —, mas o HEAD usa `adobe/s3mock:4.7.0` (troca em `23ac85a`, 2025-07-08, sem rastro que explique). Retratar o HEAD, não o Slack.
4. **[CONTRADIÇÃO leve] Data do upgrade para Laravel 10.** #arquitetura 2023-07-05 L156 diz "laravel 10 + php 8.2 rodando em staging", mas o commit do upgrade na `main` é `40d1dc9` de 2023-07-11 (6 dias depois). Possível branch não mesclada até então; não há rastro que confirme.
5. **[CONTRADIÇÃO leve] Ata do kickoff × commit inicial.** A ata (2019-04-02) diz "Postgres (o Rafael já deixou configurado)"; o projeto foi criado em `c5c258b` (2019-04-01) com `DB_CONNECTION=pgsql` no `.env.example` e `config/database.php` padrão `pgsql`. Coerentes; registra-se só que a escolha do Postgres antecede a reunião e **não tem motivo nem alternativa** em nenhum rastro.
6. **[LACUNA] Migração para a AWS.** Só aparece como fato consumado (#arquitetura 2021-06-07 L107: "terminou na sexta"); nenhum rastro traz motivo, alternativas ou data da decisão. A e-mail da DPO (2022-05-03 L20) e o postmortem (L27–30) confirmam RDS/ElastiCache/balanceador depois.
7. **[LACUNA] S3 e sessão no Redis.** O motivo existe (#arquitetura 2021-08-10: segunda instância), mas nenhuma alternativa ao S3/Redis é discutida.
8. **[OBSERVAÇÃO] Header `X-Clinica`.** #arquitetura 2021-02-18 L97 descreve identificação da clínica na API por header; o HEAD não tem `IdentificarTenantPorCabecalho` (removido em `9356b12`, 2022-07-12, "tenant identificado pelo dono do token"). A ata 2022-05-20 L52 já previa "(ou do token, na API)".
9. **[OBSERVAÇÃO] `lembretes:enviar` × `lembretes:enfileirar` × `withoutOverlapping`.** O `docs/ARQUITETURA.md` (2019) descreve `lembretes:enviar` síncrono; #arquitetura 2020-02-11/12 decide `withoutOverlapping` + fila; o HEAD (`app/Console/Kernel.php`) agenda `lembretes:enfileirar` `everyTenMinutes()->withoutOverlapping()` — coerente com 2020, não com 2019.
10. **[OBSERVAÇÃO] Canal de e-mail.** Kickoff (L25) e `docs/ARQUITETURA.md` (L9) tratam o e-mail como o canal; #arquitetura 2020-03-10 faz do e-mail "só uma implementação" de `CanalLembrete`; o HEAD não tem canal de e-mail (`5b4aca3`, 2023-12-05) — sem rastro do motivo da remoção.
