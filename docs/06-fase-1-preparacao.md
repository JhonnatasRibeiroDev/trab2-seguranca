# Fase 1 — preparação e prontidão

**Estado:** parcialmente concluída em 29/11/2026. Esta fase não altera a configuração de nenhuma máquina virtual nem cria o túnel.

## Itens realizados no repositório

| Item | Estado | Evidência |
| --- | --- | --- |
| Requisitos e entregáveis mapeados | Concluído | Documentos `01` a `05` em `docs/` |
| Estrutura para armazenar resultados criada | Concluído | `resultados/capturas/` e `resultados/evidencias/` |
| Ficha de parâmetros do grupo criada | Concluído | [template-parametros-do-grupo.md](template-parametros-do-grupo.md) |
| Estratégia de captura e filtros definidos | Concluído | [05-evidencias-e-relatorio.md](05-evidencias-e-relatorio.md) |
| Guia de revisão de segredos definido | Concluído | Nenhuma chave privada deve ser incluída nos arquivos de `docs/` ou `resultados/` |
| Pré-requisitos do host instalados | Concluído | VirtualBox `7.2.6`, TShark/Wireshark `4.6.4` e WireGuard Tools `1.0.20250521` verificados |
| Permissão de captura para usuário regular | Concluído | Usuário adicionado ao grupo `wireshark`; `dumpcap` tem as capacidades necessárias e TShark lista as interfaces numa nova sessão de grupo |
| VMs oficiais obtidas e importadas | Concluído | Arquivo `materiais/vms/distribuir.zip` validado; VMs `Filial-Gateway` e `Filial-Cliente` registradas no VirtualBox |
| Topologia importada validada | Concluído | Gateway: Adaptador 1 NAT e Adaptador 2 `rede_filial`; Cliente: Adaptador 1 `rede_filial` e Adaptador 2 desativado |

## Dependências pendentes

| Dependência | Responsável | Situação atual | Ação necessária |
| --- | --- | --- | --- |
| Integrantes do grupo | Grupo | Não informado | Preencher a ficha de parâmetros. |
| Número do grupo `N` | Monitor | Não disponível localmente | Solicitar/confimar com o monitor. |
| Endpoint e chave pública da Matriz | Monitoria/appliance | Já preenchidos na configuração da VM fornecida | Não alterar; confirmar com o monitor apenas se o enunciado for atualizado. |
| Cadastro do *peer* do grupo na Matriz | Monitor | Pendente | Gerar a chave pública do Gateway e enviá-la junto do número `N`. |
| WireGuard nas VMs | Grupo | Confirmado no Gateway | Par de chaves gerado com sucesso durante a fase 2. |

## Instalação pendente no host

Foi preparado o instalador [install-host-prerequisites.sh](../scripts/install-host-prerequisites.sh). Como o host exige a senha interativa do `sudo`, ele deve ser executado no terminal local por uma pessoa autorizada:

```bash
bash scripts/install-host-prerequisites.sh
```

O script instala `virtualbox`, `wireshark`, `tshark` e `wireguard-tools`, e em seguida mostra as versões detectadas. Durante a instalação do Wireshark, habilite a captura para usuários não privilegiados somente se o ambiente e a política local permitirem; a alternativa segura é capturar usando privilégios administrativos apenas quando necessário.

## Critério para iniciar a fase 2

Todos os itens abaixo devem estar verdadeiros:

- [ ] A ficha de parâmetros está preenchida, sem chave privada.
- [ ] O monitor confirmou o cadastro da chave pública do grupo na Matriz.
- [x] As duas VMs foram importadas e os adaptadores obedecem à topologia do enunciado.
- [x] O Cliente e o Gateway podem ser iniciados normalmente.
- [x] Uma ferramenta de captura está disponível e autorizada no host; o WireGuard será confirmado no Gateway ao iniciá-lo.
- [x] Os diretórios de saída já existem e podem receber as capturas e *prints*.

Somente então deve ser iniciada a configuração descrita na seção **2. Realização — configuração controlada** do [plano de trabalho](04-plano-de-trabalho.md).
