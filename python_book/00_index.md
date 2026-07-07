---
title: Python Book
description: Resumo de estudos - Curso em Vídeo Python (Mundo 1, 2, 3), Programador Autodidata, Curso Intensivo de Python
tags: [python, fundamentos]
---

# Python Book — Índice

Ordem sugerida de criação/leitura dos arquivos. Cada um deve ser um `.md` separado na mesma pasta.

| # | Arquivo | Conteúdo |
|---|---------|----------|
| 01 | `01_variaveis.md` | Regras de nomenclatura, palavras reservadas, variáveis simples, listas, tuplas, conjuntos, dicionários |
| 02 | `02_tipos_primitivos.md` | int, float, bool, str, Nulo (None) |
| 03 | `03_tipos_especiais.md` | Byte, Range |
| 04 | `04_manipulacao_texto.md` | Formatação de string: Python 2 (%), Python 3 (.format), Python 3.6+ (f-string) |
| 05 | `05_operadores.md` | Aritméticos, comparação, lógicos |
| 06 | `06_estruturas_condicionais.md` | if / elif / else |
| 07 | `07_estruturas_repeticao.md` | while, for, break, continue |
| 08 | `08_funcoes.md` | def, parâmetros, retorno, escopo |
| 09 | `09_excecoes.md` | try / except / finally, Traceback do interpretador |
| 10 | `10_arquivos.md` | Leitura e escrita de arquivos |
| 11 | `11_modulos_pacotes.md` | import, criação de módulos próprios |
| 12 | `12_poo.md` | Classes, objetos, herança, polimorfismo |
| 13 | `13_guia_de_estilo.md` | PEP 8 - convenções de nomenclatura (snake_case, camelCase, etc.) e demais recomendações de estilo |
| 14 | `14_referencia_rapida.md` | Comandos com barra invertida (\n, \t), atalhos e notas soltas |

## Front matter por arquivo

Cada arquivo de conteúdo deve começar assim:

```yaml
---
title: Nome do Capítulo
description: texto
order: 01
tags: [python, fundamentos]
---
```

## Template por conceito (dentro de cada arquivo)

```md
### Nome do conceito
Definição curta.

\`\`\`Python 3.x
exemplo de código
\`\`\`

> 💡 **Dica:** observação relevante
> ⚠️ **Cuidado:** erro comum
```

---
Ajustar a numeração/ordem conforme o curso avançar (os capítulos 06+ são estimativa baseada no conteúdo típico dos Mundos 1-3 do Curso em Vídeo — pode reordenar).
