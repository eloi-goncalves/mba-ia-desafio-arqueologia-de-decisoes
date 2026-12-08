#!/usr/bin/env bash
# Camada 1 (docs/instructions) — NUNCA vai para a main.
# Verificador mecânico dos critérios de aceite do desafio "Arqueologia de Decisões".
# Reproduz o que o avaliador confere por comando; NÃO substitui a leitura humana
# (cobertura da lista interna, 3 Es, qualidade do porquê, etc.).
#
# Uso (na raiz de um checkout/clone do fork):
#   bash docs/instructions/tools/verificar-entrega.sh                 # REF=HEAD, árvore atual
#   REF=main bash <caminho>/verificar-entrega.sh                      # num clone limpo da main
#   PLANTUML_JAR=C:/Dev/mba/.tools/plantuml/plantuml.jar bash ...     # também roda o -checkonly
#   FASE=adrs bash ...   # limita a: adrs | indice | hld | c4 | readme | restricoes | tudo (padrão)
#
# Saída: linhas "OK", "FALHA" e "AVISO". Código de saída 1 se houver qualquer FALHA.

set -u
BASE="${COMMIT_BASE:-683762ff17c93179b597bb06c703a80d82d82d06}"
REF="${REF:-HEAD}"
FASE="${FASE:-tudo}"
ADR_DIR="docs/adrs"
falhas=0
ok()    { printf 'OK     %s\n' "$*"; }
falha() { printf 'FALHA  %s\n' "$*"; falhas=$((falhas+1)); }
aviso() { printf 'AVISO  %s\n' "$*"; }
quer()  { [ "$FASE" = "tudo" ] || [ "$FASE" = "$1" ]; }

git rev-parse --git-dir >/dev/null 2>&1 || { echo "rode na raiz de um repositório git"; exit 2; }

# ---------------------------------------------------------------- restrições
if quer restricoes; then
  echo "== Restrições (REF=$REF, BASE=$BASE)"
  [ "$(git rev-parse --is-shallow-repository)" = "false" ] && ok "clone completo (não raso)" || falha "clone raso (--depth): o histórico está incompleto"
  if git merge-base --is-ancestor "$BASE" "$REF" 2>/dev/null; then ok "BASE é ancestral de $REF"; else falha "BASE não é ancestral de $REF"; fi
  fora=$(git diff --stat "$BASE" "$REF" -- . ':!docs/adrs' ':!docs/HLD.md' ':!docs/c4' ':!README.md' ':!docs/instructions')
  [ -z "$fora" ] && ok "nada mudou fora do escopo permitido (docs/instructions ignorado aqui)" || { falha "arquivos alterados fora do escopo:"; echo "$fora"; }
  inst=$(git ls-tree -r --name-only "$REF" | grep -E '^docs/instructions/|^CHALLENGE\.MD$' | head -1)
  if [ -n "$inst" ]; then
    if [ "$REF" = "main" ] || [ "$REF" = "origin/main" ]; then falha "$REF contém Camada 1 ($inst) — viola I1"; else aviso "$REF contém docs/instructions (normal na develop; proibido na main)"; fi
  fi
  refs=$(git grep -n -I -e 'docs/instructions' -e 'CHALLENGE.MD' "$REF" -- README.md docs/adrs docs/HLD.md docs/c4 2>/dev/null)
  [ -z "$refs" ] && ok "nenhum entregável referencia docs/instructions ou CHALLENGE.MD (I3)" || { falha "entregável referencia Camada 1 (I3):"; echo "$refs"; }
fi

# ---------------------------------------------------------------- ADRs
STATUS_RE='Proposed|Accepted|Rejected|Deprecated|Superseded'
REL_RE='supersedes|superseded by|amends|amended by|depends on|relates to'
adr_files=$(ls "$ADR_DIR" 2>/dev/null | grep -E '^ADR-' | sort)
validas=$(printf '%s\n' "$adr_files" | grep -E '^ADR-[0-9]{3}-[a-z0-9]+(-[a-z0-9]+)*\.md$')
TMP=$(mktemp -d 2>/dev/null || echo "/tmp/verif.$$"); mkdir -p "$TMP"
: > "$TMP/pares_meta"; : > "$TMP/status"

