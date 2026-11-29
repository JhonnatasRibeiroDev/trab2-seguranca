# Execução das fases 2 e 3 — estado atual

**Data:** 29/11/2026  
**Estado:** execução parcial e corretamente bloqueada por uma dependência externa.

## Fase 2 — configuração do Gateway

### Concluído

- As VMs `Filial-Gateway` e `Filial-Cliente` foram iniciadas com sucesso em modo *headless*.
- Foi corrigido apenas o destino do log serial importado da appliance, que apontava para uma pasta inexistente do criador da imagem. A rede e os discos das VMs não foram alterados por essa correção.
- Foi confirmado que o WireGuard está instalado no Gateway, pois os comandos `wg genkey` e `wg pubkey` foram executados com sucesso.
- O par de chaves do Gateway foi criado em `/etc/wireguard/priv` e `/etc/wireguard/pub`, usando `umask 077`.
- O encaminhamento IPv4 foi habilitado e validado com `net.ipv4.ip_forward = 1`. A evidência foi guardada apenas no ambiente local.
- O `wg0.conf` fornecido pela monitoria foi conferido: endpoint, chave pública da Matriz, `AllowedIPs` e `PersistentKeepalive = 25` já estão preenchidos.

### Chave pública do Gateway

Envie ao monitor a chave pública gerada no Gateway junto do número do grupo. Para consultá-la localmente, execute no Gateway:

```sh
sudo cat /etc/wireguard/pub
```

A chave pública não é uma senha, mas também não é necessária para compreender ou reutilizar este roteiro; por isso, o seu valor específico não é publicado neste repositório. A chave privada permanece somente no Gateway e não foi exposta.

### Bloqueio atual

O arquivo contém deliberadamente o valor pendente abaixo:

```ini
Address = 10.10.10.N/24
```

Não é seguro substituir `N` por um valor arbitrário: o endereço correto é `10.10.10.(10+N)/24`, onde `N` vem do monitor. Além disso, o monitor precisa cadastrar a chave pública acima como *peer* na Matriz. Portanto, `wg-quick up wg0` e a regra de NAT ainda **não** foram executados.

## Fase 3 — testes de acesso

| Teste | Resultado | Evidência |
| --- | --- | --- |
| Cliente → Gateway `ping -c 4 192.168.100.1` | Sucesso: 4 enviados, 4 recebidos, 0% de perda | Evidência mantida apenas localmente |
| Cliente → Matriz `ping -c 4 10.10.10.1` | Falhou como esperado: 4 enviados, 0 recebidos, 100% de perda | Evidência mantida apenas localmente |
| Cliente → recurso HTTP com `curl` | Não executado: depende de túnel ativo e de *handshake* da Matriz | — |

O primeiro teste valida as interfaces e a rede interna `rede_filial`. O segundo não indica defeito local: ele é a consequência esperada de `wg0` ainda não possuir um endereço válido nem *peer* registrado.

## Ação pendente para concluir as fases 2 e 3

1. Obter do monitor o número do grupo `N` e a confirmação de cadastro da chave pública.
2. Alterar a linha `Address` para `10.10.10.(10+N)/24`.
3. Subir o túnel com `sudo wg-quick up wg0` e comprovar *handshake* recente com `sudo wg show`.
4. Criar a regra de NAT: `sudo iptables -t nat -A POSTROUTING -o wg0 -j MASQUERADE`.
5. Repetir o `ping` para `10.10.10.1` e executar o `curl` para `dados_confidenciais.txt`.

Depois desses itens, será possível iniciar a fase 4 de capturas simultâneas.
