# Fase 01 — Reconhecimento executável, ferramentas e dossiê de fontes

> Sub-prompt autocontido para um subagente executor de contexto novo. Camada 1 — não vai para a main.
> Leia antes, nesta ordem: `docs/instructions/EXECUTOR.md` → este arquivo → as seções do enunciado listadas em §3.

| Depende de | Paralela com | Branch / worktree | IDs cobertos |
| --- | --- | --- | --- |
| Pré-requisito B-01 (branch `develop` criada pelo usuário) | nenhuma | `<repo>` em `develop` | OBJ-06, TEC-04, TEC-05, TEC-06, RST-03, CA-RST-01, CA-RST-02, FLX-01, DICA-01, DICA-02, DICA-03, DICA-05 |

## 1. Objetivo

Ao fim da fase, o ambiente está provado (histórico completo, baseline das restrições verde, `plantuml.jar` + Java compilando um C4 de teste com `-checkonly` código 0) e existe um dossiê de fontes em `docs/instructions/work/` que as fases seguintes entregam à IA no lugar de reler o histórico inteiro.

## 2. Contexto mínimo

- Estado esperado: `<repo>` com a branch `develop` criada a partir da `main` (`683762f`), contendo `docs/instructions/` ainda **não commitado** (ou já commitado pelo usuário com `docs(instructions): plano de execução inicial`). Nenhum arquivo de entrega existe ainda.
- O enunciado diz (Fluxo, Dicas): o avaliador clona **sem `--depth`**, confere `git merge-base --is-ancestor <base> main` e o `git diff --stat` fora do escopo; compila os `.puml` com `java -jar plantuml.jar -checkonly "docs/c4/*.puml"` (plantuml.jar das releases oficiais; exige Java); e recomenda rodar esse `-checkonly` cedo.
- Java no host: OpenJDK **1.8.0_472**. Releases recentes do PlantUML podem exigir Java mais novo — esta fase descobre.

## 3. Leitura obrigatória

- `docs/instructions/CHALLENGE.MD`: "O repositório base", "IA e ferramentas", "Restrições", "Critérios de aceite › Restrições", "Fluxo do avaliador", "Dicas finais".
- `docs/instructions/00-analise.md` §4 (imutáveis), §6 (reconhecimento), §7 (ambiente), §8 (riscos).
- `contexto/LEIA-ME.md` (o que entrou e o que se perdeu nos rastros).
- Documentação oficial: página de download do PlantUML (`https://plantuml.com/download`) e releases (`https://github.com/plantuml/plantuml/releases`); C4-PlantUML (`https://github.com/plantuml-stdlib/C4-PlantUML`, seção "Including the C4-PlantUML library" / uso de `!include <C4/C4_Container>`).

## 4. Pré-condições

| Comando | Resultado esperado |
| --- | --- |
| `git -C <repo> branch --show-current` | `develop` (se `main`: **pare** — B-01 não cumprido) |
| `git -C <repo> rev-parse --is-shallow-repository` | `false` |
| `git -C <repo> cat-file -e 683762ff17c93179b597bb06c703a80d82d82d06 && echo ok` | `ok` |
| `git -C <repo> status --short` | vazio, ou apenas `docs/instructions/` |

## 5. Restrições da fase

- Não criar nada fora de `docs/instructions/` dentro do repo. O `plantuml.jar` e o `.puml` de teste ficam em `C:/Dev/mba/.tools/plantuml/` (fora do repo).
- Não instalar Java nem plugins sem autorização (P5, P6): se faltar Java compatível, registre o bloqueio B-02 e pare essa parte.
- FORA-05: não corrigir nada do código, nem que pareça errado.
- DICA-01: nunca usar `--depth` em clones.

## 6. Passos

1. **Commit das instruções (se ainda não houver):** se `docs/instructions/` não estiver commitado, `git add docs/instructions && git commit -m "docs(instructions): plano de execução inicial"` (commit só de instruções).
2. **Baseline das restrições:** `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` → 0 falhas. Registre a saída.
3. **Ferramentas:**
   1. `mkdir -p /c/Dev/mba/.tools/plantuml`; baixe o `plantuml.jar` da **última release oficial** (GitHub `plantuml/plantuml`, asset `plantuml-<versão>.jar` ou `plantuml.jar`) com `curl -L -o /c/Dev/mba/.tools/plantuml/plantuml.jar <url>`; registre versão e URL.
   2. `java -jar /c/Dev/mba/.tools/plantuml/plantuml.jar -version`. Se falhar por `UnsupportedClassVersionError` (Java 8 antigo demais): **decida e registre em history.md**; registre o bloqueio B-02 no `README.md` das instruções (ação do usuário: instalar JRE ≥ 11 no Windows — ex.: `winget install EclipseAdoptium.Temurin.21.JRE` — ou no WSL — `sudo apt-get install -y default-jre-headless`). Como diagnóstico, pode testar uma release antiga que rode em Java 8, mas **não** dê CA-C4-02 por verificável com ela sem registrar a diferença de versão.
   3. Crie `C:/Dev/mba/.tools/plantuml/teste-c4.puml` com `@startuml` / `!include <C4/C4_Container>` / `Person(p, "Pessoa")` / `System(s, "Sistema")` / `Rel(p, s, "Usa", "HTTPS")` / `@enduml` e rode `java -jar plantuml.jar -checkonly "C:/Dev/mba/.tools/plantuml/*.puml"; echo $?` → `0`.
   4. Inventário opcional: `node --version`, `npx --version` (para validar Mermaid localmente na Fase 05), `wsl -l -v`.
