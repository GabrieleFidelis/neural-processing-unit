# NPU V7.1 – Acelerador Neural para Integração com CPU

## Introdução

A NPU V7.1 (Neural Processing Unit) é uma unidade de processamento neural desenvolvida como um acelerador de hardware para operações de multiplicação e acumulação (MAC), comuns em redes neurais artificiais. Originalmente projetada para classificação de dígitos manuscritos (MNIST) utilizando uma rede neural MLP (Multi-Layer Perceptron), sua arquitetura é modular e adaptável a diferentes topologias de redes neurais.  

[Link para datasheet da NPU V7.1](https://www.ee.columbia.edu/~kinget/EE6350_S23/team08_npu_website/embedded_files/NPU_V7.1_Datasheet.pdf)

> **Referência:**  
> Este projeto foi adaptado a partir do trabalho desenvolvido na disciplina EE4840 Embedded Systems da Columbia University. O projeto original está disponível no GitHub: [CNN Accelerator Based on FPGA](https://github.com/qixiao1224/ee4840project/tree/aba20a507c807a3e9368efa9ba114a2b2a595e6e)

## Arquitetura e Funcionalidades

A NPU V7.1 é composta por três blocos principais:

1. **FSM (Finite State Machine):**  
   Controla o fluxo de operações, incluindo configuração de parâmetros e controle de saída.

2. **NPU Core:**  
   Realiza operações de computação, incluindo:
   - **Módulo MAC:** Operações de multiplicação e acumulação com saturação.
   - **Módulo ReLU:** Função de ativação ReLU, com opção de bypass.
   - **PISO (Parallel-In Serial-Out):** Converte saídas de 16 bits para 8 bits.
   - **FIFO:** Armazena temporariamente resultados.
   - **Comparator:** Seleciona o maior valor, útil para pooling.

3. **SSFR (Stationary Special Function Registers):**  
   Registros de controle para configuração de parâmetros como seleção de saída, habilitação de módulos e reset.

## Integração com Processador (CPU)

Para integrar a NPU V7.1 em um design digital com CPU:

- **Comunicação CPU ↔ NPU:**  
  A CPU envia sinais de controle para configurar a NPU e iniciar operações de inferência.

- **Sincronização:**  
  Como a NPU opera a 6,25 MHz e a CPU pode ter clock mais rápido, é necessário implementar buffers/FIFOs para manter integridade dos dados.

- **Controle de Fluxo:**  
  A CPU monitora sinais da NPU (ex: `FULL`/`EMPTY` do FIFO) para coordenar leitura e alimentação de dados.

- **Interface de Dados:**  
  A CPU utiliza controladores de interface para gerenciar transferência de dados 8 bits entre memória e NPU.

## Aplicações

- Classificação de imagens em tempo real.  
- Reconhecimento de dígitos manuscritos ou impressos.  
- Processamento de sinais para detecção de padrões/anomalias.

## Conclusão

A NPU V7.1 fornece aceleração eficiente de redes neurais em sistemas embarcados. Sua modularidade e registradores configuráveis permitem integração flexível com diferentes designs de CPU, sendo útil para aplicações em processamento de sinais e imagens.
