# Visão geral e entregáveis

## Objetivo

Implantar uma ligação VPN *gateway-to-gateway* usando WireGuard entre a rede de uma Filial e a Matriz disponibilizada pela disciplina. O experimento deve demonstrar, com capturas de rede, a diferença entre o HTTP visto dentro da rede privada da Filial e o tráfego cifrado que percorre a rede externa.

## Limites do trabalho

| Dentro do escopo | Fora do escopo |
| --- | --- |
| Configurar duas VMs e um túnel WireGuard | Desenvolver uma aplicação web própria |
| Habilitar roteamento e NAT no gateway da Filial | Alterar a infraestrutura, o servidor ou as chaves da Matriz |
| Testar `ping` e `curl` do Cliente à Matriz | Expor serviços adicionais na Internet |
| Capturar e analisar tráfego nos dois pontos definidos | Usar dados reais/sensíveis fora do recurso de teste fornecido |
| Elaborar relatório técnico fundamentado | Declarar o tráfego interno como protegido só porque existe uma VPN |

## Resultado funcional esperado

- O Cliente (`192.168.100.2`) alcança o Gateway da Filial (`192.168.100.1`).
- O Cliente alcança a Matriz pelo túnel (`10.10.10.1`).
- O comando `curl -v http://10.10.10.1:8080/dados_confidenciais.txt` retorna o recurso disponibilizado pela Matriz.
- O WireGuard apresenta *handshake* recente em `sudo wg show`.
- As duas capturas permitem correlacionar a mesma requisição HTTP: texto claro no ponto interno e datagramas UDP cifrados no ponto externo.

## Entregáveis obrigatórios

1. Relatório técnico com respostas às oito questões do enunciado e capturas de tela que as comprovem.
2. `captura_interna.pcapng`, salvo durante a execução do `curl` na rede entre Cliente e Gateway.
3. `captura_externa.pcapng`, salvo no mesmo intervalo, na saída externa do Gateway.

## Entradas que dependem da disciplina

Estes dados não devem ser inventados nem versionados no repositório:

- número `N` do grupo;
- confirmação de que o monitor cadastrou o *peer* do grupo no lado da Matriz.

As VMs oficiais disponibilizadas pela monitoria já trazem o endpoint e a chave pública da Matriz em `wg0.conf`; o grupo não deve alterá-los sem orientação. O grupo precisa gerar seu par de chaves WireGuard e enviar **somente a chave pública** ao monitor. A chave privada é segredo do Gateway e não deve aparecer no relatório, em *prints* ou em arquivos enviados.
