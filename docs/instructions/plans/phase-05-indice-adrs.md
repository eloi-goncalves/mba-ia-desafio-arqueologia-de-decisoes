# Fase 05 — Índice das ADRs (linha do tempo, grafo Mermaid, descartados)

> Sub-prompt autocontido para um subagente executor de contexto novo. Camada 1 — não vai para a main.
> Leia antes, nesta ordem: `docs/instructions/EXECUTOR.md` → este arquivo → as seções do enunciado listadas em §3.

| Depende de | Paralela com | Branch / worktree | IDs cobertos |
| --- | --- | --- | --- |
| Fase 04 (verificado) | nenhuma | `<repo>` em `develop` | OBJ-02, REQ-2.1, REQ-2.2, REQ-2.3, TEC-02, CA-IDX-01, CA-IDX-02, CA-IDX-03, CA-ADR-07, FLX-05, ENT-02 |

## 1. Objetivo

`docs/adrs/README.md` existe e é a porta de entrada das decisões: tabela/linha do tempo com **todas** as ADRs (número, título, status, data, link), diagrama **Mermaid** que renderiza no GitHub com exatamente os pares de relações dos metadados, e a lista de **≥ 4** candidatos avaliados que não viraram ADR, cada um com evidência e justificativa pelos 3 Es — e `FASE=indice bash docs/instructions/tools/verificar-entrega.sh` dá 0 falhas.

## 2. Contexto mínimo

- ADRs finais em `docs/adrs/ADR-*.md` (Fase 04), com relações nos metadados (`- **Relações:**`, termos supersedes / superseded by / amends / amended by / depends on / relates to + link).
- Descartados já avaliados na tabela "Avaliados e descartados" de `docs/adrs/mapeamento.md` (Fase 02).
- Critérios: "Toda relação entre ADRs declarada nos metadados aparece no diagrama (uma seta por par basta), e nenhuma seta do diagrama deixa de existir nos metadados." O avaliador **abre no GitHub** e olha o diagrama renderizado.

## 3. Leitura obrigatória

- `docs/instructions/CHALLENGE.MD`: "Requisitos › 2. Índice e linha do tempo", "Critérios de aceite › Índice", "Fluxo do avaliador" passo 5.
- `docs/adrs/mapeamento.md`; metadados de todas as ADRs.
- Documentação oficial do Mermaid (flowchart: `https://mermaid.js.org/syntax/flowchart.html`) e do GitHub sobre diagramas em Markdown (`https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams`).

## 4. Pré-condições

| Comando | Resultado esperado |
| --- | --- |
| `git branch --show-current` | `develop` |
| `FASE=adrs bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` |

## 5. Restrições da fase

