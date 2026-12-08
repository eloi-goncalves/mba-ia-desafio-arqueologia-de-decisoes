# Fase 08 — README do processo (substitui o enunciado na raiz)

> Sub-prompt autocontido para um subagente executor de contexto novo. Camada 1 — não vai para a main.
> Leia antes, nesta ordem: `docs/instructions/EXECUTOR.md` → este arquivo → as seções do enunciado listadas em §3.

| Depende de | Paralela com | Branch / worktree | IDs cobertos |
| --- | --- | --- | --- |
| Fase 07 (verificado) | nenhuma | `<repo>` em `develop` | OBJ-05, REQ-5.1, REQ-5.2, CA-RD-01, CA-RD-02, CA-RD-03, CA-RD-04, CA-RD-05, ENT-02, ENT-03, FLX-08, TEC-06, DICA-02 |

## 1. Objetivo

O `README.md` da raiz deixa de ser o enunciado e passa a contar, **com fatos registrados**, como a IA foi conduzida: ferramentas e papéis, ordem da investigação e da produção, ≥ 2 prompts reais em blocos de código, ≥ 2 erros reais da IA (afirmação, evidência que denunciou, correção) e o mapa da entrega com ordem de leitura — e `FASE=readme bash docs/instructions/tools/verificar-entrega.sh` dá 0 falhas.

## 2. Contexto mínimo

- Toda a matéria-prima está em `docs/instructions/history.md` (Camada 1): prompts usados (verbatim), erros da IA detectados (com evidência e correção), ferramentas/modelos reais por fase, ordem das fases. **Copiar texto** de lá para o README é permitido; **referenciar ou linkar** `docs/instructions/` ou `CHALLENGE.MD` não é (I3).
- O enunciado (Req. 5): "quais ferramentas de IA você usou e para quê, como organizou a investigação, os prompts que escreveu ou adaptou, os momentos em que a IA errou e você percebeu, e como navegar a entrega. Você pode manter um link para o enunciado original."
- Premissas: P2 (declarar só ferramentas/modelos registrados), P5 (plugins não instalados, prompts adaptados — se for o caso), P8 (link do enunciado original = upstream no GitHub no commit base).
- O trabalho foi conduzido pelo aluno usando agentes de IA (orquestrador + executores + verificadores). O README é escrito na primeira pessoa do aluno, mas **não** pode afirmar nada que não esteja registrado. Se houver dúvida sobre como o aluno quer se apresentar, use a formulação neutra e factual ("conduzi … usando …").

## 3. Leitura obrigatória

- `docs/instructions/CHALLENGE.MD`: "IA e ferramentas", "Requisitos › 5. README do processo", "Critérios de aceite › README", "Entrega", "Dicas finais".
- `docs/instructions/history.md` **inteiro** e `docs/instructions/delivery.md`.
- A entrega pronta: `docs/adrs/README.md`, `docs/adrs/mapeamento.md`, `docs/HLD.md`, `docs/c4/*.puml`.

## 4. Pré-condições

| Comando | Resultado esperado |
| --- | --- |
| `git branch --show-current` | `develop` |
| `PLANTUML_JAR=C:/Dev/mba/.tools/plantuml/plantuml.jar FASE=c4 bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` |
| `grep -c 'Erros da IA detectados' docs/instructions/history.md` | ≥ 1, e ≥ 2 erros **concretos** (não "nenhum") registrados ao longo das fases |

Se houver menos de 2 erros reais registrados: **pare e reporte** (não invente). O orquestrador decide como obter evidência real (ex.: nova rodada de verificação cética sobre um rascunho da IA, registrada na hora).

## 5. Restrições da fase

- Só `README.md` da raiz.
- Integridade (regra 8): prompts copiados **verbatim** do `history.md` (podem ser encurtados com `…` sinalizado, nunca reescritos); erros descritos com a evidência real (hash, trecho de rastro, saída de comando); ferramentas/modelos exatamente como registrados.
- I3: nenhuma ocorrência de `docs/instructions` ou `CHALLENGE.MD`. Ao descrever o "plano de execução" ou os "sub-prompts de fase", descreva-os em palavras e copie trechos; não aponte caminhos da Camada 1.
- Links relativos funcionando no GitHub (`docs/adrs/README.md`, `docs/HLD.md`, `docs/c4/horalis-c1.puml`…).

## 6. Passos

