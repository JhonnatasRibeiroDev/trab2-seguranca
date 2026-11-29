# Ficha de parâmetros do grupo — preencher antes da fase 2

Este arquivo registra apenas dados compartilháveis e operacionais. **Nunca preencha ou anexe a chave privada do WireGuard.**

## Grupo

| Campo | Valor |
| --- | --- |
| Número do grupo (`N`) | _Pendente — informado pelo monitor_ |
| Integrante 1 | _Pendente_ |
| Integrante 2 | _Pendente_ |
| Integrante 3 | _Pendente (se houver)_ |
| Responsável pela chave privada no Gateway | _Pendente_ |

## Dados recebidos da Matriz

| Campo | Valor |
| --- | --- |
| Endpoint público da Matriz | _Pendente — informado pelo monitor_ |
| Porta WireGuard | `51820` (confirmar com o monitor) |
| Chave pública da Matriz | _Pendente — informar somente quando recebida_ |
| IP VPN da Matriz | `10.10.10.1/24` |
| IP VPN do Gateway do grupo | `10.10.10.(10+N)/24` |
| Rede interna da Filial | `192.168.100.0/24` |
| Gateway interno da Filial | `192.168.100.1/24` |
| Cliente interno da Filial | `192.168.100.2/24` |

## Verificação da topologia VirtualBox

| Máquina | Adaptador esperado | Estado |
| --- | --- | --- |
| Cliente | Uma placa em Rede Interna `rede_filial` | _Pendente_ |
| Gateway | `eth0` em NAT ou Bridge | _Pendente_ |
| Gateway | `eth1` em Rede Interna `rede_filial` | _Pendente_ |

## Controle de recebimento

| Evento | Data/hora | Responsável | Observação |
| --- | --- | --- | --- |
| Chave pública do grupo enviada ao monitor | _Pendente_ | _Pendente_ | |
| Cadastro do *peer* confirmado pelo monitor | _Pendente_ | _Pendente_ | |
| VMs recebidas/importadas | _Pendente_ | _Pendente_ | |