- Só `docs/adrs/README.md` (e, se necessário, ajuste de texto em `docs/adrs/mapeamento.md`). Não mexa nas ADRs; se descobrir inconsistência nelas, pare e reporte.
- Mermaid conservador para renderizar no GitHub: `flowchart LR` (ou `TB`), nós com IDs simples **`ADR001`…`ADR016`** e rótulo entre aspas (`ADR001["ADR-001 Monólito …"]`), arestas com rótulo do tipo de relação (`ADR014 -->|supersedes| ADR003`), sem HTML, sem parênteses/aspas não escapados nos rótulos, sem acentos nos IDs. **Uma seta por par** de ADRs relacionadas; nenhuma seta sem relação nos metadados (o verificador compara pares não ordenados).
- Linha do tempo: pode ser a própria tabela em ordem de número/data **e/ou** um bloco Mermaid `timeline` — se usar um segundo bloco Mermaid, **não** coloque nele nomes `ADR0NN` em linhas com `--` (o verificador leria como seta). Prefira a tabela.
- Descartados: cada item com evidência (hash curto real ou rastro com data) e os **3 Es** avaliados explicitamente (Estrutural? Evidente? Estável?), dizendo qual falha e por quê, com base nas fontes (ex.: "experimento de duas semanas revertido" — #geral 2023-05-09 e 2023-06-06). Nada de juízo sem fonte.
- Não referencie `docs/instructions/` (I3).

## 6. Passos

1. Escreva `docs/adrs/README.md` (a criar) com:
   1. Parágrafo de abertura: o que são estas ADRs (reconstrução 2019–2025 a partir do código, do histórico e dos rastros), formato (MADR, status do curso, `Needs Input`), e link para `mapeamento.md`.
   2. **Linha do tempo:** tabela `Nº | Título | Status | Data | Relações | Link`, uma linha por ADR em ordem de número; o link é `[ADR-NNN](ADR-NNN-slug.md)` (o verificador procura `(ADR-NNN-slug.md)` na linha e confere data e status).
   3. **Grafo de relações:** bloco ```` ```mermaid ```` com todos os nós e uma seta por par relacionado, com legenda dos tipos.
   4. **Candidatos avaliados que não viraram ADR** (o título da seção deve conter "não viraram ADR"): tabela `Candidato | Evidência | Estrutural | Evidente | Estável | Por que ficou de fora`, ≥ 4 linhas (alvo 6–10), copiando/aperfeiçoando o mapeamento.
   5. Legenda de status (Accepted, Superseded, …) e de `Needs Input` (o que significa e quais ADRs o têm).
2. Gere a lista de pares dos metadados e compare com o diagrama: `FASE=indice bash docs/instructions/tools/verificar-entrega.sh`.
3. **Render do Mermaid:** opcionalmente valide localmente com `npx -y @mermaid-js/mermaid-cli -i <arquivo-temp-com-só-o-bloco>.mmd -o <scratch>/grafo.svg` (arquivo temporário **fora** do repo). O render no GitHub só é confirmável depois do push (Fase 09) — registre isso.
4. Peça a um subagente **verificador** distinto: "Confira se cada linha da tabela de descartados tem evidência real (hash existe; rastro contém o trecho/data citado) e se a justificativa pelos 3 Es decorre da fonte; confira se a tabela de ADRs está completa e igual aos metadados. Devolva achados, sem reescrever." Registre os erros da IA confirmados.
5. Commits; `delivery.md` + `history.md`.

## 7. Critérios de pronto (DoD)

| # | Verificação | Comando ou efeito observável | Resultado esperado | IDs |
| --- | --- | --- | --- | --- |
| 1 | Gate do índice | `FASE=indice bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` | CA-IDX-01, CA-IDX-02, CA-IDX-03 |
| 2 | Todas as ADRs listadas com nº, título, status, data e link | gate (nenhuma FALHA "índice não linka"/"sem a data"/"sem o status") + leitura | ok | CA-IDX-01, REQ-2.1 |
| 3 | Mermaid = metadados | gate: "toda relação dos metadados está no mermaid" e "toda seta do mermaid existe nos metadados" | ambos OK | CA-IDX-02, REQ-2.2 |
| 4 | Mermaid sintaticamente válido | `npx @mermaid-js/mermaid-cli` gera SVG sem erro **ou**, se indisponível, revisão manual das regras do §5 registrada (render no GitHub fica para a Fase 09) | ok | TEC-02, FLX-05 |
| 5 | ≥ 4 descartados com evidência e 3 Es | gate ("≈N candidatos descartados", N ≥ 4) + verificador do passo 4 sem achado pendente | ok | CA-IDX-03, REQ-2.3, CA-ADR-07 |
| 6 | Evidências dos descartados reais | `for h in $(grep -oE '\b[0-9a-f]{7,40}\b' docs/adrs/README.md \| grep -E '[a-f]' \| grep -E '[0-9]' \| sort -u); do git cat-file -e "$h" \|\| echo RUIM $h; done` | nada impresso | CA-IDX-03 |
| 7 | Escopo e I3 | `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` | 0 falhas | RST-01, I3 |

## 8. Evidências e registro

- `delivery.md`: OBJ-02, REQ-2.x, CA-IDX-xx → `implementado` (CA-IDX-02 com nota "render no GitHub a confirmar na Fase 09").
- `history.md`: prompts, achados, erros da IA, resultado do mermaid-cli (se usado).

## 9. Commits

- `docs(adrs): índice com linha do tempo, grafo de relações e descartados` (entrega).
- `docs(instructions): fase 05 — índice das ADRs` (instruções).

## 10. Handoff

- Fase 06 recebe a tabela de ADRs com status (para linkar as vigentes no HLD).
- Pendência para a Fase 09: confirmar o render do Mermaid no GitHub.
