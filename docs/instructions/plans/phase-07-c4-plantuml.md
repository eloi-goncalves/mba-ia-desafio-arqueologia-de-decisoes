# Fase 07 — Diagramas C4 (C1, C2, C3) em PlantUML

> Sub-prompt autocontido para um subagente executor de contexto novo. Camada 1 — não vai para a main.
> Leia antes, nesta ordem: `docs/instructions/EXECUTOR.md` → este arquivo → as seções do enunciado listadas em §3.

| Depende de | Paralela com | Branch / worktree | IDs cobertos |
| --- | --- | --- | --- |
| Fase 06 (verificado) | nenhuma | `<repo>` em `develop` | OBJ-04, REQ-4.1, REQ-4.2, REQ-4.3, TEC-03, TEC-04, CA-C4-01, CA-C4-02, CA-C4-03, FLX-07, DICA-02, DICA-03, FORA-02, ENT-02 |

## 1. Objetivo

Existem `docs/c4/horalis-c1.puml`, `docs/c4/horalis-c2.puml` e `docs/c4/horalis-c3.puml`, usando a biblioteca C4 do PlantUML, retratando o mesmo sistema de hoje descrito em `docs/HLD.md`, e `java -jar plantuml.jar -checkonly "docs/c4/*.puml"` termina com código **0**.

## 2. Contexto mínimo

- `docs/HLD.md` (Fase 06) é a fonte de verdade do estado atual e o **substituto do FDD** que o gerador de C4 do professor espera (DICA-02).
- Critério: "O C1 mostra as pessoas e os sistemas externos com que a Horalis se relaciona hoje. O C2 mostra todos os containers que existem hoje, com a tecnologia de cada relação. O C3 mostra os componentes do container da aplicação. Nenhum dos três mostra o que deixou de existir."
- O `plantuml.jar` está em `C:/Dev/mba/.tools/plantuml/plantuml.jar` (Fase 01), **fora** do repo. A biblioteca C4 vem embutida no jar (`!include <C4/C4_Context>`, `<C4/C4_Container>`, `<C4/C4_Component>`); não use `!includeurl` de rede.
- Itens de referência (confirmar no HLD): pessoas — equipe da clínica/recepção (painel), paciente (app e lembretes); externos — app mobile do paciente, Twilio (SMS), WhatsApp Cloud API (Meta), Sentry, AWS S3 (e, em produção, RDS/ElastiCache — decida e registre como representá-los: containers de dados gerenciados ou nota). Containers do compose: `nginx`, `app`, `worker`, `scheduler`, `postgres`, `redis`, `s3`.
- Extintos (não desenhar): mailhog, minio, meilisearch/scout, SMTP de lembretes, VPS/cron do host, schema por clínica/`tenants:migrate`, GraphQL, microsserviço de agenda.

## 3. Leitura obrigatória

- `docs/instructions/CHALLENGE.MD`: "Requisitos › 4. C4 do estado atual", "Critérios de aceite › C4", "Fora de escopo" (C4 nível 4), "Fluxo do avaliador" passo 7, "Dicas finais" (gerador de C4 parte de um FDD; compilar cedo).
- `docs/HLD.md`; `docker-compose.yml`; `docs/instructions/work/plugins-professor.md` (prompt do gerador de C4, se for adaptar).
- C4-PlantUML: `https://github.com/plantuml-stdlib/C4-PlantUML` (macros `Person`, `System`, `System_Ext`, `Container`, `ContainerDb`, `ContainerQueue`, `Container_Ext`, `Component`, `Rel(from, to, label, techn)`, `Container_Boundary`, `System_Boundary`, `SHOW_LEGEND()`).

## 4. Pré-condições

| Comando | Resultado esperado |
| --- | --- |
| `git branch --show-current` | `develop` |
| `FASE=hld bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` |
| `java -jar C:/Dev/mba/.tools/plantuml/plantuml.jar -version` | imprime a versão (senão: bloqueio B-02 — pare) |

## 5. Restrições da fase

- Só `docs/c4/*.puml`. **Não** versione `plantuml.jar`, `.png`, `.svg` nem arquivos temporários (FORA-04, RST-01). Se gerar imagens para conferência, faça-o fora do repo.
- FORA-02: nada de nível 4 (classes/código).
- C2: **toda** `Rel` com o 4º argumento de tecnologia/protocolo (ex.: `"HTTPS"`, `"FastCGI"`, `"SQL/TCP 5432"`, `"RESP (Redis) / fila notificacoes"`, `"S3 API (HTTPS)"`, `"HTTPS/REST JSON"`).
- DICA-03: rodar o `-checkonly` **logo após** o C1, depois após o C2, depois após o C3.
- Nomes dos arquivos com o nível: `horalis-c1.puml`, `horalis-c2.puml`, `horalis-c3.puml`. Use LF.

## 6. Passos

