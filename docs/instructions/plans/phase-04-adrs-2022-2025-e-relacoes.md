# Fase 04 — ADRs das decisões de 2022 a 2025 e fechamento do conjunto

> Sub-prompt autocontido para um subagente executor de contexto novo. Camada 1 — não vai para a main.
> Leia antes, nesta ordem: `docs/instructions/EXECUTOR.md` → este arquivo → as seções do enunciado listadas em §3.

| Depende de | Paralela com | Branch / worktree | IDs cobertos |
| --- | --- | --- | --- |
| Fase 03 (verificado) | nenhuma | `<repo>` em `develop` | OBJ-01, REQ-1.1–REQ-1.8, TEC-01, RST-02, RST-04, CA-ADR-01, CA-ADR-02, CA-ADR-03, CA-ADR-04, CA-ADR-05, CA-ADR-06, CA-ADR-07, CA-ADR-08, CA-ADR-09, CA-ADR-10, FLX-02, FLX-03, FLX-04, FLX-09, DICA-02, DICA-04 |

## 1. Objetivo

O conjunto completo de ADRs (8–16) está em `docs/adrs/`, e `FASE=adrs bash docs/instructions/tools/verificar-entrega.sh` termina com **0 falhas**: numeração contínua e em ordem de data, metadados e seções, hashes e caminhos reais, datas sustentadas, relações recíprocas, `Superseded` coerente e `Needs Input` presente.

## 2. Contexto mínimo