data_do_adr()   { grep -m1 -E '^\s*[-*]?\s*\*\*(Data|Date):?\*\*:?' "$1" | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' | head -1; }
status_do_adr() { grep -m1 -E '^\s*[-*]?\s*\*\*Status:?\*\*:?' "$1" | grep -oE "$STATUS_RE" | head -1; }

if quer adrs || quer indice || quer hld; then
  echo "== ADRs em $ADR_DIR"
  n=$(printf '%s\n' "$validas" | grep -c .)
  invalidas=$(printf '%s\n' "$adr_files" | grep -vE '^ADR-[0-9]{3}-[a-z0-9]+(-[a-z0-9]+)*\.md$' | grep .)
  [ -n "$invalidas" ] && falha "arquivos ADR-* fora do padrão de nome: $invalidas"
  if [ "$n" -ge 8 ] && [ "$n" -le 16 ]; then ok "$n ADRs (faixa 8–16)"; else falha "$n ADRs (fora da faixa 8–16)"; fi
  i=0; data_ant=""
  for f in $validas; do
    i=$((i+1)); p="$ADR_DIR/$f"; num=${f:4:3}; esperado=$(printf '%03d' "$i")
    [ "$num" = "$esperado" ] || falha "$f: numeração esperada $esperado (buraco ou repetição)"
    st=$(status_do_adr "$p"); dt=$(data_do_adr "$p")
    [ -n "$st" ] && ok "$f: status $st" || falha "$f: sem '- **Status:** <Proposed|Accepted|Rejected|Deprecated|Superseded>'"
    [ -n "$dt" ] || falha "$f: sem '- **Data:** AAAA-MM-DD'"
    echo "$num $st" >> "$TMP/status"
    if [ -n "$dt" ] && [ -n "$data_ant" ] && [[ "$dt" < "$data_ant" ]]; then falha "$f: data $dt anterior à da ADR anterior ($data_ant)"; fi
    [ -n "$dt" ] && data_ant="$dt"
    grep -iE '\*\*Status' "$p" | grep -qiE '(Aceit(o|a)|Propost(o|a)|Rejeitad(o|a)|Obsolet(o|a)|Substitu(í|i)d(o|a)|Depreciad(o|a))' && falha "$f: status traduzido"
    # seções
    for sec in 'contexto|context' 'op(c|ç)(o|õ)es consideradas|considered options' 'decis(a|ã)o|decision outcome' 'positiv|good|pr(o|ó)s\b' 'negativ|bad|contras\b'; do
      grep -qiE "^#{2,4} .*($sec)" "$p" || falha "$f: sem seção /$sec/"
    done
    # hashes
    hs=$(grep -oE '\b[0-9a-f]{7,40}\b' "$p" | grep -E '[a-f]' | grep -E '[0-9]' | sort -u)
    nh=0; for h in $hs; do
      if git cat-file -e "$h^{commit}" 2>/dev/null; then nh=$((nh+1)); echo "$h" >> "$TMP/hashes_$num"
      else falha "$f: hash inexistente $h"; fi
    done
    [ "$nh" -ge 1 ] && ok "$f: $nh hash(es) válidos" || falha "$f: nenhum hash de commit válido citado"
    # caminhos: tokens entre crases com / ou extensão, e alvos de links relativos que não sejam ADR/URL
    paths=$( { grep -oE '`[^` ]+`' "$p" | tr -d '`' | grep -E '/|\.(php|md|yml|yaml|json|sh|conf|ini|sql|xml|puml)$' | grep -vE '^(https?:|/api/|/[a-z-]+$|[A-Z_]+=)';
               grep -oE '\]\([^)#]+\)' "$p" | sed -E 's/^\]\(//; s/\)$//' | grep -vE '^(https?:|mailto:|ADR-)' | sed -E 's#^(\.\./)+##'; } | sed -E 's#/$##' | sort -u)
    np=0; for c in $paths; do
      case "$c" in *'*'*|*'<'*|*'{'*) continue;; esac
      if [ -n "$(git log "$REF" --oneline -1 -- "$c" 2>/dev/null)" ]; then np=$((np+1)); echo "$c" >> "$TMP/paths_$num"
      else falha "$f: caminho sem histórico em $REF: $c"; fi
    done
    [ "$np" -ge 1 ] && ok "$f: $np caminho(s) válidos" || falha "$f: nenhum caminho de arquivo válido citado"
    # data coincide com commit citado ou rastro citado
    if [ -n "$dt" ]; then
      bate=""
      for h in $(cat "$TMP/hashes_$num" 2>/dev/null); do [ "$(git log -1 --format=%ad --date=short "$h")" = "$dt" ] && bate="commit $h"; done
      if [ -z "$bate" ]; then
        for c in $(cat "$TMP/paths_$num" 2>/dev/null); do
          case "$c" in contexto/*|docs/ARQUITETURA.md|docs/postmortems/*) git show "$REF:$c" 2>/dev/null | grep -q "$dt" && bate="rastro $c";; esac
        done
      fi
      [ -n "$bate" ] && ok "$f: data $dt sustentada por $bate" || falha "$f: data $dt não coincide com commit citado nem aparece em rastro citado"
    fi
    grep -q 'Needs Input' "$p" && echo "$f" >> "$TMP/needs_input"
    # relações
    grep -oiE "($REL_RE)[^A-Za-z0-9]*\[?ADR-[0-9]{3}" "$p" | while read -r linha; do
      tipo=$(echo "$linha" | grep -oiE "$REL_RE" | tr 'A-Z' 'a-z'); alvo=$(echo "$linha" | grep -oE 'ADR-[0-9]{3}' | cut -c5-7)
      echo "$num|$tipo|$alvo" >> "$TMP/rel"
    done
    grep -oE '\]\(ADR-[^)]+\)' "$p" | sed -E 's/^\]\(//; s/\)$//' | while read -r alvo; do
      [ -f "$ADR_DIR/${alvo%%#*}" ] || echo "FALHA  $f: link quebrado para $alvo" | tee -a "$TMP/links_quebrados"
    done
  done
  [ -s "$TMP/links_quebrados" ] && falhas=$((falhas+$(wc -l < "$TMP/links_quebrados")))
  [ -s "$TMP/needs_input" ] && ok "Needs Input presente em $(wc -l < "$TMP/needs_input") ADR(s)" || falha "nenhuma ADR usa a marcação literal 'Needs Input'"
  if [ -s "$TMP/rel" ]; then
    sort -u "$TMP/rel" -o "$TMP/rel"
    while IFS='|' read -r a tipo b; do
      case "$tipo" in
        supersedes)    grep -q "^$b|superseded by|$a$" "$TMP/rel" || falha "ADR-$a supersedes ADR-$b, mas ADR-$b não declara 'superseded by ADR-$a'"
                       grep -q "^$b Superseded$" "$TMP/status" || falha "ADR-$b é substituída por ADR-$a mas o status não é Superseded";;
        "superseded by") grep -q "^$b|supersedes|$a$" "$TMP/rel" || falha "ADR-$a superseded by ADR-$b, mas ADR-$b não declara 'supersedes ADR-$a'"
                       grep -q "^$a Superseded$" "$TMP/status" || falha "ADR-$a declara 'superseded by' mas o status não é Superseded";;
        amends)        grep -q "^$b|amended by|$a$" "$TMP/rel" || falha "ADR-$a amends ADR-$b sem o 'amended by' recíproco";;
        "amended by")  grep -q "^$b|amends|$a$" "$TMP/rel" || falha "ADR-$a amended by ADR-$b sem o 'amends' recíproco";;
      esac
      [ "$a" = "$b" ] && falha "ADR-$a relaciona-se consigo mesma"
      [ -f "$(ls "$ADR_DIR"/ADR-"$b"-*.md 2>/dev/null | head -1)" ] || falha "ADR-$a aponta para ADR-$b inexistente"
      if [ "$a" \< "$b" ]; then echo "$a $b"; else echo "$b $a"; fi >> "$TMP/pares_meta"
    done < "$TMP/rel"
    sort -u "$TMP/pares_meta" -o "$TMP/pares_meta"
    ok "$(wc -l < "$TMP/pares_meta") par(es) de ADRs relacionados nos metadados"
  else
    aviso "nenhuma relação entre ADRs declarada"
  fi
fi

# ---------------------------------------------------------------- índice
if quer indice; then
  IDX="$ADR_DIR/README.md"; echo "== Índice $IDX"
  if [ ! -f "$IDX" ]; then falha "$IDX não existe"; else
    for f in $validas; do
      linha=$(grep -F "($f)" "$IDX" | head -1)
      if [ -z "$linha" ]; then falha "índice não linka $f"; continue; fi
      dt=$(data_do_adr "$ADR_DIR/$f"); st=$(status_do_adr "$ADR_DIR/$f")
      echo "$linha" | grep -q "$dt" || falha "índice: linha de $f sem a data $dt"
      echo "$linha" | grep -q "$st" || falha "índice: linha de $f sem o status $st"
    done
    grep -q '^```mermaid' "$IDX" && ok "bloco mermaid presente" || falha "sem bloco \`\`\`mermaid"
    awk '/^```mermaid/{m=1;next} /^```/{m=0} m' "$IDX" | grep -E -- '--|==|-\.' | while read -r l; do
      ns=$(echo "$l" | grep -oE 'ADR-?[0-9]{3}' | grep -oE '[0-9]{3}' | sort -u | tr '\n' ' ')
      set -- $ns; [ $# -eq 2 ] && echo "$1 $2"
    done | sort -u > "$TMP/pares_mermaid"
    if [ -s "$TMP/pares_meta" ] || [ -s "$TMP/pares_mermaid" ]; then
      so_meta=$(comm -23 "$TMP/pares_meta" "$TMP/pares_mermaid"); so_merm=$(comm -13 "$TMP/pares_meta" "$TMP/pares_mermaid")
      [ -z "$so_meta" ] && ok "toda relação dos metadados está no mermaid" || falha "relações dos metadados sem seta no mermaid: $(echo $so_meta)"
      [ -z "$so_merm" ] && ok "toda seta do mermaid existe nos metadados" || falha "setas do mermaid sem relação nos metadados: $(echo $so_merm)"
    fi
    secao=$(awk '/^#+ .*([Nn](a|ã)o viraram ADR|[Dd]escartad|sem ADR)/{s=1;next} /^## /{if(s)exit} s' "$IDX")
    nd=$(printf '%s\n' "$secao" | grep -cE '^\| *[^-| ]|^[-*] |^#{3,4} ')
    printf '%s\n' "$secao" | grep -qE '^\| *[^-| ]' && nd=$((nd-1))  # desconta o cabeçalho da tabela
    [ "$nd" -ge 4 ] && ok "≈$nd candidatos descartados listados" || falha "menos de 4 candidatos descartados detectados (seção com 'não viraram ADR'/'descartados')"
  fi
fi

# ---------------------------------------------------------------- HLD
if quer hld; then
  H="docs/HLD.md"; echo "== $H"
  if [ ! -f "$H" ]; then falha "$H não existe"; else
    for sec in 'objetivo t(e|é)cnico' 'arquitetura geral' 'componentes' 'fluxo de requisi' 'modelo de dados' 'interfaces p(u|ú)blicas' 'escalabilidade' 'seguran(c|ç)a' 'observabilidade' 'riscos'; do
      grep -qiE "^#{1,3} .*$sec" "$H" && ok "HLD: seção /$sec/" || falha "HLD: falta seção /$sec/"
    done
    grep -oE '\]\(adrs/ADR-[^)]+\)' "$H" | sed -E 's/^\]\(//; s/\)$//; s/#.*//' | sort -u | while read -r l; do
      if [ ! -f "docs/$l" ]; then echo "FALHA  HLD: link quebrado docs/$l"; else
        st=$(status_do_adr "docs/$l"); [ "$st" = "Accepted" ] || echo "AVISO  HLD linka docs/$l com status $st (confira se é citado como histórico, não como vigente)"; fi
    done | tee "$TMP/hld_links"
    falhas=$((falhas+$(grep -c '^FALHA' "$TMP/hld_links")))
    nl=$(grep -oE '\]\(adrs/ADR-[0-9]{3}' "$H" | sort -u | wc -l); [ "$nl" -ge 1 ] && ok "HLD linka $nl ADR(s)" || falha "HLD não linka ADRs"
  fi
