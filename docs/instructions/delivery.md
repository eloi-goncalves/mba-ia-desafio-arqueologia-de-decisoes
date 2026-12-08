# delivery — rastreabilidade requisito → fase → artefato → verificação → evidência → status

> Camada 1 — não vai para a `main`. Status: `pendente` → `em andamento` → `implementado` (executor) → `verificado` (só verificador/ANALYZER); ou `bloqueado` (com motivo). O executor nunca marca `verificado`.
> Atalho: `V` = `bash docs/instructions/tools/verificar-entrega.sh` (com `FASE=` e/ou `REF=main` quando indicado). `BASE` = `683762ff17c93179b597bb06c703a80d82d82d06`.

| ID | Exigência | Origem | Fase | Artefato(s) | Verificação (comando ou efeito) | Evidência | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OBJ-01 | ADRs 2019–2025 com ciclo de vida e evidências | Objetivo | 02, 03, 04 | `docs/adrs/ADR-*.md` | `FASE=adrs V` → 0 | | pendente |
| OBJ-02 | Índice com linha do tempo, grafo e descartados | Objetivo | 05 | `docs/adrs/README.md` | `FASE=indice V` → 0 | | pendente |
| OBJ-03 | HLD do sistema de hoje | Objetivo | 06 | `docs/HLD.md` | `FASE=hld V` → 0 + leitura | | pendente |
| OBJ-04 | C4 níveis 1–3 do sistema de hoje | Objetivo | 07 | `docs/c4/horalis-c{1,2,3}.puml` | `FASE=c4 V` com `PLANTUML_JAR` → 0 | | pendente |
| OBJ-05 | README de como a IA foi conduzida | Objetivo | 08 | `README.md` | `FASE=readme V` → 0 + verificador | | pendente |
| OBJ-06 | Fork público, clone completo | Repositório base | 01, 09 | fork `eloi-goncalves/...` | `gh repo view --json isFork,visibility`; `git rev-parse --is-shallow-repository` → false | Planejamento: isFork=true, PUBLIC, não raso | em andamento |
| REQ-1.1 | Uma decisão por ADR; nome `ADR-NNN-kebab.md`; 001 sem buracos; ordem cronológica | Req. 1 | 02, 03, 04 | `docs/adrs/ADR-*.md` | `FASE=adrs V` (numeração, padrão, ordem) + verificador | | pendente |
| REQ-1.2 | Status e data AAAA-MM-DD; status do curso; relações com termos e link | Req. 1 | 03, 04 | idem | `FASE=adrs V` (status, data, links, reciprocidade) | | pendente |
| REQ-1.3 | Data da decisão sustentada por commit/rastro citado | Req. 1 | 02, 03, 04 | idem + `docs/adrs/mapeamento.md` | `FASE=adrs V` ("data … sustentada") | | pendente |
| REQ-1.4 | Corpo: contexto, opções, decisão, consequências +/− | Req. 1 | 03, 04 | idem | `FASE=adrs V` (seções) | | pendente |
| REQ-1.5 | ≥ 1 hash e ≥ 1 arquivo + rastros do porquê | Req. 1 | 03, 04 | idem | `FASE=adrs V` (hashes/caminhos) | | pendente |
| REQ-1.6 | Porquê/alternativas das fontes; senão Needs Input | Req. 1 | 02, 03, 04 | idem | verificador cético por ADR; `grep -l 'Needs Input'` | | pendente |
| REQ-1.7 | Divergência de fontes registrada, com fonte adotada e porquê | Req. 1 | 02, 04 | ADR de `tenant_id` (e outras se houver) | `grep -l 'Divergência'` + leitura | | pendente |
| REQ-1.8 | 8 a 16 ADRs | Req. 1 | 02, 04 | `docs/adrs/ADR-*.md` | `FASE=adrs V` (faixa) | | pendente |
| REQ-1.9 | Intermediários em `docs/adrs/` fora do padrão de nome | Req. 1 | 02 | `docs/adrs/mapeamento.md` | `ls docs/adrs` | | pendente |
| REQ-2.1 | `docs/adrs/README.md` com linha do tempo de todas as ADRs | Req. 2 | 05 | `docs/adrs/README.md` | `FASE=indice V` | | pendente |
| REQ-2.2 | Mermaid com relações | Req. 2 | 05 | idem | `FASE=indice V` (pares) | | pendente |
| REQ-2.3 | Descartados com justificativa pelos 3 Es | Req. 2 | 02, 05 | idem + mapeamento | `FASE=indice V` (≥ 4) + verificador | | pendente |
| REQ-3.1 | HLD retrata o HEAD, conferido no código | Req. 3 | 06 | `docs/HLD.md` | verificador inventário × HEAD | | pendente |
| REQ-3.2 | HLD com as 10 seções | Req. 3 | 06 | idem | `FASE=hld V` | | pendente |
| REQ-3.3 | HLD linka ADRs vigentes | Req. 3 | 06 | idem | `FASE=hld V` (links/AVISOS) | | pendente |
| REQ-4.1 | C1, C2, C3 em PlantUML C4, nível no nome | Req. 4 | 07 | `docs/c4/*.puml` | `FASE=c4 V` | | pendente |
| REQ-4.2 | C2: tecnologia/protocolo em cada relação | Req. 4 | 07 | `docs/c4/horalis-c2.puml` | `grep Rel … awk NF<4` vazio | | pendente |
| REQ-4.3 | Mesmo sistema do HLD (hoje) | Req. 4 | 07 | `docs/c4/*.puml` | verificador C4 × HLD | | pendente |
| REQ-5.1 | README do processo (ferramentas, organização, prompts, erros, navegação) | Req. 5 | 08 | `README.md` | `FASE=readme V` + verificador | | pendente |
| REQ-5.2 | Link para o enunciado original (opcional) | Req. 5 | 08 | `README.md` | URL do upstream no commit base presente | | pendente |
| TEC-01 | MADR | Req. 1 | 03, 04 | ADRs | seções MADR/PT no gate | | pendente |
| TEC-02 | Mermaid renderiza no GitHub | Req. 2 | 05, 09 | `docs/adrs/README.md` | mermaid-cli local (opcional) + render no GitHub após push | | pendente |
| TEC-03 | PlantUML + biblioteca C4 | Req. 4 | 07 | `docs/c4/*.puml` | `FASE=c4 V` (`!include <C4/`) | | pendente |
| TEC-04 | `plantuml.jar` oficial + Java | CA C4 | 01, 07, 09 | `C:/Dev/mba/.tools/plantuml/plantuml.jar` (fora do repo) | `java -jar … -checkonly` → 0 | | pendente |
| TEC-05 | Git com histórico completo | CA/Fluxo | 01, 09 | — | `git rev-parse --is-shallow-repository` → false; `git-log.txt` 163 linhas | | pendente |
| TEC-06 | Ferramentas de IA livres; plugins do professor como ponto de partida | IA e ferramentas | 01, 08 | `docs/instructions/work/plugins-professor.md`; `README.md` | arquivo existe; README declara ferramentas | | pendente |
| RST-01 | Trabalho só em `docs/adrs/`, `docs/HLD.md`, `docs/c4/`, `README.md` | Restrições | todas | — | `FASE=restricoes V` → 0 | Planejamento: baseline 0 falhas | em andamento |
| RST-02 | Fonte errada/incompleta: registrar, não corrigir | Restrições | 03, 04, 06 | ADRs, HLD | `git diff --stat BASE -- contexto docs/ARQUITETURA.md docs/postmortems` vazio | | pendente |
| RST-03 | Histórico intacto; commits por cima; hashes existem no fork | Restrições | 01, 09 | — | `git merge-base --is-ancestor BASE main` → 0 | | pendente |
| RST-04 | ADR sem decisão nova/opinião; riscos no HLD | Restrições | 02–06 | ADRs, `docs/HLD.md` §Riscos | verificador + leitura | | pendente |
| CA-ADR-01 | 8–16 `ADR-NNN-*.md`, 001 sem buracos, ordem de data | CA ADRs | 02, 04, 09 | ADRs | `FASE=adrs V` | | pendente |
| CA-ADR-02 | Status + data + seções | CA ADRs | 03, 04 | ADRs | `FASE=adrs V` | | pendente |
| CA-ADR-03 | Uma decisão por ADR | CA ADRs | 02, 03, 04 | ADRs | verificadores (fusão) | | pendente |
| CA-ADR-04 | ≥ 1 hash e ≥ 1 caminho; `cat-file -e`; `git log main -- <caminho>` | CA ADRs | 03, 04, 09 | ADRs | `REF=main V` no clone limpo | | pendente |
| CA-ADR-05 | Data = commit/rastro citado e dentro da janela | CA ADRs | 02, 03, 04, 09 | ADRs + mapeamento | `FASE=adrs V` + janela no mapeamento | | pendente |
| CA-ADR-06 | ≥ 8 decisões da lista do avaliador | CA ADRs | 02, 04, 09 | ADRs | revisão de conjunto (Fase 04) + verificador independente (Fase 09) | | pendente |
| CA-ADR-07 | Nenhuma ADR de não-matéria | CA ADRs | 02, 04, 05 | ADRs, descartados | grep de não-matéria vazio + verificador | | pendente |
| CA-ADR-08 | Relações sustentadas, com link; recíprocas; Superseded | CA ADRs | 03, 04 | ADRs | `FASE=adrs V` (reciprocidade/status) | | pendente |
| CA-ADR-09 | Needs Input onde as fontes não respondem | CA ADRs | 02, 03, 04 | ADRs | `grep -l 'Needs Input'` ≥ 2 + verificador | | pendente |
| CA-ADR-10 | Divergência registrada e fonte adotada justificada | CA ADRs | 02, 04 | ADR de `tenant_id` | leitura + verificador | | pendente |
| CA-IDX-01 | Lista todas as ADRs (nº, título, status, data, link) | CA Índice | 05 | `docs/adrs/README.md` | `FASE=indice V` | | pendente |
| CA-IDX-02 | Mermaid renderiza; setas = metadados | CA Índice | 05, 09 | idem | `FASE=indice V` + render no GitHub | | pendente |
| CA-IDX-03 | ≥ 4 descartados com evidência e 3 Es | CA Índice | 05 | idem | `FASE=indice V` + hashes válidos | | pendente |
| CA-HLD-01 | 10 seções | CA HLD | 06 | `docs/HLD.md` | `FASE=hld V` | | pendente |
| CA-HLD-02 | Retrata o HEAD; nada extinto; todos os containers | CA HLD | 06 | idem | checklist de extintos + 7 serviços | | pendente |
| CA-HLD-03 | Linka ADRs vigentes | CA HLD | 06 | idem | `FASE=hld V` | | pendente |
| CA-C4-01 | 1 arquivo por nível, nível no nome, biblioteca C4 | CA C4 | 07 | `docs/c4/*.puml` | `FASE=c4 V` | | pendente |
| CA-C4-02 | `-checkonly` código 0 | CA C4 | 07, 09 | idem | `java -jar … -checkonly "docs/c4/*.puml"` | | pendente |
| CA-C4-03 | C1 pessoas/externos; C2 todos os containers + tecnologia; C3 componentes do app; nada extinto | CA C4 | 07 | idem | grep de containers + verificador | | pendente |
| CA-RD-01 | Ferramentas de IA e papel | CA README | 08 | `README.md` | leitura + verificador × history.md | | pendente |
| CA-RD-02 | Organização: ordem de investigação e produção | CA README | 08 | idem | leitura | | pendente |
| CA-RD-03 | ≥ 2 prompts reais em blocos de código | CA README | 08 | idem | `FASE=readme V` + verbatim × history.md | | pendente |
| CA-RD-04 | ≥ 2 erros reais da IA com evidência e correção | CA README | 08 (registro em todas) | idem | verificador × history.md | Planejamento: 1 erro real registrado (verificador com regex errada) | em andamento |
| CA-RD-05 | Onde está cada parte + ordem de leitura | CA README | 08 | idem | links resolvem | | pendente |
| CA-RST-01 | BASE ancestral da `main` | CA Restrições | 01, 09 | — | `git merge-base --is-ancestor BASE main; echo $?` → 0 | Planejamento: OK em HEAD | em andamento |
| CA-RST-02 | Nada mudou fora do escopo | CA Restrições | 01, 09 | — | `git diff --stat BASE main -- . ':!docs/adrs' ':!docs/HLD.md' ':!docs/c4' ':!README.md'` vazio | Planejamento: vazio em HEAD | em andamento |
| FLX-01 | Clone completo + restrições | Fluxo | 01, 09 | — | clone em `C:/Dev/mba/.verify/` + comandos | | pendente |
| FLX-02 | Lista ADRs: faixa, numeração, ordem de data | Fluxo | 04, 09 | ADRs | `REF=main V` | | pendente |
| FLX-03 | Metadados, seções, data, hashes e caminhos | Fluxo | 03, 04, 09 | ADRs | `REF=main V` + amostragem manual | | pendente |
| FLX-04 | Cruzamento com a lista interna | Fluxo | 02, 04, 09 | ADRs | verificador independente (Fase 09) | | pendente |
| FLX-05 | Índice no GitHub: lista, Mermaid renderizado, descartados | Fluxo | 05, 09 | `docs/adrs/README.md` | página no GitHub após push | | pendente |
| FLX-06 | HLD × estado atual; links para ADRs | Fluxo | 06, 09 | `docs/HLD.md` | `FASE=hld V` + leitura | | pendente |
| FLX-07 | `plantuml.jar` oficial, `-checkonly`, leitura dos 3 níveis | Fluxo | 07, 09 | `docs/c4/*.puml` | `-checkonly` → 0 | | pendente |
| FLX-08 | Leitura do README | Fluxo | 08, 09 | `README.md` | `FASE=readme V` + leitura | | pendente |
| FLX-09 | Hash inexistente/caminho inventado reprova | Fluxo | 03, 04, 09 | ADRs | `cat-file -e` / `git log main --` em todos | | pendente |
| ENT-01 | Link do fork público com tudo na `main` | Entrega | 09 | `origin/main` | `git ls-remote origin refs/heads/main` = `main` local | | pendente |
| ENT-02 | Estrutura sugerida | Entrega | 05–09 | árvore | `ls README.md docs/adrs/README.md docs/HLD.md docs/c4/horalis-c1.puml …` | | pendente |
| ENT-03 | Seções do README | Req. 5 + CA | 08 | `README.md` | leitura | | pendente |
| FORA-01 | Não produzir PRD, RFC, FDD, LLD | Fora de escopo | todas | — | `git diff --name-only BASE main` só com os artefatos previstos | | pendente |
| FORA-02 | Não produzir C4 nível 4 | Fora de escopo | 07 | — | nenhum `*c4*.puml`/nível 4 | | pendente |
| FORA-03 | Não produzir engineering guidelines | Fora de escopo | todas | — | idem FORA-01 | | pendente |
| FORA-04 | Nenhum mecanismo de atualização automática | Fora de escopo | todas | — | nenhum workflow/hook/script versionado | | pendente |
| FORA-05 | Não corrigir bugs nem refatorar | Fora de escopo | todas | — | `FASE=restricoes V` → 0 | | pendente |
| FORA-06 | Não descrever o interior do app mobile | Fora de escopo | 06, 07 | HLD, C4 | leitura | | pendente |
| DICA-01 | Clone raso | Dicas | 01, 09 | — | `is-shallow-repository` → false | Planejamento: false | em andamento |
| DICA-02 | Plugins do professor: adaptar ADR (status, Needs Input, data, commits) e C4 (sem FDD) | Dicas | 01, 03, 04, 07, 08 | ADRs, C4, README | gate (status traduzido) + README descreve a adaptação | | pendente |
| DICA-03 | Compilar diagramas cedo | Dicas | 01, 07 | — | `-checkonly` após cada nível (history.md) | | pendente |
| DICA-04 | Porquê sem fonte = Needs Input | Dicas | 02–04 | ADRs | verificadores céticos | | pendente |
| DICA-05 | Rodar a app não é requisito | Dicas | 01 | — | decisão DEC-07 registrada | Planejamento: Docker ausente; não necessário | em andamento |