1. Extraia de `history.md`: (a) ferramentas e modelos por fase; (b) a ordem real das fases e o que cada uma produziu; (c) todos os prompts registrados; (d) todos os erros da IA registrados, com evidência e correção.
2. Escreva o novo `README.md` (substitui o enunciado) com as seções:
   1. **Arqueologia de Decisões da Horalis — entrega** (o que é, uma frase) + link para o enunciado original: `https://github.com/devfullcycle/mba-ia-desafio-arqueologia-de-decisoes/blob/683762ff17c93179b597bb06c703a80d82d82d06/README.md`.
   2. **Como navegar e ordem de leitura sugerida:** tabela `Parte | Onde | Para quê` (índice de ADRs → ADRs → HLD → C4 C1→C2→C3 → mapeamento) — CA-RD-05.
   3. **Ferramentas de IA e papel de cada uma:** tabela `Ferramenta/modelo | Papel` (ex.: orquestrador, arqueólogo, redator, verificador cético, inventariante, gerador de C4) — CA-RD-01. Incluir as ferramentas não-IA relevantes (git, PlantUML) separadas.
   4. **Como organizei o trabalho:** ordem de investigação das fontes (rastros → histórico → código) e de produção (mapeamento → ADRs → índice → HLD → C4 → README), a separação redator × verificador, o verificador mecânico de evidências (descrito, sem caminho da Camada 1), como o FDD do gerador de C4 foi substituído pelo HLD, e as adaptações dos plugins do professor (status em inglês, `Needs Input`, data ISO, commits) — CA-RD-02, DICA-02.
   5. **Prompts que escrevi ou adaptei:** ≥ 2 (alvo 3–4) em blocos ```` ```text ````, cada um com uma linha de contexto (fase, ferramenta, o que produziu) — CA-RD-03.
   6. **Onde a IA errou e como percebi:** ≥ 2 (alvo 3–5) itens, cada um com **O que a IA afirmou/fez → Evidência que denunciou (hash/rastro/comando) → Correção** — CA-RD-04.
   7. **Limitações e perguntas em aberto:** os `Needs Input` mais relevantes e o que faltaria saber.
3. Rode `FASE=readme bash docs/instructions/tools/verificar-entrega.sh` e `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` → 0 falhas.
4. Peça a um subagente **verificador** distinto: "Confira cada prompt e cada erro do README contra o history.md anexo (verbatim? existe o registro? a evidência citada existe — hash, trecho, comando?) e cada link relativo do README. Devolva achados." Corrija.
5. Commits; `delivery.md` + `history.md`.

## 7. Critérios de pronto (DoD)

| # | Verificação | Comando ou efeito observável | Resultado esperado | IDs |
| --- | --- | --- | --- | --- |
| 1 | README não é mais o enunciado | `FASE=readme bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` | REQ-5.1, FLX-08 |
| 2 | Ferramentas e papéis | seção com tabela ferramenta → papel, coerente com history.md | presente | CA-RD-01, TEC-06 |
| 3 | Organização do trabalho | seção com ordem de investigação e de produção | presente | CA-RD-02 |
| 4 | ≥ 2 prompts em blocos de código, reais | contagem de blocos `text` na seção de prompts ≥ 2; verificador confirma verbatim | ok | CA-RD-03 |
| 5 | ≥ 2 erros reais com evidência e correção | verificador confirma cada um no history.md e a evidência | ok | CA-RD-04 |
| 6 | Mapa e ordem de leitura | seção com tabela de partes e links que resolvem (`for l in docs/adrs/README.md docs/HLD.md docs/c4/horalis-c1.puml docs/c4/horalis-c2.puml docs/c4/horalis-c3.puml; do test -f $l \|\| echo FALTA $l; done`) | nada impresso | CA-RD-05, ENT-02 |
| 7 | Sem referência à Camada 1 | `grep -n 'docs/instructions\|CHALLENGE.MD' README.md` | vazio | I3 |
| 8 | Link do enunciado original | contém a URL do upstream no commit base | ok | REQ-5.2 |
| 9 | Escopo | `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` | 0 falhas | RST-01 |

## 8. Evidências e registro

- `delivery.md`: OBJ-05, REQ-5.x, CA-RD-xx, ENT-03 → `implementado`.
- `history.md`: o que foi copiado de onde; achados do verificador.

## 9. Commits

- `docs(readme): história do processo e guia da entrega` (entrega).
- `docs(instructions): fase 08 — README do processo` (instruções).

## 10. Handoff

- Fase 09 recebe a entrega completa na `develop`, pronta para verificação final em clone limpo e promoção.
