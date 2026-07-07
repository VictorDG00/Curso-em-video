#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# Cria labels, milestones e issues no repo Estudos-Python
# Uso: requer `gh` autenticado (gh auth login) e permissão de escrita no repo.
# Pode rodar de qualquer lugar, pois usamos --repo explicitamente.
# ============================================================

REPO="VictorDG00/Estudos-Python"

echo "==> Criando labels em $REPO"

create_label () {
  local name="$1" color="$2" desc="$3"
  gh label create "$name" --repo "$REPO" --color "$color" --description "$desc" --force
}

create_label "fonte:guanabara"          "0E8A16" "Exercicios/projetos do curso Guanabara"
create_label "fonte:matthes"            "1D76DB" "Curso Intensivo de Python (Matthes)"
create_label "fonte:cory"               "5319E7" "O Programador Autodidata (Cory Althoff)"
create_label "tipo:exercicio"           "FBCA04" "Bloco de exercicios"
create_label "tipo:projeto"             "B60205" "Projeto maior/capstone"
create_label "git:branch"               "C2E0C6" "Praticar criacao/nomeacao de branch"
create_label "git:commit-convencional"  "C2E0C6" "Praticar Conventional Commits"
create_label "git:pr"                   "C2E0C6" "Praticar abertura/descricao de PR"
create_label "git:conflito"             "C2E0C6" "Praticar resolucao de merge conflict"
create_label "git:rebase"               "C2E0C6" "Praticar rebase/squash"
create_label "git:actions-ci"           "C2E0C6" "Praticar GitHub Actions (lint/test)"
create_label "git:release"              "C2E0C6" "Praticar tag/release"

echo "==> Criando milestones em $REPO"

create_milestone () {
  local title="$1" desc="$2"
  gh api "repos/$REPO/milestones" -f title="$title" -f description="$desc" \
    --silent || echo "   (milestone '$title' provavelmente ja existe, seguindo)"
}

create_milestone "Guanabara - Mundo 1 (Fundamentos)" "Variaveis, tipos, entrada/saida, condicionais, repeticao"
create_milestone "Guanabara - Mundo 2 (Estruturas de Dados)" "Listas, tuplas, dicionarios, funcoes, modulos"
create_milestone "Guanabara - Mundo 3 (POO e Projetos)" "Classes, heranca, os 3 projetos guiados"
create_milestone "Guanabara - Mundo 4 (Extras/Avancado)" "Bibliotecas externas, topicos avancados"
create_milestone "Matthes - Fundamentos (Parte I)" "Sintaxe, listas, loops, dicionarios, funcoes, classes, arquivos/excecoes, testes"
create_milestone "Matthes - Projetos (Parte II)" "Alien Invasion, visualizacao de dados, app web"
create_milestone "Cory Althoff - Programador Autodidata" "Fundamentos, ferramentas do dev, mercado de trabalho"

echo "==> Criando issues em $REPO"

create_issue () {
  local title="$1" body="$2" labels="$3" milestone="$4"
  gh issue create --repo "$REPO" --title "$title" --body "$body" \
    --label "$labels" --milestone "$milestone"
}

# ---------- Milestone 1: Guanabara Mundo 1 ----------
create_issue \
  "Mundo 1: Variaveis, tipos e entrada/saida" \
  $'Exercicios de variaveis, tipos primitivos, input()/print(), formatacao de strings.\n\n**Git a praticar:**\n- Branch: exercicio/mundo1/variaveis-tipos\n- Commits pequenos em Conventional Commits (feat:, fix:, docs:)\n- Abrir PR simples descrevendo o que foi resolvido' \
  "fonte:guanabara,tipo:exercicio,git:branch,git:commit-convencional" \
  "Guanabara - Mundo 1 (Fundamentos)"

create_issue \
  "Mundo 1: Estruturas condicionais" \
  $'Exercicios de if/elif/else e operadores logicos.\n\n**Git a praticar:**\n- Nova branch a partir da main atualizada\n- PR com checklist do template' \
  "fonte:guanabara,tipo:exercicio,git:branch,git:pr" \
  "Guanabara - Mundo 1 (Fundamentos)"

