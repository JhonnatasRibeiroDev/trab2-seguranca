# Regras de negócio e operação

Embora o experimento não implemente um sistema de negócio, as regras abaixo são obrigatórias para que a topologia e a análise sejam válidas.

## Regras de topologia e endereçamento

| ID | Regra | Critério de aceitação |
| --- | --- | --- |
| RN-01 | O grupo deve ter no máximo três integrantes. | Grupo identificado no relatório. |
| RN-02 | A Filial possui duas VMs: Cliente e Gateway. | Cliente com uma interface interna; Gateway com uma externa e uma interna. |
| RN-03 | A rede interna da Filial é `192.168.100.0/24`. | Gateway `192.168.100.1` e Cliente `192.168.100.2` respondem ao teste local. |
| RN-04 | A rede do túnel é `10.10.10.0/24`. | Matriz em `10.10.10.1`; Gateway do grupo em `10.10.10.(10+N)`. |
| RN-05 | A interface externa do Gateway deve usar NAT ou Bridge. | Gateway tem saída para alcançar o endpoint público da Matriz. |
| RN-06 | A Matriz é mantida pela disciplina. | O grupo usa somente endpoint, chave pública e número recebidos; não altera o lado da Matriz. |

## Regras de segurança

| ID | Regra | Critério de aceitação |
| --- | --- | --- |
| RS-01 | Cada grupo gera seu próprio par de chaves WireGuard. | A chave pública é enviada ao monitor para cadastrar o *peer*. |
| RS-02 | A chave privada não pode ser divulgada. | Não aparece em relatório, *print*, repositório ou envio ao monitor. |
| RS-03 | O túnel deve autenticar os pares antes de trafegar dados. | `wg show` indica *handshake* recente após a configuração da Matriz. |
| RS-04 | O Gateway deve encaminhar pacotes do Cliente e aplicar NAT para o túnel. | `ip_forward` e regra `POSTROUTING -o wg0 -j MASQUERADE` estão ativos durante o teste. |
| RS-05 | A proteção da VPN vale no trecho entre gateways. | O relatório evidencia que HTTP ainda é legível nas redes internas. |
| RS-06 | A análise deve diferenciar tráfego de aplicação de pacotes de manutenção. | *Keepalives* são identificados por periodicidade/tamanho e não confundidos com o `curl`. |

## Regras de evidência e submissão

| ID | Regra | Critério de aceitação |
| --- | --- | --- |
| RE-01 | As capturas devem ocorrer durante a mesma requisição `curl`. | Horários e sequência dos pacotes permitem correlação entre os dois arquivos. |
| RE-02 | Os arquivos brutos têm nomes definidos no enunciado. | `captura_interna.pcapng` e `captura_externa.pcapng` estão presentes. |
| RE-03 | Cada resposta técnica precisa ser comprovada visualmente. | Relatório contém *prints* pertinentes de Wireshark/comandos. |
| RE-04 | A comparação de tamanho deve usar pacotes correspondentes. | O relatório registra os números dos quadros/pacotes e explica a diferença. |
| RE-05 | O relatório aborda as oito questões propostas. | Há uma seção identificável para cada questão e subitem. |

## Premissas e riscos

- A configuração só pode ser ativada depois que o monitor cadastrar a chave pública do grupo na Matriz; antes disso, a ausência de *handshake* é esperada.
- NAT ou firewall local podem impedir UDP/51820. Esse diagnóstico deve ser registrado, não contornado alterando a Matriz sem autorização.
- O valor de `PersistentKeepalive` deve ser registrado antes e depois de qualquer alteração para que a comparação seja reproduzível.
- Uma captura pode conter tráfego de fundo. A análise deve usar horário, endereços e sequência do `curl` para evitar conclusões incorretas.
