# Fase 09 — Verificação final em clone limpo, invariantes, promoção e publicação

> Sub-prompt autocontido para um subagente executor de contexto novo. Camada 1 — não vai para a main.
> Leia antes, nesta ordem: `docs/instructions/EXECUTOR.md` → este arquivo → as seções do enunciado listadas em §3.

| Depende de | Paralela com | Branch / worktree | IDs cobertos |
| --- | --- | --- | --- |
| Fase 08 (verificado) | nenhuma | `<repo>` em `develop`; promoção na `main` (só com autorização); clones em `C:/Dev/mba/.verify/` | ENT-01, ENT-02, OBJ-06, RST-01, RST-03, CA-RST-01, CA-RST-02, CA-ADR-01, CA-ADR-04, CA-ADR-05, CA-IDX-02, CA-C4-02, FLX-01, FLX-02, FLX-03, FLX-04, FLX-05, FLX-06, FLX-07, FLX-08, FLX-09, I1–I7 |

## 1. Objetivo

A entrega é verificada como o avaliador verificaria — num **clone limpo, completo, numa pasta nova**, seguindo o Fluxo do avaliador do passo 1 ao 8 —, os invariantes I1–I7 são provados, e a promoção `develop → main` e o push ficam **prontos** (executados apenas se as autorizações A2/A3 estiverem marcadas), terminando com `origin/main` re-verificada e o Mermaid conferido renderizado no GitHub.

## 2. Contexto mínimo

- Entrega completa na `develop` (Fases 02–08): `docs/adrs/ADR-*.md`, `docs/adrs/README.md`, `docs/adrs/mapeamento.md`, `docs/HLD.md`, `docs/c4/horalis-c{1,2,3}.puml`, `README.md`.
- Estratégia A: a `main` recebe, por cherry-pick, só os commits de entrega (commits só de `docs/instructions/` ficam na `develop`). A `develop` **não** é publicada (P1).
- COMMIT_BASE `683762ff17c93179b597bb06c703a80d82d82d06`; `origin` = `https://github.com/eloi-goncalves/mba-ia-desafio-arqueologia-de-decisoes.git` (fork público).
- O verificador mecânico **não está na `main`** (é Camada 1): rode-o pelo caminho absoluto do checkout da `develop` de dentro do clone: `REF=main bash C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes/docs/instructions/tools/verificar-entrega.sh`.

## 3. Leitura obrigatória

- `docs/instructions/CHALLENGE.MD`: "Critérios de aceite" (todos), "Fluxo do avaliador", "Entrega".
- `docs/instructions/README.md` (tabela **Autorizações**), `docs/instructions/delivery.md`, `docs/instructions/EXECUTOR.md` (invariantes).

## 4. Pré-condições

| Comando | Resultado esperado |
| --- | --- |
| `git branch --show-current` | `develop` |
| `git status --short` | vazio |
| `PLANTUML_JAR=C:/Dev/mba/.tools/plantuml/plantuml.jar bash docs/instructions/tools/verificar-entrega.sh; echo $?` | `0` (na `develop`; AVISO de docs/instructions é esperado) |
| Todos os IDs ≠ FORA em `delivery.md` | `implementado` ou `verificado` |
| Commits mistos | `for c in $(git rev-list 683762f..develop); do f=$(git diff-tree --no-commit-id --name-only -r $c); i=$(printf '%s\n' "$f" \| grep -c '^docs/instructions/'); t=$(printf '%s\n' "$f" \| grep -c .); [ $i -gt 0 ] && [ $i -ne $t ] && echo MISTO $c; done` → nada impresso (I6) |

## 5. Restrições da fase

- Nada de corrigir conteúdo aqui: achou falha → registre, marque o ID como `bloqueado`/`pendente` com o motivo e **pare e reporte** (o orquestrador abre ciclo de correção ou REPLANEJAR).
- I7: `git switch main`, cherry-pick na `main` (A2) e `git push origin main` (A3) **só** com a marca de autorizado na tabela Autorizações. Sem autorização: deixe os comandos prontos no relatório e pare depois do passo 3.
- Nunca `--force`, nunca `--depth`, nunca publicar a `develop`.
- Clones de verificação em `C:/Dev/mba/.verify/` (fora de `challengs/`); não deixe nada de verificação dentro do repo.