create_issue \
  "Mundo 1: Estruturas de repeticao (for/while)" \
  $'Exercicios de loops, break/continue, loops aninhados.\n\n**Git a praticar:**\n- Commits atomicos (1 exercicio = 1 commit)\n- Merge da branch via PR (sem fast-forward manual)' \
  "fonte:guanabara,tipo:exercicio,git:commit-convencional,git:pr" \
  "Guanabara - Mundo 1 (Fundamentos)"

# ---------- Milestone 2: Guanabara Mundo 2 ----------
create_issue \
  "Mundo 2: Listas e tuplas" \
  $'Exercicios de listas, tuplas, slicing, metodos de lista.\n\n**Git a praticar:**\n- Branch dedicada\n- Rebase interativo antes do PR pra limpar commits "wip"' \
  "fonte:guanabara,tipo:exercicio,git:rebase" \
  "Guanabara - Mundo 2 (Estruturas de Dados)"

create_issue \
  "Mundo 2: Dicionarios e conjuntos" \
  $'Exercicios de dict, set, iteracao e metodos.\n\n**Git a praticar:**\n- PR descrevendo tradeoffs entre estruturas usadas' \
  "fonte:guanabara,tipo:exercicio,git:pr" \
  "Guanabara - Mundo 2 (Estruturas de Dados)"

create_issue \
  "Mundo 2: Funcoes e modulos" \
  $'Exercicios de def, parametros, retorno, escopo, import de modulos proprios.\n\n**Git a praticar:**\n- Organizar exercicios em arquivos/modulos separados no mesmo PR\n- Commits separando "estrutura de pastas" de "logica"' \
  "fonte:guanabara,tipo:exercicio,git:commit-convencional" \
  "Guanabara - Mundo 2 (Estruturas de Dados)"

# ---------- Milestone 3: Guanabara Mundo 3 ----------
create_issue \
  "Mundo 3: Programacao Orientada a Objetos" \
  $'Exercicios de classes, atributos, metodos, heranca.\n\n**Git a praticar:**\n- Introduzir GitHub Actions rodando flake8 no PR\n- PR so pode ser mergeado com CI verde' \
  "fonte:guanabara,tipo:exercicio,git:actions-ci" \
  "Guanabara - Mundo 3 (POO e Projetos)"

create_issue \
  "Projeto guiado 1 (Guanabara)" \
  $'Primeiro dos 3 projetos guiados do curso.\n\n**Git a praticar:**\n- Branch de longa duracao com multiplos commits\n- PR unico ao final, revisado com o checklist completo' \
  "fonte:guanabara,tipo:projeto,git:pr" \
  "Guanabara - Mundo 3 (POO e Projetos)"

create_issue \
  "Projeto guiado 2 (Guanabara)" \
  $'Segundo dos 3 projetos guiados do curso.\n\n**Git a praticar:**\n- Provocar um merge conflict de proposito (editar mesmo arquivo em 2 branches) e resolver' \
  "fonte:guanabara,tipo:projeto,git:conflito" \
  "Guanabara - Mundo 3 (POO e Projetos)"

create_issue \
  "Projeto guiado 3 (Guanabara)" \
  $'Terceiro dos 3 projetos guiados do curso.\n\n**Git a praticar:**\n- Fechar com tag de versao (ex: v0.1-mundo3) e release notes no GitHub' \
  "fonte:guanabara,tipo:projeto,git:release" \
  "Guanabara - Mundo 3 (POO e Projetos)"

# ---------- Milestone 4: Guanabara Mundo 4 ----------
create_issue \
  "Mundo 4: Bibliotecas externas e topicos avancados" \
  $'Exercicios/experimentos com bibliotecas externas (ex: requests, datetime, etc) do Mundo 4.\n\n**Git a praticar:**\n- requirements.txt versionado\n- PR explicando por que cada dependencia foi escolhida' \
  "fonte:guanabara,tipo:exercicio,git:pr" \
  "Guanabara - Mundo 4 (Extras/Avancado)"

