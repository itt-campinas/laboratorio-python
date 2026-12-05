#!/usr/bin/env bash
# Instala a extensão Quarto Live numa versão fixa e testada, e traduz os textos da interface.
# Usado pela publicação automática (GitHub Actions) e por quem quiser gerar o site no próprio computador.
set -euo pipefail
VERSAO="12fb30a5dd5e1bbe6d8ace96795eb1c114c80447"   # versão testada em dez/2026
TMP="$(mktemp -d)"
git clone --quiet https://github.com/r-wasm/quarto-live.git "$TMP/quarto-live"
git -C "$TMP/quarto-live" checkout --quiet "$VERSAO"
rm -rf _extensions/live
mkdir -p _extensions
cp -r "$TMP/quarto-live/_extensions/live" _extensions/live
rm -rf "$TMP"

E=_extensions/live
# Botões
sed -i -e 's/"Run Code"/"Executar"/' -e 's/"Start Over"/"Recomeçar"/' \
       -e 's/"Show Hint"/"Ver dica"/' -e 's/"Next Hint"/"Próxima dica"/' \
       -e 's/"Show Solution"/"Ver solução"/' -e 's/"Python Code"/"Código Python"/' \
       "$E/resources/live-runtime.js"
# Mensagens de carregamento e rótulos dos exercícios
sed -i -e "s/caption: 'Exercise'/caption: 'Exercício'/" \
       -e 's/`Downloading Pyodide`/`Carregando o Python`/' \
       -e 's/`Downloading package: /`Baixando pacote: /' \
       -e 's/`Downloading resource: /`Baixando recurso: /' \
       -e 's/`Pyodide environment setup`/`Preparando o ambiente Python`/' \
       -e 's/`Initialise`/`Iniciando`/' \
       "$E"/templates/*.ojs
echo "Extensão Quarto Live instalada e traduzida."