fi

# ---------------------------------------------------------------- C4
if quer c4; then
  echo "== docs/c4"
  for nv in 1 2 3; do
    f=$(ls docs/c4/*.puml 2>/dev/null | grep -iE "c$nv[^0-9]|c${nv}\.puml|nivel-?$nv|level-?$nv" | head -1)
    if [ -z "$f" ]; then falha "sem .puml do nível $nv (nível no nome)"; continue; fi
    grep -qE '!include(url)? *(<C4/|.*C4-PlantUML)' "$f" && ok "$f inclui a biblioteca C4" || falha "$f sem !include <C4/...>"
  done
  if [ -n "${PLANTUML_JAR:-}" ]; then
    if java -jar "$PLANTUML_JAR" -checkonly "docs/c4/*.puml"; then ok "plantuml -checkonly: código 0"; else falha "plantuml -checkonly falhou"; fi
  else aviso "PLANTUML_JAR não definido: -checkonly não executado"; fi
  grep -niE 'mailhog|minio|meilisearch|scout|DefinirSchemaTenant|tenants:migrate|search_path|lembretes:enviar|GraphQL|deploy\.sh|EmailCanal|SMTP|VPS' docs/c4/*.puml 2>/dev/null | sed 's/^/AVISO  C4 cita item possivelmente extinto: /'
fi

# ---------------------------------------------------------------- README
if quer readme; then
  echo "== README.md"
  nb=$(grep -cE '^```' README.md); nb=$((nb/2))
  [ "$nb" -ge 2 ] && ok "README com $nb blocos de código" || falha "README com menos de 2 blocos de código"
  grep -q 'Arqueologia de Decisões: Reconstruindo' README.md && grep -q '^## Critérios de aceite' README.md && falha "README ainda parece ser o enunciado"
  for k in 'ferramenta' 'prompt' 'erro' 'leitura'; do grep -qi "$k" README.md && ok "README menciona /$k/" || falha "README sem /$k/"; done
fi

rm -rf "$TMP"
echo "== Resultado: $falhas falha(s)"
[ "$falhas" -eq 0 ]
