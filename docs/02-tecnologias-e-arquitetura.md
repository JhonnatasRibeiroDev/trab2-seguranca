# Tecnologias e arquitetura

## Mapa de tecnologias

| Tecnologia | Função no laboratório | Evidência de uso |
| --- | --- | --- |
| VirtualBox | Executar ambientes isolados para Cliente e Gateway | Configuração das placas de rede das duas VMs |
| Linux nas VMs fornecidas | Sistema operacional do Cliente e do Gateway | Interfaces, endereços e comandos executados |
| WireGuard (`wg`, `wg-quick`) | Criar e operar o túnel VPN de camada 3 | `wg0.conf`, `wg-quick up wg0` e `wg show` |
| Criptografia do WireGuard | Autenticação mútua por chaves públicas, troca de chaves e proteção dos dados | Explicação técnica no relatório; tráfego externo ilegível |
| IPv4 e roteamento | Conectar as sub-redes da Filial e do túnel | `ping` para o gateway e para `10.10.10.1` |
| Encaminhamento IPv4 (`net.ipv4.ip_forward`) | Permitir que o Gateway encaminhe pacotes do Cliente ao túnel | Parâmetro ativado no Gateway |
| `iptables`/NAT (`MASQUERADE`) | Traduzir os endereços da rede interna ao encaminhar pelo `wg0` | Regra `POSTROUTING` e comunicação bem-sucedida |
| ICMP (`ping`) | Validar conectividade básica | Saídas dos testes de conectividade |
| HTTP e `curl` | Gerar a requisição de teste ao recurso corporativo | Requisição e resposta do arquivo de teste |
| UDP/51820 | Transporte externo padrão da comunicação WireGuard | Campo UDP e porta observados na captura externa |
| Wireshark | Capturar, filtrar e comparar os dois pontos da topologia | Arquivos `.pcapng`, filtros e *prints* |

### Suite criptográfica a analisar

WireGuard utiliza uma suite criptográfica fixa, em vez de negociar um conjunto de algoritmos a cada conexão. Para a resposta técnica, confirmar e descrever: Curve25519/X25519 para chaves, ChaCha20-Poly1305 para confidencialidade e autenticação dos dados, BLAKE2s e HKDF na derivação/validação relacionada ao protocolo Noise. A consequência prática esperada é uma configuração mais simples e uma superfície de negociação menor que a do IPsec, embora com menor flexibilidade de algoritmos.

## Topologia alvo

```mermaid
flowchart LR
  C[VM Cliente\n192.168.100.2\nrede_filial] -->|HTTP em texto claro\nPonto A: captura interna| G
  G[VM Gateway da Filial\neth1: 192.168.100.1\nwg0: 10.10.10.(10+N)]
  G -->|WireGuard cifrado\nUDP/51820\nPonto B: captura externa| M[Matriz\nwg0: 10.10.10.1\nRecurso HTTP :8080]
```

## Interfaces e redes

| Máquina | Interface | Conexão/configuração esperada |
| --- | --- | --- |
| VM Cliente | `eth0` | Rede Interna VirtualBox `rede_filial`; IP `192.168.100.2/24` |
| VM Gateway | `eth1` | Rede Interna VirtualBox `rede_filial`; IP `192.168.100.1/24` |
| VM Gateway | `eth0` | NAT ou Bridge; saída para a rede do hospedeiro/Internet |
| VM Gateway | `wg0` | Túnel `10.10.10.(10+N)/24` |
| Matriz | interface VPN | `10.10.10.1/24` |

## Pontos de observação

| Ponto | Interface candidata | O que deve aparecer |
| --- | --- | --- |
| A — rede interna | `eth0` do Cliente ou `eth1` do Gateway | IPs internos/originais, TCP, HTTP e conteúdo legíveis |
| B — rede externa | `eth0` do Gateway ou interface física do host | IPs públicos dos gateways, UDP e dados WireGuard cifrados |

Um mesmo pacote não terá obrigatoriamente tamanho idêntico nos dois pontos: o tráfego externo inclui encapsulamento, autenticação/cifra e cabeçalhos externos.