1. **Prompt de geração (adaptado do gerador do professor, se disponível; registre o usado em `history.md`):**

   ```text
   Gere o diagrama C4 nível <1|2|3> da Horalis em PlantUML usando a biblioteca C4 embutida
   (!include <C4/C4_Context|C4_Container|C4_Component>). No lugar de um FDD, use como fonte ÚNICA o
   docs/HLD.md anexo (estado atual) e o docker-compose.yml. Não inclua nada que o HLD marca como removido
   ou histórico. <C1: pessoas e sistemas externos de hoje.> <C2: todos os containers de hoje; TODA
   relação com o 4º argumento de tecnologia/protocolo.> <C3: componentes do container app (middlewares,
   controllers web e API, tenancy, disponibilidade, lembretes/canais, jobs, comandos, eventos/listeners,
   anexos, criptografia).> Inclua SHOW_LEGEND(). Responda só com o arquivo .puml.
   ```
2. Escreva `docs/c4/horalis-c1.puml` (a criar) e rode: `java -jar C:/Dev/mba/.tools/plantuml/plantuml.jar -checkonly "docs/c4/*.puml"; echo $?` → `0`.
3. Escreva `docs/c4/horalis-c2.puml` (a criar) e rode o mesmo comando → `0`.
4. Escreva `docs/c4/horalis-c3.puml` (a criar) e rode o mesmo comando → `0`.
5. Dispare um subagente **verificador** distinto: "Compare os três .puml com o docs/HLD.md e com o código do HEAD: toda pessoa/sistema/container/componente desenhado existe hoje? Algum container do docker-compose.yml ou sistema externo atual ficou de fora? Alguma Rel do C2 sem tecnologia? Algo extinto desenhado? Devolva achados, sem reescrever." Erros da IA confirmados → `history.md`.
6. Gate: `PLANTUML_JAR=C:/Dev/mba/.tools/plantuml/plantuml.jar FASE=c4 bash docs/instructions/tools/verificar-entrega.sh` → 0 falhas; trate cada AVISO de "item possivelmente extinto".
7. Conferência das Rel do C2 sem tecnologia: `grep -nE '^\s*Rel(_[A-Za-z]+)?\(' docs/c4/horalis-c2.puml | awk -F',' 'NF<4'` → vazio.
8. (Opcional, conferência visual fora do repo) `java -jar …/plantuml.jar -tsvg -o C:/Dev/mba/.verify/c4-render "docs/c4/*.puml"` — exige Graphviz para alguns layouts; não versionar.
9. Commits; `delivery.md` + `history.md`.

## 7. Critérios de pronto (DoD)

| # | Verificação | Comando ou efeito observável | Resultado esperado | IDs |
| --- | --- | --- | --- | --- |
| 1 | Um arquivo por nível, com o nível no nome, usando C4 | `FASE=c4 bash docs/instructions/tools/verificar-entrega.sh` | 3 OK "inclui a biblioteca C4" | CA-C4-01, REQ-4.1, TEC-03 |
| 2 | Compilam como o avaliador | `java -jar C:/Dev/mba/.tools/plantuml/plantuml.jar -checkonly "docs/c4/*.puml"; echo $?` | `0` | CA-C4-02, TEC-04, FLX-07 |
| 3 | C2 com tecnologia em todas as relações | passo 7 | vazio | REQ-4.2, CA-C4-03 |
| 4 | Containers de hoje no C2 | `for s in nginx app worker scheduler postgres redis s3; do grep -qiw "$s" docs/c4/horalis-c2.puml \|\| echo FALTA $s; done` | nada impresso | CA-C4-03 |
| 5 | Nada extinto | gate sem AVISO de extinto (ou AVISO justificado em history.md) | ok | CA-C4-03, REQ-4.3 |
| 6 | Mesmo sistema do HLD | verificador do passo 5 sem achado pendente | ok | REQ-4.3 |
| 7 | Nenhum binário/artefato extra | `git status --short docs/c4` só mostra os 3 `.puml` | ok | RST-01, FORA-02 |
| 8 | Escopo e I3 | `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` | 0 falhas | RST-01, I3 |

## 8. Evidências e registro

- `delivery.md`: OBJ-04, REQ-4.x, CA-C4-xx → `implementado` (com a saída do `-checkonly` e a versão do PlantUML/Java).
- `history.md`: prompts (incluindo como o FDD foi substituído pelo HLD — material para o README), achados, erros da IA (ex.: container inventado, Rel sem tecnologia, sintaxe que não compilou e o porquê).

## 9. Commits

- `docs(c4): diagramas C1, C2 e C3 da Horalis em PlantUML` (entrega; pode ser um commit por nível).
- `docs(instructions): fase 07 — C4` (instruções).

## 10. Handoff

- Fase 08 recebe: a história da substituição do FDD pelo HLD, prompts e erros registrados.