# ---------- Milestone 5: Matthes Parte I ----------
create_issue \
  "Matthes Cap. 1-4: Sintaxe, variaveis e listas" \
  $'Exercicios "Try It Yourself" dos capitulos iniciais do livro.\n\n**Git a praticar:**\n- Branch: exercicio/matthes/parte1-listas\n- Commits em Conventional Commits' \
  "fonte:matthes,tipo:exercicio,git:branch,git:commit-convencional" \
  "Matthes - Fundamentos (Parte I)"

create_issue \
  "Matthes Cap. 5-8: Condicionais, dicionarios, loops, entrada de usuario, funcoes" \
  $'Exercicios de condicionais, dicionarios, while, input(), def.\n\n**Git a praticar:**\n- PR com descricao do que aprendeu de cada capitulo' \
  "fonte:matthes,tipo:exercicio,git:pr" \
  "Matthes - Fundamentos (Parte I)"

create_issue \
  "Matthes Cap. 9-11: Classes, arquivos/excecoes, testes" \
  $'Exercicios de classes, leitura/escrita de arquivos, try/except, unittest.\n\n**Git a praticar:**\n- Introduzir GitHub Actions rodando pytest no PR' \
  "fonte:matthes,tipo:exercicio,git:actions-ci" \
  "Matthes - Fundamentos (Parte I)"

# ---------- Milestone 6: Matthes Parte II (Projetos) ----------
create_issue \
  "Projeto Matthes: Alien Invasion (jogo)" \
  $'Projeto do jogo Alien Invasion com Pygame, feito em multiplos PRs pequenos (feature por feature) em vez de 1 PR gigante.\n\n**Git a praticar:**\n- Branch de longa duracao + PRs incrementais\n- Pelo menos 1 merge conflict resolvido de proposito' \
  "fonte:matthes,tipo:projeto,git:conflito,git:pr" \
  "Matthes - Projetos (Parte II)"

create_issue \
  "Projeto Matthes: Visualizacao de dados" \
  $'Projeto de visualizacao de dados (matplotlib/plotly) do livro.\n\n**Git a praticar:**\n- CI rodando lint/testes no PR' \
  "fonte:matthes,tipo:projeto,git:actions-ci" \
  "Matthes - Projetos (Parte II)"

create_issue \
  "Projeto Matthes: Aplicacao web (Django)" \
  $'Projeto de app web com Django do livro.\n\n**Git a praticar:**\n- Fechar o milestone com tag/release (ex: v0.2-matthes)' \
  "fonte:matthes,tipo:projeto,git:release" \
  "Matthes - Projetos (Parte II)"

# ---------- Milestone 7: Cory Althoff ----------
create_issue \
  "Cory Althoff: Fundamentos de Python" \
  $'Exercicios/notas dos capitulos de fundamentos do livro.\n\n**Git a praticar:**\n- Branch + commits convencionais' \
  "fonte:cory,tipo:exercicio,git:branch,git:commit-convencional" \
  "Cory Althoff - Programador Autodidata"

create_issue \
  "Cory Althoff: Ferramentas do programador (terminal, git, ambiente)" \
  $'O proprio livro tem um capitulo sobre Git/terminal — usar como checklist de auto-avaliacao contra o que ja foi praticado nos milestones anteriores.\n\n**Git a praticar:**\n- Revisar seu proprio historico de commits do repo e fazer um PR de "limpeza" (squash de commits antigos com rebase -i)' \
  "fonte:cory,tipo:exercicio,git:rebase" \
  "Cory Althoff - Programador Autodidata"

create_issue \
  "Cory Althoff: Encerramento - release final dos estudos" \
  $'Consolidar aprendizados do livro e do repositorio inteiro.\n\n**Git a praticar:**\n- Criar tag v1.0-estudos\n- Escrever release notes no GitHub resumindo a jornada (Guanabara + Matthes + Cory)' \
  "fonte:cory,tipo:projeto,git:release" \
  "Cory Althoff - Programador Autodidata"

echo "==> Concluido. Confira em: https://github.com/$REPO/issues"