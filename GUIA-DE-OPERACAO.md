# Guia de operação do Laboratório de Python do ITT

Este guia explica como o laboratório funciona e como mantê-lo. Foi escrito para quem cuida do curso
(Bira e Maria Helena) e não exige conhecimento de programação web.

## 1. Como o laboratório funciona, em uma página

- Cada aula é um **arquivo de texto** na pasta `aulas/`, por exemplo `aulas/01-variaveis.qmd`.
  Nele ficam as explicações, os exemplos, os exercícios, as dicas, as soluções e as regras de correção.
- A cada alteração salva neste repositório, o GitHub **gera e publica o site sozinho** em um ou dois minutos.
  Ninguém precisa instalar nada.
- O site fica em **https://itt-campinas.github.io/laboratorio-python/**.
- O Python roda **no navegador do aluno** (Pyodide). Não há servidor para manter nem custo por aluno.
- As aulas aparecem automaticamente no menu e na página inicial, em ordem pelo nome do arquivo.

## 2. Formas de trabalhar

### a) Pedir ao Claude (forma principal)

Descreva o que você quer em linguagem comum, como faria com um analista. Exemplos:

- "Crie a aula 02 sobre condicionais (if/else), com 10 exercícios em dificuldade crescente."
- "Na aula de variáveis, troque o exemplo do placar por um de notas da escola."
- "O exercício 3 da aula 04 está difícil demais: crie uma versão intermediária antes dele."

O Claude escreve ou altera o arquivo, confere se o site é gerado sem erros e envia ao repositório.
Para isso, a conta do GitHub de quem pede precisa estar conectada ao Claude (claude.ai → Settings → Connectors → GitHub).

### b) Corrigir você mesma no GitHub (para ajustes pequenos)

1. No repositório, abra a pasta `aulas/` e clique no arquivo da aula.
2. Clique no ícone de lápis (**Edit this file**).
3. Altere o texto. Cuidado para não apagar as linhas com `:::`, ` ``` ` ou `#|` (ver seção 4).
4. Clique em **Commit changes** e confirme.
5. Em um ou dois minutos, a página atualizada estará no ar.

## 3. Como conferir se a publicação deu certo

- Na aba **Actions** do repositório, cada alteração gera uma execução chamada "Publicar o laboratório".
  - Marca verde: publicado.
  - Marca vermelha: algo falhou e o site continua na versão anterior, sem prejuízo para os alunos.
    Clique na execução para ver a mensagem de erro e peça ajuda ao Claude, copiando essa mensagem.
- Para **desfazer** uma alteração: na aba **Commits**, toda versão anterior fica guardada. O Claude pode
  restaurar qualquer uma delas.

## 4. Anatomia de uma aula

Use `modelos/modelo-aula.qmd` como ponto de partida. Os elementos são:

| Elemento | Para que serve |
|---|---|
| Cabeçalho entre `---` | Título, descrição (aparece na lista de aulas) e `engine: markdown` (obrigatório). |
| Texto comum | Explicações. Títulos com `##`. |
| ` ```{pyodide} ` com `#\| autorun: true` | Exemplo que o aluno pode alterar e executar. |
| ` ```{pyodide} ` com `#\| exercise: nome` | Área onde o aluno escreve a resposta. `______` marca lacunas. |
| `::: {.hint exercise="nome"}` | Uma dica. Várias dicas aparecem uma de cada vez. |
| `::: {.solution exercise="nome"}` | A solução, mostrada só se o aluno pedir. |
| ` ```{pyodide} ` com `#\| check: true` | A correção: um pequeno programa que examina a resposta e devolve a mensagem ao aluno. |

Regras que não podem ser quebradas:

- O nome do arquivo começa com dois dígitos: `02-condicionais.qmd`, `03-repeticao.qmd`. É isso que define a ordem.
- Todo arquivo de aula tem `engine: markdown` no cabeçalho. Sem isso, a geração tenta executar o Python
  no servidor e falha.
- O `nome` do exercício (por exemplo `ex_placar`) é o mesmo no exercício, nas dicas, na solução e na correção,
  e não se repete dentro da mesma aula.

## 5. Configurações que já estão feitas (e onde ficam)

- `_quarto.yml`: título do site, menu lateral, rodapé e aparência.
- `ferramentas/instalar-extensao.sh`: instala a extensão Quarto Live numa versão fixa e testada e traduz
  os botões para o português. Atualizar essa versão exige testar o site de novo.
- `.github/workflows/publicar.yml`: a publicação automática.
- No GitHub, em **Settings → Pages**, a opção **Source** deve estar em **GitHub Actions**.

## 6. Limites conhecidos

- O site não tem login nem registra o progresso dos alunos. O acompanhamento é feito no Google Sala de Aula
  (entregas e quizzes).
- Na primeira aula aberta em cada computador, o Python leva alguns segundos para carregar; depois fica mais rápido.
- O Python do navegador é o completo, mas não acessa arquivos do computador do aluno nem a internet.
- O repositório é público: não coloque aqui dados de alunos nem material que não possa ser divulgado.

## 7. Histórico de decisões

- **Dez/2026:** adotado o Quarto Live no GitHub Pages para o primeiro curso, no lugar do Google Colab.
  O Colab fica para depois do básico. Uma página por tópico de programação, com cerca de 10 exercícios.
  As duas primeiras semanas do curso (ambiente, computador, programa e algoritmo) não têm laboratório.
