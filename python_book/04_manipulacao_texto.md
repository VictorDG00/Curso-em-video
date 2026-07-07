---
title: F-strings
description: "Formatação de string: Python 2 (%), Python 3 (.format), Python 3.6+ (f-string)"
order: 04
tags: [python, fundamentos]
---
# F-strings

### Python 2

```Python 2.7.18
nome = "Ana"
idade = 30
print("Meu nome é %s e tenho %d anos" % (nome, idade))
```

### Python 3

```Python 3
nome = "Ana"
idade = 30
print("Meu nome é {} e tenho {} anos".format(nome, idade))
```

### Python 3.6 em diante

```Python ^3.6
nome = "Ana"
idade = 30
print(f"Meu nome é {nome} e tenho {idade} anos")
```