## 6. Passos

1. **Ensaio na `develop` (sem autorização necessária):** gate completo (pré-condição) + checagem de commits mistos.
2. **Ensaio de promoção sem tocar a `main` real** — clone local descartável:

   ```bash
   V=/c/Dev/mba/.verify/arqueologia-ensaio-$(date +%Y%m%d%H%M)
   git clone --no-hardlinks C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes "$V"
   cd "$V" && git switch main 2>/dev/null || git switch -c main origin/main
   git fetch origin develop:develop
   for c in $(git rev-list --reverse --no-merges --right-only --cherry-pick main...develop); do
     f=$(git diff-tree --no-commit-id --name-only -r "$c")
     n_inst=$(printf '%s\n' "$f" | grep -c '^docs/instructions/'); n_tot=$(printf '%s\n' "$f" | grep -c .)
     [ "$n_inst" -eq "$n_tot" ] && continue
     [ "$n_inst" -gt 0 ] && { echo "commit misto $c: viola I6"; break; }
     git cherry-pick "$c" || break
   done
   ```
   (No clone, `origin` aponta para o repo local; a `main` local do clone parte de `683762f`.)
3. **Fluxo do avaliador no ensaio** (dentro de `$V`, na `main` promovida):
   - FLX-01: `git rev-parse --is-shallow-repository` → `false`; `git merge-base --is-ancestor 683762ff17c93179b597bb06c703a80d82d82d06 main; echo $?` → `0`; `git diff --stat 683762ff17c93179b597bb06c703a80d82d82d06 main -- . ':!docs/adrs' ':!docs/HLD.md' ':!docs/c4' ':!README.md'` → vazio.
   - FLX-02/03/05/06/08 + invariantes: `REF=main PLANTUML_JAR=C:/Dev/mba/.tools/plantuml/plantuml.jar bash C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes/docs/instructions/tools/verificar-entrega.sh; echo $?` → `0`.
   - FLX-03 literal (como o avaliador): para cada ADR, extraia hashes e caminhos e rode `git cat-file -e <hash>` e `git log main --oneline -- <caminho>` (o script faz isso; confirme por amostragem manual de ≥ 3 ADRs).
   - FLX-07: `java -jar C:/Dev/mba/.tools/plantuml/plantuml.jar -checkonly "docs/c4/*.puml"; echo $?` → `0`. Opcional: repetir em Linux (WSL) se houver Java lá.
   - Invariantes §9.3:
     ```bash
     git ls-tree -r --name-only main | grep -E '^docs/instructions/|^CHALLENGE\.MD$'               # vazio (I1)
     git log main --format= --name-only | grep -E '^docs/instructions/|^CHALLENGE\.MD$' | head -1   # vazio (I1, histórico)
     git grep -n -I -e 'docs/instructions' -e 'CHALLENGE.MD' main                                   # vazio (I3)
     git merge-base --is-ancestor 683762ff17c93179b597bb06c703a80d82d82d06 main && echo "I5 ok"     # I5
     git diff --stat main develop                                                                   # só docs/instructions/** (I2, I6)
     ```
   - FLX-04 (leitura humana, por um subagente **verificador** de contexto novo, distinto de todos os executores): reler o conjunto de ADRs contra as fontes e responder: ≥ 8 decisões arquiteturais claras? algum caso de "não é ADR"? relações sustentadas pelas fontes estão todas? Needs Input onde as fontes calam? divergência registrada? HLD e C4 sem nada extinto e com todos os containers? Devolver PASS/FAIL por item com evidência.
   Se tudo PASS: registre e siga. Se FAIL: pare e reporte.