- `docs/adrs/mapeamento.md` (Fase 02) congela número, slug, data, status, relações e evidências de cada ADR. A Fase 03 escreveu as ADRs com data ≤ 2021-12-31.
- Decisões típicas deste período (confirme no mapeamento): criptografia de campo + `cpf_hash` (e-mail da DPO 2022-05-03/04; commits `1be1d22`, `98ff77d`, `1896d92`), schema único com `tenant_id` (ata 2022-05-20; postmortem 2022-04-12; commits `396964c`, `e75b0d0`, `08fab1a`, `f60eb60`, `827b1b7`) — que **substitui** a ADR de schema por clínica e **depende** da criptografia —, WhatsApp Cloud API com fallback para SMS (#geral 2023-09-12; `174d1ba`, `e1dc55f`, `16d93d2`).
- **Divergência conhecida:** motivo da unificação do banco — ata 2022-05-20 ("o motivo é o deploy"; economia de RDS "não foi motivo da escolha") × `contexto/slack/geral.md` 2023-10-17 (Helena: "foi pra economizar no RDS"; Thiago concorda). A ADR registra as duas, diz qual adotou e por quê (CA-ADR-10).
- Relações: substituição e emenda aparecem **nas duas ADRs** do par; a substituída tem status `Superseded` (CA-ADR-08). Dependências com link.

## 3. Leitura obrigatória

- `docs/instructions/CHALLENGE.MD`: "Requisitos › 1. ADRs reconstruídas", "Restrições", "Critérios de aceite › ADRs", "Fluxo do avaliador" passos 2–4 e a frase final ("o que não tem prova não conta"), "Dicas finais".
- `docs/instructions/EXECUTOR.md` regras 8, 13, 14, 15, 16.
- `docs/adrs/mapeamento.md`; ADRs já escritas na Fase 03; rastros `contexto/emails/2022-05-03-dpo-criptografia.md`, `contexto/atas/2022-05-20-reuniao-tenancy.md`, `docs/postmortems/2022-04-12-deploy-travado.md`, `contexto/slack/geral.md`, `contexto/slack/arquitetura.md`; `git show` dos commits citados.

## 4. Pré-condições

| Comando | Resultado esperado |
| --- | --- |
| `git branch --show-current` | `develop` |
| `FASE=adrs bash docs/instructions/tools/verificar-entrega.sh` | só as falhas aceitas na Fase 03 (contagem/links para ADRs de 2022+) |
| `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` | 0 falhas |

## 5. Restrições da fase

- Mesmas da Fase 03 (regras 13–16 do EXECUTOR; RST-02, RST-04; DICA-04).
- Pode **editar** ADRs da Fase 03 **somente** para completar a relação recíproca (ex.: `superseded by`/`amended by`) ou corrigir link — nunca para mudar data, número ou decisão sem parar e reportar.
- CA-ADR-07: nada de ADR para POC do Meilisearch (premissa P3), troca para Pint, upgrades, tuning de jobs, hotfix de fuso, remoção do canal de e-mail, refatoração `Disponibilidade` — eles vão para os descartados (Fase 05), salvo decisão contrária já registrada na Fase 02.

## 6. Passos

1. Redija as ADRs com data ≥ 2022-01-01 usando o mesmo par **redator → verificador** da Fase 03 (prompts abaixo; registre os usados em `history.md`):

   ```text
   Escreva a ADR <ADR-NNN-slug>.md em português, formato MADR, para a decisão "<decisão>" da Horalis.
   Use EXATAMENTE o cabeçalho de metadados e as seções da regra 13 de docs/instructions/EXECUTOR.md
   (Status e "Needs Input" em inglês, literais; Data AAAA-MM-DD = <data> já fixada; Relações: <lista>).
   Fontes permitidas, e só elas: <commits>, <arquivos>, <rastros>. Cada motivo, alternativa e consequência
   cita a fonte entre parênteses; sem fonte, "Needs Input: <o que falta saber>". Quando as fontes divergirem
   sobre o motivo, crie a seção "Divergência entre as fontes" com as duas versões (citação curta, autor,
   data), a fonte adotada e a justificativa baseada nas próprias fontes. Não opine e não proponha nada novo.
   ```

   ```text
   Revise a ADR anexa contra as fontes do repositório. Para cada frase que afirma fato, motivo, alternativa,
   consequência, data, hash ou caminho: OK, ERRADO ou SEM FONTE, com evidência. Confira uma única decisão,
   status coerente, data presente no rastro ou igual à de um commit citado, e se a divergência (quando
   houver) cita corretamente as duas fontes. Não reescreva: devolva a tabela de achados.
   ```
2. Corrija os achados; registre cada erro da IA confirmado em `history.md` (afirmação → evidência → correção).
3. **Feche as relações:** para cada par do mapeamento, confira os dois lados (`supersedes`↔`superseded by`, `amends`↔`amended by`), o status `Superseded` da substituída e os links relativos (`[ADR-NNN](ADR-NNN-slug.md)`). `depends on`/`relates to` podem ficar de um lado só, mas com link.
4. Rode o gate completo das ADRs e zere as falhas: `FASE=adrs bash docs/instructions/tools/verificar-entrega.sh; echo $?` → `0`.
5. Revisão de conjunto (à mão, registrada em `history.md`): (a) cada ADR = uma decisão; (b) ≥ 8 ADRs correspondem a decisões arquiteturais claramente evidenciadas; (c) nenhuma ADR é caso de "não usar ADR"; (d) os Needs Input e a divergência previstos no mapeamento estão presentes; (e) nenhuma ADR afirma "porquê" sem fonte.
6. Se o mapeamento precisou mudar (raro), atualize `docs/adrs/mapeamento.md` para refletir o conjunto final (commit de entrega separado) e registre o motivo.
7. Commits; `delivery.md` + `history.md`.

## 7. Critérios de pronto (DoD)

| # | Verificação | Comando ou efeito observável | Resultado esperado | IDs |
| --- | --- | --- | --- | --- |
| 1 | Gate mecânico das ADRs | `FASE=adrs bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` (0 falhas) | CA-ADR-01, 02, 04, 05, 08, 09; FLX-02, FLX-03, FLX-09 |
| 2 | Faixa 8–16 e numeração | `ls docs/adrs/ADR-*.md \| wc -l`; nomes de 001 sem buracos | 8–16 | REQ-1.8, CA-ADR-01 |
| 3 | Hash a hash, caminho a caminho (como o avaliador) | `for h in $(grep -ohE '\b[0-9a-f]{7,40}\b' docs/adrs/ADR-*.md \| grep -E '[a-f]' \| grep -E '[0-9]' \| sort -u); do git cat-file -e "$h" \|\| echo RUIM $h; done` | nada impresso | CA-ADR-04 |
| 4 | Substituição nos dois lados + Superseded | saída do gate (sem FALHA de reciprocidade/status) | ok | CA-ADR-08 |
| 5 | Divergência registrada | `grep -l 'Divergência' docs/adrs/ADR-*.md` inclui a ADR de `tenant_id`, que cita `contexto/atas/2022-05-20-reuniao-tenancy.md` e `contexto/slack/geral.md` e justifica a adotada | presente | CA-ADR-10, REQ-1.7 |
| 6 | Needs Input | `grep -c 'Needs Input' docs/adrs/ADR-*.md` | ≥ 2 ADRs com a marcação literal | CA-ADR-09, REQ-1.6 |
| 7 | Sem não-matéria | `grep -liE 'pint\|meilisearch\|scout\|upgrade para laravel' docs/adrs/ADR-*.md` | vazio (ou só menção contextual, sem ser a decisão da ADR) | CA-ADR-07 |
| 8 | Cobertura | revisão de conjunto (passo 5) registrada | ≥ 8 decisões arquiteturais claras | CA-ADR-06, FLX-04 |
| 9 | Escopo e I3 | `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` | 0 falhas | RST-01, I3 |

## 8. Evidências e registro

- `delivery.md`: todos os REQ-1.x e CA-ADR-xx → `implementado`, com a saída do gate como evidência.
- `history.md`: prompts, achados dos verificadores, erros da IA, revisão de conjunto.

## 9. Commits

- `docs(adrs): ADRs de 2022 a 2025 (ADR-NNN a ADR-MMM)` (entrega).
- `docs(adrs): relações recíprocas entre ADRs` (entrega, se editar ADRs da Fase 03).
- `docs(instructions): fase 04 — conjunto de ADRs fechado` (instruções).

## 10. Handoff

- Fase 05 recebe: lista final de ADRs (número, título, status, data), pares de relações (dos metadados) e a tabela de descartados do mapeamento.
- Fase 06 recebe: lista das ADRs **vigentes** (`Accepted`) e os riscos anotados.
