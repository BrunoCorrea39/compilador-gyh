# Compilador GYH → C

> 🇬🇧 [English summary below](#english-summary)

Compilador para a **GYH**, uma linguagem didática em português, escrito em **Java com ANTLR 4**. Ele faz as quatro etapas clássicas de um compilador e traduz o programa GYH para **código C** que pode ser compilado com o `gcc`.

![Java](https://img.shields.io/badge/Java-ED8B00?logo=openjdk&logoColor=white)
![ANTLR](https://img.shields.io/badge/ANTLR-4.7.2-red)
![C](https://img.shields.io/badge/saída-C-A8B9CC?logo=c&logoColor=black)

```mermaid
flowchart LR
    A[programa.gyh] --> B[Análise léxica<br/>GyhLangLexer]
    B --> C[Análise sintática<br/>GyhLangParser]
    C --> D[Análise semântica<br/>AnalisadorSemantico]
    D --> E[Geração de código<br/>GeradorCodigo]
    E --> F[programa_gerado.c]
```

---

## Exemplo

Entrada em GYH ([`exemplos/L1.gyh`](exemplos/L1.gyh)):

```text
[DECLARAR]
n : INTEGER
i : INTEGER
soma : INTEGER
media : REAL

[PROGRAMA]
IMPRIMIR "Digite um numero:"
LER n
soma := 0
i := 1
ENQTO i <= n
INICIO
    soma := soma + i
    i := i + 1
FINAL
media := soma / n
IMPRIMIR "Soma:"
IMPRIMIR soma
SE soma > 100 ENTAO
    IMPRIMIR "Resultado grande"
SENAO
    IMPRIMIR "Resultado pequeno"
```

Saída gerada pelo compilador ([`docs/L1_gerado.c`](docs/L1_gerado.c)):

```c
#include <stdio.h>
#include <stdlib.h>

int main() {
    int soma;
    int i;
    double media;
    int n;

    printf("Digite um numero:\n");
    scanf("%d", &n);
    soma = 0;
    i = 1;
    while (i<=n) {
        soma = soma+i;
        i = i+1;
    }
    media = soma/n;
    printf("Soma:\n");
    printf("%d\n", soma);
    if (soma>100) {
        printf("Resultado grande\n");
    } else {
        printf("Resultado pequeno\n");
    }

    return 0;
}
```

Compilando o C com `gcc` e digitando `20`, o programa imprime `Soma: 210` e `Resultado grande`.

---

## A linguagem GYH

| Construção | Sintaxe |
| --- | --- |
| Seções | `[DECLARAR]` com as variáveis, depois `[PROGRAMA]` com os comandos |
| Declaração | `nome : INTEGER` ou `nome : REAL` |
| Atribuição | `x := expressão` |
| Entrada / saída | `LER x` · `IMPRIMIR x` · `IMPRIMIR "texto"` |
| Condição | `SE expr ENTAO comando` com `SENAO comando` opcional |
| Repetição | `ENQTO expr comando` |
| Bloco | `INICIO ... FINAL` |
| Operadores | `+ - * /`, parênteses, relacionais (`< <= > >= == !=`), lógicos `E` / `OU` |
| Comentário | linha iniciada por `#` |

Variáveis começam com letra minúscula. Números podem ser inteiros (`10`) ou reais (`2.5`).

---

## Como cada etapa funciona

- **Léxica e sintática:** lexer e parser gerados pelo ANTLR 4.7.2 a partir da gramática da linguagem. O `GyhLangErrorListener` substitui o tratamento padrão do ANTLR e informa linha e coluna de cada erro.
- **Semântica:** o `AnalisadorSemantico` percorre a árvore com um *listener* e mantém uma **tabela de símbolos**. Ele detecta:
  - variável declarada duas vezes;
  - uso de variável não declarada;
  - atribuição de `REAL` a uma variável `INTEGER` (o contrário é permitido);
  - texto (`String`) usado em conta aritmética ou comparado com número.
- **Geração de código:** o `GeradorCodigo` monta uma lista de objetos de comando (`CommandAtribuicao`, `CommandEntrada`, `CommandSaida`, `CommandCondicao`, `CommandRepeticao`), cada um responsável por gerar o seu trecho em C. Pilhas controlam as estruturas aninhadas (`SE` dentro de `ENQTO`, por exemplo). O tipo de cada variável define o formato no `printf`/`scanf` (`%d` ou `%lf`).
- **Testes:** o `TestadorGyhLang` compila todos os arquivos da pasta `exemplos/` e mostra em qual etapa cada um parou ([relatório de exemplo](docs/relatorio_testes.txt)).

---

## Como rodar

Pré-requisito: **JDK 11 ou superior**. O runtime do ANTLR já está em `lib/`.

```bash
./compilar.sh                      # compila e roda exemplos/L1.gyh
./compilar.sh exemplos/meu.gyh     # roda outro arquivo
./testar.sh                        # roda todos os exemplos e mostra o relatório
gcc programa_gerado.c -o prog && ./prog
```

No Windows: `compilar.bat` ou `compilar.bat exemplos\meu.gyh`.

## Estrutura

```
src/        # Main, analisador semântico, gerador de código, comandos e classes geradas pelo ANTLR
exemplos/   # programas .gyh (válido, com erro semântico e com erro sintático)
docs/       # saídas reais: código C gerado e relatório dos testes
lib/        # antlr-4.7.2-complete.jar (licença BSD)
```

> O arquivo `.g4` original da gramática não foi preservado. As classes `GyhLang*` em `src/` foram geradas a partir dele pelo ANTLR 4.7.2 e são as usadas na compilação.

## Autores

Trabalho em dupla da disciplina de Compiladores (Engenharia de Computação, UTFPR Apucarana, 2025/2):

- **Bruno Correa Borges Silva** — [@BrunoCorrea39](https://github.com/BrunoCorrea39)
- **Pedro**

---

## English summary

A compiler for **GYH**, a small teaching language with Portuguese keywords, written in **Java with ANTLR 4**. It runs lexical, syntactic and semantic analysis (symbol table, undeclared/duplicated variables, type compatibility between `INTEGER` and `REAL`, strings in arithmetic) and generates **C code** using command objects for each statement, with stacks to handle nested `if`/`while` blocks. A test runner compiles every program in `exemplos/` and reports at which phase each one stopped. Run it with `./compilar.sh` (JDK 11+, ANTLR runtime included).
