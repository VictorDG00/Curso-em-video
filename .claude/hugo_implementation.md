 Here is Claude's plan:
╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌
 Publicar PythonBook/ como um site Hugo (estilo livro/wiki)

 Contexto

 O objetivo é expor os .md de PythonBook/ (repo Estudos_python, pasta irmã
 de Curso_em_video, Curso_Intensivo_de_Python, Programador_Autodidata) como
 um site navegável tipo livro/wiki. Depois de comparar Pelican, Lektor, Zola
 e Hugo, a decisão foi por Hugo: front matter YAML nativo (os arquivos já
 usam ---, não precisam mudar de formato), templates mais poderosos (mesmo
 sendo Go, que o usuário não ama) e o maior ecossistema de temas prontos
 para documentação/livro — o que importa aqui é ter um tema "book" pronto,
 não construir um do zero.

 Estado atual relevante (confirmado por leitura direta dos arquivos):
 - PythonBook/index.md: front matter YAML + tabela de planejamento — vira a
 home do "livro".
 - PythonBook/PythonBook.md: rascunho de trabalho, não deve virar página do
 site.
 - PythonBook/01-*.md … 13-*.md: já têm front matter YAML (title,
 description, order, tags) mas corpo vazio — isso é intencional, o conteúdo
 será preenchido depois, fora deste plano. O plano só precisa deixar a
 estrutura pronta para receber esse conteúdo.
 - Todos os 01-*.md … 13-*.md estão untracked no git (não commitados ainda)
 — livre para renomear campos sem se preocupar com histórico.

 Decisões de estrutura

 1. Site Hugo fica em pasta própria, conteúdo continua em PythonBook/. Criar
 site/ na raiz do repo (irmã de PythonBook/) só com a "casca" do Hugo
 (config, tema, layouts). Em site/hugo.toml, apontar contentDir =
 "../PythonBook" — assim os .md continuam exatamente onde estão hoje (podem
 inclusive ser editados fora do contexto do site), sem duplicar arquivos.
 Primeiro passo prático deve validar que esse contentDir relativo "pra fora"
 da pasta do site realmente funciona como esperado antes de seguir com o
 resto — se não funcionar, o fallback é mover os .md para dentro de
 site/content/.
 2. Excluir o rascunho do build: usar ignoreFiles = ['PythonBook\.md$'] no
 hugo.toml para que PythonBook.md nunca vire página, sem precisar movê-lo.
 3. Tema: hugo-book (github.com/alex-shpak/hugo-book) como padrão — só Hugo
 puro, sem Node/npm, feito para exatamente esse formato (sidebar com
 sumário, busca local, suporte a weight pra ordenar capítulos). Instalar
 como git submodule em site/themes/hugo-book. Alternativa anotada (não
 implementar agora): tema Hextra, mais moderno visualmente, mas exige Hugo
 Modules + Go instalado — deixar como possível upgrade futuro.
 4. index.md → _index.md: Hugo exige o underscore para uma página de
 seção/lista. Renomear PythonBook/index.md para PythonBook/_index.md para
 que ela vire a home do site.
 5. order: → weight:: o campo nativo do Hugo pra ordenar páginas dentro de
 uma seção é weight, não order. Renomear esse campo no front matter dos 13
 capítulos (mudança mecânica, mesmo padrão nos 13 arquivos — não precisa
 listar cada um).
 6. Sem exigência de Date: diferente do Pelican, páginas Hugo não exigem
 data — nenhuma mudança necessária aqui.

 Passos de implementação

 1. Instalar o Hugo (versão extended) localmente e confirmar com hugo
 version.
 2. Rodar hugo new site site --format=toml na raiz do repo para gerar a
 casca em site/.
 3. Adicionar o tema hugo-book como submódulo git em site/themes/hugo-book.
 4. Editar site/hugo.toml: theme = "hugo-book", contentDir =
 "../PythonBook", ignoreFiles = ['PythonBook\.md$'], title, languageCode =
 "pt-BR", mais os parâmetros mínimos do tema (BookTOC, BookSection conforme
 docs do hugo-book).
 5. Renomear PythonBook/index.md → PythonBook/_index.md.
 6. Substituir order: por weight: no front matter dos 13 arquivos
 01-*.md…13-*.md.
 7. Validar o passo 1 (contentDir apontando pra fora de site/) logo no
 início — se o Hugo não listar as páginas de PythonBook/, ajustar a
 estrutura antes de continuar os demais passos.

 Fora de escopo (por enquanto)

 - Preencher o corpo dos 13 capítulos (conteúdo ainda em PythonBook.md,
 migração é tarefa separada).
 - Deploy/hospedagem (GitHub Pages, Netlify etc.) — não solicitado ainda,
 tema já foi levantado como decisão futura separada.
 - Trocar para o tema Hextra — anotado como alternativa, não parte desta
 implementação.

 Verificação

 - Rodar hugo server -s site e abrir localmente: confirmar que a home
 (_index.md) aparece, que os 13 capítulos aparecem na sidebar na ordem certa
 (por weight), que PythonBook.md não aparece como página, e que os front
 matters continuam sendo lidos corretamente (título/descrição exibidos pelo
 tema).

 Ideia futura (não implementada): exercícios do repo linkados aos capítulos

 Vontade: no fim de cada capítulo do livro (ex.: variáveis) ter links pros
 exercícios de prática correspondentes, espalhados pelo repo inteiro
 (curso_em_video/, curso_intensivo_de_python/, programador_autodidata/), não
 só PythonBook/.

 Alternativa cogitada e descartada: front matter (tipo comentário YAML)
 dentro de cada arquivo .py com tags de capítulo. Descartada porque Hugo não
 lê front matter de .py nativamente — exigiria um parser/scanner customizado
 pra extrair metadado de comentários em 150+ arquivos de exercício, e mover
 um arquivo quebraria o metadado se não atualizado junto. Trabalho alto pra
 benefício baixo.

 Abordagem preferida (Hugo nativo, bem mais simples): um arquivo de dados
 site/data/exercicios.yaml mapeando capítulo → lista de exercícios (título +
 caminho no repo). Cada capítulo referencia a chave correspondente no seu
 front matter, e o template do tema faz o loop pra renderizar os links.
 Nenhum arquivo .py precisa ser tocado; atualizar é só editar um YAML central.

 Rascunho de exemplo, site/data/exercicios.yaml:

 ```yaml
 variaveis:
   - titulo: "Exercício 1 - Mundo 1"
     caminho: curso_em_video/mundo_1/exercicio_1.py
   - titulo: "Exercício 2 - Mundo 1"
     caminho: curso_em_video/mundo_1/exercicio_2.py
   - titulo: "Desafio 1"
     caminho: programador_autodidata/exercicios/desafio_1.py

 estruturas_condicionais:
   - titulo: "Exercício 22 - Mundo 1"
     caminho: curso_em_video/mundo_1/exercicio_22.py
 ```

 Front matter do capítulo (ex. PythonBook/01-variaveis.md) ganharia um campo
 novo apontando pra chave:

 ```yaml
 ---
 title: Variáveis
 exercicios: variaveis
 ---
 ```

 Template (override de layouts/_default/single.html do tema hugo-book),
 esboço:

 ```go-html-template
 {{ $chave := .Params.exercicios }}
 {{ with index site.Data.exercicios $chave }}
   <h2>Pratique</h2>
   <ul>
   {{ range . }}
     <li><a href="https://github.com/.../{{ .caminho }}">{{ .titulo }}</a></li>
   {{ end }}
   </ul>
 {{ end }}
 ```

 Status: ideia registrada, não implementada. Revisitar depois que o site
 Hugo básico (contentDir apontando pra PythonBook/) estiver validado e
 funcionando. Decisão em aberto: linkar pro código no GitHub (mais simples,
 site continua só com contentDir = PythonBook/) vs. embutir o conteúdo do
 .py na página via readFile (mais trabalhoso, exigiria o site também
 enxergar a raiz do repo, não só PythonBook/).