4. **Promoção real (somente com A2 autorizada):** em `<repo>`: `git switch main` → receita do passo 2 (com `develop` local) → comandos de invariantes do passo 3 → `git switch develop`.
5. **Publicação (somente com A3 autorizada):** `git push origin main` (fast-forward sobre `683762f`; nunca `--force`).
6. **Re-verificação pós-publicação (após A3):**
   ```bash
   W=/c/Dev/mba/.verify/arqueologia-origin-$(date +%Y%m%d%H%M)
   git clone https://github.com/eloi-goncalves/mba-ia-desafio-arqueologia-de-decisoes.git "$W"   # sem --depth
   cd "$W" && REF=main PLANTUML_JAR=C:/Dev/mba/.tools/plantuml/plantuml.jar bash C:/Dev/mba/challengs/mba-ia-desafio-arqueologia-de-decisoes/docs/instructions/tools/verificar-entrega.sh
   git ls-remote origin   # só refs/heads/main (e HEAD); nenhuma develop, nenhuma tag
   ```
   e confira no navegador `https://github.com/eloi-goncalves/mba-ia-desafio-arqueologia-de-decisoes/blob/main/docs/adrs/README.md` que o **Mermaid renderiza** (FLX-05) — se o executor não tiver navegador, peça a confirmação ao usuário e registre a resposta.
7. Atualize `delivery.md` (o verificador desta fase marca `verificado` os IDs comprovados no clone limpo; o executor só marca `implementado`) e o `README.md` das instruções (tabela de fases, autorizações usadas); entrada em `history.md`. Commit só de instruções na `develop`.

## 7. Critérios de pronto (DoD)

| # | Verificação | Comando ou efeito observável | Resultado esperado | IDs |
| --- | --- | --- | --- | --- |
| 1 | Clone completo | `git -C $V rev-parse --is-shallow-repository` | `false` | FLX-01, OBJ-06 |
| 2 | Ancestralidade | `git -C $V merge-base --is-ancestor 683762f… main; echo $?` | `0` | CA-RST-01, RST-03, I5 |
| 3 | Nada fora do escopo | `git -C $V diff --stat 683762f… main -- . ':!docs/adrs' ':!docs/HLD.md' ':!docs/c4' ':!README.md'` | vazio | CA-RST-02, RST-01 |
| 4 | Gate completo na main promovida | `REF=main PLANTUML_JAR=… bash …/verificar-entrega.sh; echo $?` | `0` | FLX-02, FLX-03, FLX-05, FLX-06, FLX-08, CA-ADR-01, CA-ADR-04, CA-ADR-05, FLX-09 |
| 5 | PlantUML como o avaliador | `java -jar …/plantuml.jar -checkonly "docs/c4/*.puml"; echo $?` | `0` | CA-C4-02, FLX-07 |
| 6 | I1 árvore e histórico | dois primeiros comandos de invariantes | vazios | I1 |
| 7 | I3 | `git grep … main` | vazio | I3 |
| 8 | I2/I6 | `git diff --stat main develop` | só `docs/instructions/**` | I2, I6 |
| 9 | Leitura independente | relatório PASS do verificador (passo 3, FLX-04) | PASS em todos os itens | FLX-04 |
| 10 | Publicado (se A3) | `git ls-remote origin refs/heads/main` = `git rev-parse main`; nenhuma `develop` remota | igual | ENT-01, I2, I4 |
| 11 | Mermaid renderiza no GitHub (se A3) | confirmação visual registrada | renderizado | CA-IDX-02, FLX-05 |
| 12 | Autorizações respeitadas | toda ação de branch/push tem data na tabela Autorizações | ok | I7 |

## 8. Evidências e registro

- `delivery.md`: coluna Evidência com as saídas dos comandos no clone limpo; status `verificado` (pelo verificador) ou `bloqueado` com motivo.
- `history.md`: hashes da `main` promovida, caminho dos clones, resultado do verificador independente, autorizações usadas.
- `README.md` das instruções: tabela de fases atualizada.

## 9. Commits

- Na `main` (A2): apenas os cherry-picks dos commits de entrega (mensagens originais).
- Na `develop`: `docs(instructions): fase 09 — verificação final e publicação` (instruções).

## 10. Handoff

- Ao orquestrador: link do fork (`https://github.com/eloi-goncalves/mba-ia-desafio-arqueologia-de-decisoes`), hash da `main` publicada, resultado do gate, pendências. Próximo passo do ciclo: auditoria independente com `C:/Dev/mba/ANALYZER.MD`.
