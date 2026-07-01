# Plano: Estudos-Python como treino de Git + GitHub

Ideia central: cada bloco de exercícios/projeto vira uma **issue**. Cada issue vira uma
**branch**. Cada branch fecha com um **Pull Request** (mesmo sendo você o único
"reviewer"). Conforme avança pelos módulos, a exigência de Git sobe de nível —
começa em commit simples e termina em CI + release com tag.

## Labels

| Label | Cor sugerida | Uso |
|---|---|---|
| `fonte:guanabara` | `#0E8A16` (verde) | Exercícios/projetos do curso Guanabara |
| `fonte:matthes` | `#1D76DB` (azul) | Curso Intensivo de Python (Matthes) |
| `fonte:cory` | `#5319E7` (roxo) | O Programador Autodidata (Cory Althoff) |
| `tipo:exercicio` | `#FBCA04` (amarelo) | Bloco de exercícios |
| `tipo:projeto` | `#B60205` (vermelho) | Projeto maior/capstone |
| `git:branch` | `#C2E0C6` | Praticar criação/nomeação de branch |
| `git:commit-convencional` | `#C2E0C6` | Praticar Conventional Commits |
| `git:pr` | `#C2E0C6` | Praticar abertura/descrição de PR |
| `git:conflito` | `#C2E0C6` | Praticar resolução de merge conflict |
| `git:rebase` | `#C2E0C6` | Praticar rebase/squash |
| `git:actions-ci` | `#C2E0C6` | Praticar GitHub Actions (lint/test) |
| `git:release` | `#C2E0C6` | Praticar tag/release |

## Milestones (7)

1. **Guanabara - Mundo 1 (Fundamentos)**
2. **Guanabara - Mundo 2 (Estruturas de Dados)**
3. **Guanabara - Mundo 3 (POO e Projetos)**
4. **Guanabara - Mundo 4 (Extras/Avançado)**
5. **Matthes - Fundamentos (Parte I)**
6. **Matthes - Projetos (Parte II: jogo / visualização de dados / app web)**
7. **Cory Althoff - Programador Autodidata**

## Progressão de dificuldade Git ao longo dos milestones

- **M1-M2**: 1 branch por bloco de exercícios, commits pequenos com Conventional
  Commits (`feat:`, `fix:`, `docs:`, `refactor:`), PR simples com checklist do que foi
  praticado.
- **M3**: PR obrigatório com descrição do problema + solução (template de PR), e ao
  menos 1 rebase interativo pra limpar histórico antes do merge.
- **M4-M5**: introduzir GitHub Actions rodando `flake8`/`black`/`pytest` no PR (mesmo
  que os testes sejam simples) — o PR só pode ser mergeado com CI verde.
- **M6 (projetos Matthes)**: cada projeto é uma branch de longa duração com múltiplos
  PRs pequenos (feature por feature) em vez de 1 PR gigante. Forçar pelo menos um
  merge conflict de propósito (editar o mesmo arquivo em duas branches) pra praticar
  resolução.
- **M7 (Cory)**: fechar o milestone com uma **release** (`git tag v1.0-estudos` +
  release notes no GitHub) resumindo o que foi aprendido.

## Convenção de nomes de branch

```
tipo/milestone/tema
ex: exercicio/mundo1/estruturas-condicionais
    exercicio/matthes/parte1-listas
    projeto/matthes/alien-invasion
```

## Template de Pull Request (sugestão para `.github/PULL_REQUEST_TEMPLATE.md`)

```markdown
## O que foi feito
-

## Fonte de estudo
- [ ] Guanabara  - [ ] Matthes  - [ ] Cory Althoff

## Checklist de Git praticado
- [ ] Commits seguem Conventional Commits
- [ ] Branch nomeada conforme convenção
- [ ] Sem conflitos pendentes com a main
- [ ] (se aplicável) CI passou

## O que aprendi de Python
-
```

## Como usar

1. Rode `criar_issues.sh` (requer `gh` CLI autenticado e o repo clonado localmente,
   ou ajuste a variável `REPO` no topo do script para rodar remotamente).
2. Ele cria as labels, os 7 milestones e as issues abaixo, todas já linkadas ao
   milestone correto.
3. Trabalhe issue por issue: `git checkout -b tipo/milestone/tema`, comite, abra PR
   referenciando `Closes #N`, mergeie.
