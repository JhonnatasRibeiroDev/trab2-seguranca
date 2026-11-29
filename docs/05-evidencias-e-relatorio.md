# Registro de evidências e roteiro do relatório

## Registro mínimo por execução

Preencher durante o laboratório. Esse registro evita depender apenas da memória ao redigir o relatório.

| Item | Valor a registrar |
| --- | --- |
| Data/hora do `curl` | |
| Interface e máquina do ponto A | |
| Interface e máquina do ponto B | |
| Valor de `PersistentKeepalive` | |
| Estado/horário do último *handshake* | |
| Número do quadro HTTP de requisição | |
| Número do quadro HTTP de resposta | |
| Número(s) do(s) datagrama(s) UDP externo(s) correlacionado(s) | |
| Tamanho interno e externo comparados | |
| Filtros Wireshark usados | |

## Estrutura recomendada do relatório

1. **Identificação e objetivo:** grupo, objetivo do experimento e topologia resumida.
2. **Ambiente montado:** VMs, interfaces, endereços e tecnologias usadas. Não incluir chaves privadas.
3. **Procedimento:** configuração do túnel, encaminhamento/NAT, testes e método de captura.
4. **Resultados das questões 1 a 8:** uma subseção por questão, respondendo cada letra e inserindo o *print* correspondente.
5. **Conclusão:** o que a comparação entre os dois pontos demonstrou sobre encapsulamento, confidencialidade e os limites da VPN.
6. **Anexos:** os dois arquivos `.pcapng` exigidos.

## Evidências necessárias por questão

| Questão | Evidência principal esperada |
| --- | --- |
| 1. WireGuard e *keepalive* | `wg show`, trecho saneado de `wg0.conf`, datagramas periódicos no Wireshark e comparação antes/depois se o valor for alterado |
| 2. `iptables` | Comandos/regras aplicados e explicação de `ip_forward` e `MASQUERADE` |
| 3. Rede interna | Pacotes HTTP que exibem IPs, requisição ao recurso e conteúdo da resposta |
| 4. Rede externa | Datagrama UDP WireGuard com IPs externos e porta, sem URL/conteúdo/IPs internos visíveis |
| 5. Overhead e MTU | Quadro interno e datagrama externo correlacionados, tamanhos e explicação dos cabeçalhos/encapsulamento |
| 6. Comparação com IPsec | Justificativa para ESP no modo túnel e quadro comparativo de semelhanças/diferenças |
| 7. Defesa em profundidade | Demonstração de HTTP legível na rede interna e proposta de TLS/HTTPS ponta a ponta |
| 8. Interceptação externa | Separação entre metadados observáveis e conteúdo protegido contra leitura/adulteração |

## Resultado analítico que o relatório deve sustentar

| Propriedade | Rede interna da Filial | Rede externa entre gateways |
| --- | --- | --- |
| Endereços visíveis | Cliente e Matriz (endereços originais) | Endereços externos dos gateways |
| Transporte visível | TCP associado ao HTTP | UDP que transporta WireGuard |
| URL, cabeçalhos e corpo HTTP | Legíveis, por ser HTTP puro | Não legíveis, pois estão encapsulados e cifrados |
| Proteção provida pelo WireGuard | Ainda não protege esse trecho local | Confidencialidade e integridade do tráfego no túnel |

Essa conclusão não deve ser generalizada como “HTTP está seguro em toda parte”: a VPN protege o trânsito entre os gateways. Para confidencialidade também dentro das redes de origem e destino, o serviço deve usar TLS/HTTPS além da VPN.
