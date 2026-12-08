# history — log de execução (só acrescenta; nunca reescreva entradas)

> Camada 1 — não vai para a `main`. Os prompts reais e os erros da IA registrados aqui alimentam o `README.md` de entrega (Fase 08). Registre no momento em que acontecem.

## 2026-12-08 08:56 — planejamento — planejador (subagente) — Claude Code (Claude Agent SDK), modelo Claude Opus 5.5 (`claude-opus-5-5`)

- Ação: execução de `C:/Dev/mba/PROMPT.MD` com `DESAFIO=mba-ia-desafio-arqueologia-de-decisoes MODO=PLANEJAR`. Inventário Git (`status`, `branch -a`, `remote -v`, `tag`, `log`, `rev-list --count`), leitura das duas cópias do enunciado (`CHALLENGE.MD` e `git show 683762f:README.md`), leitura integral dos 7 rastros, do `docker-compose.yml`, `composer.json`, rotas, `config/lembretes.php` e dos nomes do `.env.example`; histórico completo (163 commits) e arquivos removidos; inventário do ambiente (git, gh, Java, Docker, WSL, curl); confirmação via `gh` de que `origin` é fork público e de que o `main` do upstream = `683762f`.
- Resultado: criados `docs/instructions/{README.md,00-analise.md,EXECUTOR.md,delivery.md,history.md}`, `plans/phase-01…09`, `tools/verificar-entrega.sh`, diretórios `audits/` e `work/`; `CHALLENGE.MD` (não rastreado) movido da raiz para `docs/instructions/CHALLENGE.MD` sem alteração. Estratégia de Git A. Nenhum commit, branch ou push.
- Commits: nenhum (o usuário cria a `develop` e faz o commit sugerido).
- Evidências:
  - `git rev-parse HEAD` → `683762ff17c93179b597bb06c703a80d82d82d06`; `git rev-parse --is-shallow-repository` → `false`; `git ls-files --error-unmatch CHALLENGE.MD` → erro (não rastreado) → movido.
  - `gh repo view eloi-goncalves/mba-ia-desafio-arqueologia-de-decisoes --json isFork,visibility,parent` → `isFork: true`, `PUBLIC`, parent `devfullcycle/...`; `gh api repos/devfullcycle/mba-ia-desafio-arqueologia-de-decisoes/commits/main --jq .sha` → `683762ff…`.
  - `java -version` → `1.8.0_472` (Windows); WSL Ubuntu sem Java; `docker` ausente no Git Bash.
  - `FASE=restricoes bash docs/instructions/tools/verificar-entrega.sh` → 0 falhas (baseline).
- Prompts usados (verbatim):

  ```text
  ultrathink. Leia e execute C:/Dev/mba/PROMPT.MD com DESAFIO=mba-ia-desafio-arqueologia-de-decisoes MODO=PLANEJAR.
  ```
- Erros da IA detectados:
  1. **Verificador mecânico com regex errada (escrito pela IA planejadora).** A primeira versão de `tools/verificar-entrega.sh` procurava `**Status**:` mas o formato fixado é `**Status:**` (dois-pontos dentro do negrito); usava classes com acento (`[cç]`, `[oõ]`) em `grep -E`, que quebram em bytes multibyte; e lia as relações com `read a tipo b`, partindo "superseded by" em dois campos. **Evidência:** teste em clone de rascunho (fora do repo) com 8 ADRs fictícias corretas → o script reportou `FALHA … sem '- **Status:** …'` e `FALHA … sem seção /op[cç][oõ]es consideradas/` em todas, e `ADR-001 aponta para ADR-by 002 inexistente`. **Correção:** regex `\*\*Status:?\*\*:?`, alternâncias `(c|ç)` no lugar de colchetes, relações gravadas com separador `|` e `IFS='|'`; re-teste com casos positivos e negativos (data fora de ordem, hash inexistente `deadbeef1`, status "Aceito", link para ADR inexistente, reciprocidade ausente) → todas as falhas esperadas detectadas e nenhuma falsa.
  2. **Edição por script Python com texto acentuado num heredoc do Git Bash** falhou (`AssertionError` — o texto acentuado chegou corrompido ao Python, então a busca não casou). **Evidência:** saída do Python mostrando `op[c�][o�]es`. **Correção:** edições feitas pela ferramenta de edição de arquivos, sem heredoc.
- Riscos e pendências: B-01 (criar `develop`) e B-02 potencial (Java 8 × `plantuml.jar` atual) — ver `README.md` das instruções; perguntas P1–P8 em `00-analise.md` §10.