4. **Plugins do professor (somente leitura, DEC-08):** leia `https://github.com/devfullcycle/claude-mkt-place` (via `gh api repos/devfullcycle/claude-mkt-place/contents` ou navegador) e localize os prompts do gerador de ADRs e do gerador de C4. Salve em `docs/instructions/work/plugins-professor.md`: caminho de cada prompt no repositório do marketplace, resumo do que pedem, e as **divergências com este desafio** (status traduzidos, `Needs Input` traduzido, formato de data, ausência de commits, C4 a partir de FDD). Não instale nada.
5. **Dossiê de fontes** em `docs/instructions/work/` (Camada 1):
   - `git-log.txt`: `git log --reverse --date=short --format='%h %ad %an | %s' 683762f` (todos os commits);
   - `git-log-stat.txt`: `git log --reverse --date=short --stat --format='=== %h %ad %an | %s' 683762f`;
   - `arquivos-removidos.txt`: `git log --diff-filter=D --name-only --date=short --format='--- %h %ad %s' 683762f`;
   - `rastros-datas.txt`: lista de todas as datas que aparecem em cada rastro (ex.: `grep -oE '20[0-9]{2}-[0-9]{2}-[0-9]{2}' <arquivo> | sort -u`, por arquivo) — útil para a regra "data coincide com rastro citado";
   - `head-inventario.md`: árvore versionada do HEAD resumida (`git ls-files` agrupado por diretório), serviços do `docker-compose.yml`, rotas (`routes/*.php`), comandos `app/Console/Commands/*`, `config/lembretes.php`, middlewares registrados em `app/Http/Kernel.php`, eventos/listeners em `app/Providers/EventServiceProvider.php` e nomes das variáveis do `.env.example` (só nomes).
6. **Leitura integral dos rastros** (os 7 arquivos listados em `00-analise.md` §6) e anotação em `docs/instructions/work/notas-rastros.md`: para cada rastro, lista de decisões mencionadas com data e citação curta (≤ 2 linhas) do trecho — sem interpretar ainda. Marque contradições percebidas.
7. Atualize `delivery.md` e acrescente a entrada em `history.md` (inclua versão do PlantUML, versão do Java e a URL do jar). Commit só de instruções.

## 7. Critérios de pronto (DoD)

| # | Verificação | Comando ou efeito observável | Resultado esperado | IDs |
| --- | --- | --- | --- | --- |
| 1 | Branch de trabalho | `git branch --show-current` | `develop` | I7 |
| 2 | Clone completo | `git rev-parse --is-shallow-repository` | `false` | OBJ-06, DICA-01, TEC-05 |
| 3 | Restrições verdes | `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` | CA-RST-01, CA-RST-02, RST-03, FLX-01 |
| 4 | PlantUML + Java compilam C4 | `java -jar C:/Dev/mba/.tools/plantuml/plantuml.jar -checkonly "C:/Dev/mba/.tools/plantuml/*.puml"; echo $?` | `0` (ou bloqueio B-02 registrado no README das instruções) | TEC-04, DICA-03 |
| 5 | Jar fora do repo | `git status --short \| grep -i plantuml` | vazio | RST-01 |
| 6 | Dossiê criado | `ls docs/instructions/work/` | `git-log.txt git-log-stat.txt arquivos-removidos.txt rastros-datas.txt head-inventario.md notas-rastros.md plugins-professor.md` | DICA-01, DICA-02, TEC-06 |
| 7 | `git-log.txt` completo | `wc -l < docs/instructions/work/git-log.txt` | `163` | TEC-05 |
| 8 | Nenhuma mudança fora de docs/instructions | `git status --short \| grep -v '^?? docs/instructions/\| docs/instructions/'` e regra 4 do EXECUTOR | vazio | RST-01 |
| 9 | Registro | última entrada de `history.md` é desta fase; IDs acima em `delivery.md` como `implementado` | presente | — |

## 8. Evidências e registro

- `delivery.md`: IDs da tabela acima → `implementado`, com a saída dos comandos do DoD como evidência (ou `bloqueado` + B-02 para TEC-04 se for o caso).
- `history.md`: versões (Java, PlantUML), URL do jar, resultado do baseline, observações sobre os plugins e **qualquer erro da IA** já percebido (ex.: afirmação sobre os rastros que a leitura desmentiu).

## 9. Commits

- `docs(instructions): plano de execução inicial` (instruções) — se ainda não existir.
- `docs(instructions): fase 01 — dossiê de fontes e ambiente verificado` (instruções).
- Nenhum commit de entrega nesta fase.

## 10. Handoff

- Fase 02 recebe: dossiê em `docs/instructions/work/`, notas dos rastros, notas dos plugins e o caminho do `plantuml.jar`.
- Árvore: `develop` limpa, só com commits de instruções acima do `683762f`.
