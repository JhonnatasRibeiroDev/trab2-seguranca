# Plano de trabalho — a fazer e realização

Este plano separa o que precisa ser decidido e preparado da execução prática. A fase de realização só começa quando a lista de preparação estiver aprovada pelo grupo.

## 1. A fazer — preparação (sem alterar as VMs)

- [ ] Identificar integrantes e definir uma pessoa responsável por guardar a chave privada do Gateway.
- [ ] Confirmar com o monitor o número `N` do grupo, endpoint/IP público da Matriz e a chave pública da Matriz.
- [x] Baixar/importar as duas VMs fornecidas e registrar a versão usada, sem executar alterações de rede ainda.
- [ ] Conferir no VirtualBox a topologia de adaptadores exigida:
  - Cliente: uma placa em Rede Interna, nome `rede_filial`;
  - Gateway: `eth0` em NAT/Bridge e `eth1` em Rede Interna `rede_filial`.
- [ ] Definir onde serão guardados os dois `.pcapng`, os *prints* e o relatório.
- [ ] Preparar uma planilha ou o [registro de evidências](05-evidencias-e-relatorio.md) para anotar hora, interface, filtro e números dos pacotes.
- [ ] Revisar as regras de segurança: nenhuma chave privada em capturas de tela ou documentação submetida.
- [x] Definir os filtros de captura/análise: HTTP/TCP e `ip.addr == 10.10.10.1` para o ponto interno; UDP/porta WireGuard para o externo.

**Marco de saída:** todos os parâmetros externos foram recebidos do monitor, as VMs estão corretas e o grupo sabe onde armazenará as evidências.

## 2. Realização — configuração controlada

1. No Gateway, gerar o par de chaves WireGuard.
2. Enviar somente a chave pública ao monitor e aguardar a configuração do *peer* na Matriz.
3. Completar `/etc/wireguard/wg0.conf` com os parâmetros do grupo e preservar a chave privada fora de qualquer material entregue.
4. Ativar o túnel com `sudo wg-quick up wg0`.
5. Conferir o estado com `sudo wg show`; registrar a presença de *handshake* recente.
6. Habilitar encaminhamento IPv4:

   ```bash
   sudo sysctl -w net.ipv4.ip_forward=1
   ```

7. Habilitar o mascaramento para a rede interna:

   ```bash
   sudo iptables -t nat -A POSTROUTING -o wg0 -j MASQUERADE
   ```

8. Registrar a configuração efetiva e ocultar qualquer segredo antes de produzir *prints*.

**Marco de saída:** o Gateway tem túnel ativo, roteia pacotes e está pronto para receber tráfego do Cliente.

## 3. Realização — validação funcional

Na VM Cliente, executar e registrar, nesta ordem:

```bash
ping -c 4 192.168.100.1
ping -c 4 10.10.10.1
curl -v http://10.10.10.1:8080/dados_confidenciais.txt
```

Critérios de aprovação:

- o primeiro `ping` comprova a rede local da Filial;
- o segundo comprova o encaminhamento pelo túnel;
- o `curl` retorna o recurso da Matriz;
- o Gateway apresenta *handshake* recente após os testes.

Se algum critério falhar, registrar comando, saída, horário e interface envolvidos antes de fazer nova alteração. Isso evita perder a causa do erro.

## 4. Realização — captura e análise

1. Iniciar a captura interna no ponto A e salvar como `captura_interna.pcapng`.
2. Iniciar a captura externa no ponto B e salvar como `captura_externa.pcapng`.
3. Confirmar que ambas as capturas estão gravando.
4. Executar o `curl` uma única vez de forma identificável; anotar horário exato.
5. Parar as capturas depois que a resposta terminar e preservar os arquivos brutos.
6. Na captura interna, localizar TCP/HTTP, anotar IPs, `GET`, cabeçalhos e resposta.
7. Na captura externa, localizar os datagramas UDP simultâneos, anotar IPs públicos, porta e tamanhos.
8. Correlacionar os pacotes do `curl` pelo tempo/sequência e separá-los dos *keepalives*.
9. Preencher as respostas do relatório com *prints* e números de quadros do Wireshark.

## 5. Realização — revisão e entrega

- [ ] As duas capturas possuem os nomes exigidos e abrem no Wireshark.
- [ ] O relatório responde às questões 1–8, incluindo todos os subitens.
- [ ] Há evidência visual para cada resposta factual.
- [ ] Nenhuma chave privada, token ou dado não autorizado aparece nos anexos.
- [ ] A comparação de tamanho cita os pacotes correspondentes e explica o overhead.
- [ ] A explicação deixa claro que a VPN não cifra o tráfego dentro das redes internas.
