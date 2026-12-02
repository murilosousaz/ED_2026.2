# Sistema de Gerenciamento de Inscrições em Eventos Acadêmicos

Trabalho prático de Estrutura de Dados — UECE, 2026.2.

Aplicação em C11 para gerenciar atividades acadêmicas, inscrições, lista de espera,
consultas e histórico de operações. O projeto utiliza TADs, árvore binária de busca,
lista simplesmente encadeada e fila FIFO.

## Integrantes e atribuições

| Integrante | Participação | Atribuições |
|---|---:|---|
| **Murilo Sousa de Assis** | **50%** | Coordenação técnica e arquitetura; integração dos módulos; fluxo principal e validação dos comandos; regras de negócio e testes integrados. |
| **Victor Hugo Silva Santos** | **25%** | TADs Lista e Fila; operações de inscrição, cancelamento e promoção FIFO; testes das estruturas encadeadas. |
| **Antonio Mozar Braga** | **25%** | Árvore Binária de Busca e TAD Atividade; histórico de operações; documentação, revisão e testes estruturais. |

As porcentagens representam a divisão de contribuição definida para o trabalho.

## Requisitos

- GCC ou compilador compatível com C11
- GNU Make

## Compilação e execução

Na raiz do projeto:

```sh
make clean
make
./bin/eventos
```

Para executar um caso de teste:

```sh
./bin/eventos < testes/t01.in
```

Para comparar a saída com o resultado esperado:

```sh
./bin/eventos < testes/t01.in > /tmp/resultado.out
diff -u testes/t01.out /tmp/resultado.out
```

## Executar todos os testes

```sh
make test
```

## Organização

```text
ED_2026.2/
├── src/
│   ├── main.c       # Interface de comandos e regras de negócio
│   ├── atividade.c  # TAD Atividade
│   ├── abb.c        # Árvore Binária de Busca
│   ├── lista.c      # Lista encadeada de inscritos
│   ├── fila.c       # Fila FIFO de espera
│   └── historico.c  # Histórico cronológico
├── testes/          # Entradas e saídas esperadas
├── bin/             # Executável gerado
├── manifesto.json   # Integrantes, percentuais e atribuições
└── Makefile
```

## Melhorias aplicadas

- Verificação de falhas de alocação nas inserções de inscritos e na fila de espera.
- Validação de títulos com tamanho compatível com o campo armazenado.
- Detecção de linhas de entrada excessivamente longas e de excesso de argumentos.
- Prevenção de overflow ao aumentar a capacidade de uma atividade.
- Alocação do vetor de promoções antes de alterar a capacidade.
- Dependências automáticas de cabeçalhos no Makefile.
- Alvo `make test` para executar e comparar os cinco cenários fornecidos.

## Restrições do formato de entrada

Títulos de atividades e nomes são tokens únicos, sem espaços (pode-se usar `_`),
conforme o formato de comandos adotado pelo projeto. A árvore binária de busca
não é balanceada; no pior caso, operações podem custar O(A), em que A é o número
de atividades.
