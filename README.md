# ⚙️ Máquina de Turing Universal (MTU)

Implementação de uma Máquina de Turing Universal desenvolvida em **Ruby** como requisito de avaliação da disciplina de Linguagens Formais e Autômatos.

## 📖 Sobre o Projeto

A Máquina de Turing Universal (MTU) é um tipo especial de Máquina de Turing teórica criada por Alan Turing em 1936. Ela é capaz de simular qualquer outra Máquina de Turing, provando que qualquer problema computável pode ser resolvido por uma única máquina devidamente programada.

Este projeto recebe como entrada a codificação de uma Máquina de Turing $C(M)$ e uma cadeia de entrada $w$, no formato $C(M)\#w$. A MTU realiza o *parsing* estrutural das regras e executa a fita passo a passo, decidindo ao final se a cadeia é **ACEITA** ou **REJEITADA** pela máquina simulada.

A definição formal da linguagem reconhecida por esta MTU é:
$$L = \{C(M)w \in \Sigma^* | w \in L(M)\}$$

## 🏗️ Arquitetura e Restrições Cumpridas

Este projeto foi desenhado sob forte rigor teórico e técnico para respeitar **todas as restrições** impostas pelo enunciado:
- ✅ **Separação de Arquivos:** O motor da máquina e os arquivos de teste (máquinas e fitas) estão estritamente separados. A MTU consome arquivos `.txt` externos.
- ✅ **Proibição de Tabelas/Hash:** O motor não utiliza Dicionários, Hashes ou mapas de chave-valor. A busca por transições é feita de forma estritamente linear (`array.each`), simulando o comportamento de varredura real de uma fita.
- ✅ **Zero Dependências:** Não foi utilizada nenhuma `gem` ou biblioteca de simulação externa.
- ✅ **Robustez:** Implementação de proteções contra loop infinito e validação estrita do *parsing* (a máquina aborta imediatamente se encontrar símbolos fora da codificação padrão).
- ✅ **Aceitação Teórica Correta:** A aceitação só é validada quando a máquina efetivamente **para** (falta de transição). Se parar em um estado final, aceita; caso contrário, rejeita.

## 🔠 Padrão de Codificação (Encoding)

A máquina lê uma codificação estrita baseada no formato exigido no enunciado:

| Elemento | Codificação |
| :--- | :--- |
| **Separador** | `#` (Divide as regras da fita de entrada) |
| **Estado Inicial/Comum** | `fa`, `faa`, `faaa`, ... |
| **Estado de Aceitação** | `fb`, `fbb`, `fbbb`, ... |
| **Símbolos da Fita** | `sc` (a), `scc` (b), `sccc` (c), ... |
| **Símbolo Branco** | `_` |
| **Movimentos** | `d` (Direita), `e` (Esquerda) |

*Exemplo de uma transição $\delta(fa, sc) \rightarrow (fb, scc, d)$ decodificada: `fascfbsccd`*

## 📁 Estrutura do Repositório

- `mtu.rb`: O "cérebro" do projeto. Contém as classes e os algoritmos de separação, tokenização da fita, *parsing* de regras e o Motor de Execução (*loop* principal).
- `main.rb`: O ponto de entrada (CLI) que lê um arquivo `.txt` externo e o injeta na MTU.
- Arquivos `.txt`: Os cenários de testes, contendo a codificação da máquina somada à fita alvo.

## 🚀 Como Executar

Certifique-se de ter o **Ruby** instalado no seu ambiente. 
No terminal, execute o `main.rb` passando o arquivo de texto com o cenário que deseja testar como argumento:

```bash
ruby main.rb <nome_do_arquivo.txt>