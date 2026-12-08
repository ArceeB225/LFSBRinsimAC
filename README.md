# LFSBRinsimAC

Documentação do InSim do servidor **LFSBRASIL** do Live for Speed: tempos de volta com círculos InSim, cronômetro estilo F1, polícia e ladrão, guincho, ônibus com rotas e um painel de controle em janela própria, tudo num só programa.

Este repositório guarda só a documentação; o programa não está aqui.

- [Novidades](#novidades)
- [Visão geral](#visão-geral)
- [Tempos de volta e traçados](#tempos-de-volta-e-traçados)
- [Polícia e ladrão](#polícia-e-ladrão)
- [Guincho](#guincho)
- [Ônibus](#ônibus)
- [Tela do jogo](#tela-do-jogo)
- [Painel de controle](#painel-de-controle)
- [Lembretes no chat](#lembretes-no-chat)
- [Comandos do chat](#comandos-do-chat)
- [Configuração (configuracao.ini)](#configuração-configuracaoini)
- [Referência técnica](#referência-técnica)
- [Solução de problemas](#solução-de-problemas)

## Novidades

### Dezembro de 2026: melhorias na polícia

- **Balão da sirene.** Quem está perto de um policial com a sirene ligada vê um balão **SIRENE** em cima do carro dele; o balão cresce ao chegar perto e diminui até sumir com a distância. Liga pelo botão SIRENE ou por `!sirene` ([detalhes](#balão-da-sirene)).
- **Pedido de reforço.** `!reforco` avisa os outros policiais em serviço e mostra no topo da tela deles uma seta com a direção e a distância até quem pediu ([detalhes](#pedido-de-reforço)).
- **Novos ajustes** `sirene_*` e `reforco_*` na seção `[policia]`, editáveis também pela aba Configurações do painel.
- **Novos ClickIDs:** 53 (aviso de reforço), 54 (botão SIRENE) e 59 (balão da sirene).

### Correções da segunda revisão

- Trocar o nome no jogo (por exemplo, pôr a tag `^3[BUS]`) agora é reconhecido na hora, sem precisar sair e entrar de novo.
- Na troca de piloto no mesmo carro, o nome do novo piloto e o cargo de policial são reavaliados; uma rota de ônibus em andamento é cancelada se o novo piloto não for motorista.
- A viagem de ônibus não trava mais quando um ponto está colado na rodoviária ou em outro ponto.
- O menu da rodoviária não deixa mais botões velhos na tela depois que as rotas mudam.
- O guincho volta ao ritmo normal de posições quando o carro guinchado sai da pista.

### Antes disso

Painel de controle em janela própria, ranking de fugas (`!fugas`), lembretes automáticos no chat, traçados com nome, sistema de ônibus com rotas, editor de tela com largura e altura, renomeação para LFSBRinsimAC e a primeira revisão geral de bugs.

## Visão geral

O LFSBRinsimAC conecta como host no InSim do servidor hospedado e roda tudo num só programa, com um painel de controle em janela própria.

| Função | O que faz |
| --- | --- |
| Tempos de volta | Cronometra traçados feitos com círculos InSim (0 a 10), guarda o recorde por carro (inclusive mods) e anuncia recordes no chat |
| Cronômetro estilo F1 | Tempo correndo, setores coloridos (roxo, verde, amarelo) e diferença para o recorde |
| Polícia e ladrão | Policiais com sirene, painel de perseguição, balão de aviso, balão da sirene, pedido de reforço e ranking de fugas |
| Guincho | O policial engata um carro parado com `!g` e leva atrás do dele |
| Ônibus | Rodoviária, rotas com pontos, embarque e desembarque de passageiros e ranking de motoristas |
| Tela do jogo | Nome do servidor, data e hora e textos extras, com editor de posição e tamanho |
| Painel de controle | Janela estilo Frutiger Aero com jogadores, polícia, ônibus, traçados, recordes, console e configurações |
| Lembretes | Mensagens automáticas no chat sobre `!tempo`, `!fugas` e `!bus` |

### Arquivos

| Arquivo | Para que serve |
| --- | --- |
| `LFSBRinsimAC.py` | O programa inteiro (inclui o painel) |
| `Gerar exe.bat` | Gera o `LFSBRinsimAC.exe` com PyInstaller e pywebview (precisa de Python e internet só nessa hora) |
| `LFSBRinsimAC.ico` | Ícone do .exe |
| `Iniciar LFSBRinsimAC.bat` | Roda direto pelo Python, sem gerar o .exe |
| `configuracao.ini` | Todas as opções. Criado na primeira vez que o programa abre. Tem a senha de admin: não compartilhe |
| `tempos_lfs.json` | Recordes, traçados, rotas, policiais, motoristas e rankings. Criado sozinho |

### Instalação

1. Coloque `LFSBRinsimAC.py`, `Gerar exe.bat` e `LFSBRinsimAC.ico` numa pasta.
2. Rode `Gerar exe.bat`. No fim aparece o `LFSBRinsimAC.exe` na mesma pasta.
3. Abra o `LFSBRinsimAC.exe`. Na primeira vez ele cria o `configuracao.ini`; preencha IP, porta InSim e senha de admin na aba **Configurações** (seção Conexão) e reabra.
4. Na hospedagem do servidor, libere o seu IP no **Access control** do InSim.
5. Deixe `configuracao.ini` e `tempos_lfs.json` sempre junto do .exe.

Fechar a janela desliga o programa (tira os botões da tela de todos e salva). Minimizar deixa rodando. Abrir o .exe de novo com ele já rodando só mostra a janela do que está ligado.

## Tempos de volta e traçados

Um traçado é um layout do LFS com círculos InSim numerados de 0 a 10: o tempo começa ao sair do 0 e fecha ao entrar no 10. Cada layout (pista + nome do layout) é um traçado com recordes próprios.

### Círculos do traçado

| Círculo | Papel |
| --- | --- |
| 0 | Largada: o tempo começa quando o carro sai dele |
| 1 a 9 | Pontos do caminho, na ordem. Não precisa usar todos (ex.: 1, 2, 4, 6) |
| 10 | Chegada: o tempo fecha quando o carro entra nele |
| 11 a 18 | Ignorados (aparecem como "ignorados" no `!tracado`) |
| 19 a 70 | Reservados para o ônibus (não contam no tempo) |

- **Ponto a ponto**: com o 10 no layout, a volta vai do 0 até o 10.
- **Circuito**: sem o 10 no layout, a volta fecha ao passar de novo pelo 0.
- **Volta inválida**: pular um ponto do caminho invalida a volta (o cronômetro mostra INVÁLIDA e qual círculo faltou).
- Voltas mais rápidas que 5 s (`tempo_minimo_s`) são ignoradas; carros da IA não entram nos recordes (`contar_ia`).
- Versões antigas usavam a chegada no 179. Ao abrir, o programa troca sozinho `circulo_chegada = 179` para 10.

### Setores

O tempo é dividido em setores pelos pontos do caminho. Sem nada definido, o programa divide os pontos em 3 partes. Um admin pode escolher os círculos que fecham setores com `!setores 2 5` (até 8 setores) e voltar ao automático com `!setores auto`.

### Cronômetro estilo F1

Aparece na tela de quem está fazendo a volta. Mostra o tempo correndo, o recorde do carro e de quem é, e uma barra por setor:

- **Roxo**: melhor setor de todos com aquele carro.
- **Verde**: melhor setor pessoal.
- **Amarelo**: mais lento que os dois.

Ao fechar cada setor aparece a diferença para o recorde (verde se está à frente, vermelho se atrás). Na chegada o resultado fica 8 s na tela (`crono_segundos_fim`). Cada piloto liga e desliga o seu com `!cronometro`.

### Recordes

- Guardados por traçado e por carro, inclusive mods (o nome do mod é buscado no site do LFS).
- Recorde novo é anunciado para todos; melhor tempo pessoal e tempo de cada volta vão só para o piloto.
- `!tempo` mostra o recorde de cada carro; `!tempo XFG` mostra o top 10 daquele carro (vale nome de mod).
- Admin: `!zerar XFG` apaga os tempos de um carro neste traçado; `!zerar tudo` apaga todos.

### Nome dos traçados

Cada traçado pode ter um nome com cores do LFS (ex.: `^3Subida ^7da Serra`), dado pela aba **Traçados** do painel ou por um admin com `!nomear Nome da pista`. Sem nome, aparece `PISTA / layout`. O nome aparece no `!tempo`, no `!tracado`, no top 10 e no painel.

## Polícia e ladrão

O policial entra em serviço sozinho ao entrar na pista, ganha a sirene do LFS e persegue jogadores próximos; o suspeito escapa se ficar a mais de 300 m por 5 s.

### Quem é policial

| Configuração | Resultado |
| --- | --- |
| Só licenças (`policiais` ou `!pm add`) | Essas licenças são policiais com qualquer carro |
| Só carros (`carros_policia`) | Quem entra com um desses carros é policial |
| Licenças e carros | Precisa estar na lista e num carro de polícia |

Admins cadastram com `!pm add licença` e removem com `!pm del licença`; `!pm lista` mostra os cadastrados. Também dá pela aba Polícia ou pela aba Jogadores do painel. Em serviço, o programa libera a sirene do policial no servidor (`/cansiren`).

### Perseguição

1. O policial abre o painel com `!pp` (ou pelo botão POLÍCIA na tela). Aparecem os jogadores até 200 m (`raio_lista_m`), do mais perto ao mais longe.
2. Clicar num nome (ou digitar `!pp nome`) começa a perseguição. O chat de todos avisa (`aviso_chat_todos`).
3. O suspeito vê um balão de aviso em cima do policial na tela. Ele cresce conforme o policial chega perto (altura 4 a 12) e some acima de 30 m (`aviso_some_m`).
4. O policial vê o HUD da sirene piscando no alto da tela.
5. A perseguição termina de um destes jeitos:

| Fim | Como acontece | Conta no ranking |
| --- | --- | --- |
| Fuga | O suspeito fica a mais de 300 m por 5 s (`distancia_fuga_m`, `tempo_fuga_s`) | Sim, como fuga |
| Prisão | O policial digita `!preso` ou clica em PRESO | Sim, como prisão |
| Encerrada | O policial digita `!encerrar` ou um admin encerra no painel | Não |
| Sem polícia | O suspeito ou todos os policiais saem da pista | Não |

Vale mais de um policial atrás do mesmo suspeito. Carros da IA só podem ser perseguidos com `perseguir_ia = sim` (útil para testar no single player).

### Balão da sirene

Quando o policial liga a sirene, quem estiver perto vê um balão **SIRENE** em cima do carro dele, como o do aviso de perseguição. Quanto mais perto, maior o balão (altura 3 a 14); quanto mais longe, menor, até sumir acima de 120 m.

| Ajuste | Padrão | O que faz |
| --- | --- | --- |
| `sirene_balao` | sim | Liga o balão da sirene |
| `sirene_alcance_m` | 120 | Distância máxima em que o balão aparece |
| `sirene_perto_m` | 10 | A essa distância ou menos o balão fica no tamanho máximo |
| `sirene_tamanho_min` / `sirene_tamanho_max` | 3 / 14 | Altura do balão longe e perto |
| `sirene_auto_perseguicao` | nao | Liga a sirene sozinha quando o policial inicia uma perseguição |

**Como o policial liga a sirene:** pelo botão **SIRENE** ao lado da aba POLÍCIA (fica verde com ON) ou digitando `!sirene` (`!sirene on` e `!sirene off` também valem).

> **Limite do LFS:** o InSim não informa quando a sirene de *outro* carro está ligada. A InSim só consegue configurar a sirene do carro local. Por isso o balão liga pelo botão ou pelo `!sirene`, e não pela tecla da sirene do jogo. O som e as luzes do LFS continuam pela tecla normal.

Quem está na perseguição vê o HUD da sirene piscando em vez do balão, e quem já está vendo o balão de perseguição não recebe o da sirene por cima. A sirene desliga sozinha quando o policial sai de serviço ou da pista.

### Pedido de reforço

O policial digita `!reforco` (ou `!rf`, `!apoio`) para chamar os colegas em serviço:

1. Os outros policiais recebem uma mensagem *"REFORÇO! Fulano pede apoio"* (com o nome do suspeito, se ele estiver perseguindo).
2. No topo da tela de cada um aparece uma seta com a direção e a distância até quem pediu. A seta é relativa à frente do carro, em 8 direções, e atualiza o tempo todo.
3. Quem pediu vê *"REFORÇO PEDIDO"* com a contagem regressiva.
4. O pedido termina quando um policial chega a 40 m (aparece *"Reforço chegou: Fulano"*), quando o tempo acaba, quando o policial cancela com `!reforco off` ou quando ele sai de serviço ou da pista. Os outros recebem o aviso de que acabou.

Não vale sem outro policial em serviço, e há uma espera entre dois pedidos do mesmo policial.

| Ajuste | Padrão | O que faz |
| --- | --- | --- |
| `reforco` | sim | Liga o pedido de reforço |
| `reforco_duracao_s` | 45 | Tempo que o pedido fica ativo |
| `reforco_espera_s` | 20 | Espera entre dois pedidos do mesmo policial |
| `reforco_chegada_m` | 40 | Distância em que o reforço conta como chegado |

### Ranking de fugas

Cada fuga e cada prisão ficam salvas pela licença do piloto, e a mensagem da fuga mostra a conta: *"Fulano fugiu da polícia! (3ª fuga)"*.

- `!fugas` mostra o top 10 na tela (fugas / presos).
- `!fugas nome` mostra no chat os números de um piloto e a posição dele.
- Admin: `!fugas zerar` apaga tudo; `!fugas zerar nome` apaga só um piloto. Também dá pela aba Polícia do painel.

## Guincho

O próprio policial em serviço guincha: com `!g` perto de um carro parado, esse carro passa a ser puxado 8 m atrás do dele até ser solto.

1. O policial chega a até 20 m (`guincho_raio_m`) de um carro parado (até 5 km/h, `guincho_vel_max_kmh`), por exemplo capotado.
2. Digita `!g` (pega o carro parado mais perto) ou `!g nome` (um carro específico). Também funciona o botão GUINCHAR na tela.
3. O carro guinchado é reposicionado 15 vezes por segundo atrás do policial (`guincho_atualizacoes`), e quem está sendo levado vê o aviso *GUINCHADO por Fulano*.
4. No lugar seguro, o policial digita `!g` de novo, `!soltar` ou clica em SOLTAR. Com `guincho_conserta = sim`, o carro é consertado ao ser solto.

Enquanto alguém guincha, o programa pede as posições dos carros a cada 100 ms (`guincho_mci_ms`) para o reboque ficar suave; depois volta ao ritmo normal. Um admin também pode soltar um guincho pela aba Polícia do painel. Se o policial sair de serviço ou da pista, o carro é solto.

## Ônibus

O motorista para na rodoviária (círculos 19 e 20), escolhe uma rota, espera 1 minuto de embarque, segue a bússola de ponto em ponto (círculos 21 a 70) e volta à rodoviária para os últimos passageiros descerem.

```mermaid
flowchart LR
    A["Entra na rodoviária<br/>(círculo 19 ou 20)"] --> B[Escolhe a rota]
    B --> C["Embarque · 60 s<br/>(só com o ônibus parado)"]
    C --> D[Segue a bússola]
    D --> E["Passageiros descem<br/>(10 s em cada ponto)"]
    E --> F{Mais pontos?}
    F -- sim --> D
    F -- não --> G[Volta à rodoviária]
    G --> H["Rota concluída<br/>(últimos descem · 15 s)"]
```

### Círculos do ônibus

| Círculo | Papel |
| --- | --- |
| 19 e 20 | Rodoviária (as duas plataformas valem para embarque e para a volta) |
| 21 a 70 | Pontos de ônibus, um número por ponto |

O programa percebe a entrada no círculo pelo aviso do LFS e também pela posição do carro, então o menu abre mesmo se o aviso não chegar.

### Quem é motorista

- **Pelo nome**: `^3[BUS]` no nome, com a tag em amarelo (`onibus_tag`, `onibus_tag_amarela`).
- **Pelo login**: licença cadastrada por um admin com `!bus add login` (ou pela aba Ônibus), mesmo sem a tag. `!bus del login` remove; `!bus lista` mostra.
- **Veículos de ônibus**: com a lista `onibus_carros` preenchida (código como UF1, ID do mod ou nome do mod), só quem está num desses carros faz rotas. Vazia = qualquer carro.
- **Veículo basta**: com `onibus_carro_basta = sim`, estar num veículo de ônibus já faz a pessoa motorista, sem tag nem login.

Quem entra na rodoviária sem ser motorista recebe no chat como virar um, e a aba Console mostra o motivo (por exemplo, *"a tag [BUS] está em branco"* ou *"o carro XRT não é ônibus"*).

### Montar as rotas

1. No editor de layout do LFS, coloque o círculo 19 (e/ou 20) na rodoviária e um círculo de 21 a 70 em cada ponto.
2. No painel, aba **Ônibus**, escreva o nome de cada ponto (ex.: Praça Central, Hospital).
3. Clique em **+ Nova rota**, dê um nome (aceita cores, ex.: `^3Centro`) e clique nos pontos na ordem do caminho. A rota sempre começa e termina na rodoviária.
4. São até 8 rotas por layout, com até 30 paradas cada. Cada layout tem as suas.

### Durante a viagem

- **Painel da rota** (à esquerda): nome da rota, próximo ponto, passageiros a bordo e o botão Cancelar rota.
- **Barra no centro**: aparece no embarque (60 s), em cada ponto (10 s) e na volta (15 s). Só avança com o ônibus parado (até 3 km/h) dentro do círculo; se ele andar ou sair, a barra pede para parar ou voltar.
- **Bússola fixa**: um quadro 3×3 parado num lugar da tela. A casa da direção acende com a seta (↑ ↗ → ↘ ↓ ↙ ← ↖), o meio mostra os metros e embaixo vem o nome do próximo ponto.
- **Passageiros**: 15 a 40 por viagem (`onibus_passageiros_min` e `_max`), distribuídos entre os pontos e a rodoviária.

Ao concluir, o chat de todos anuncia a rota, os passageiros, o tempo e o número da viagem do motorista. A rota é cancelada se o motorista sair da pista, usar Cancelar rota, digitar `!bus cancelar` ou um admin cancelar no painel.

### Ranking de motoristas

`!bus` mostra o top 10 (viagens / passageiros). `!bus rotas` lista as rotas do layout e `!bus menu` abre o menu de rotas de onde o motorista estiver. O ranking também aparece e pode ser zerado na aba Ônibus.

## Tela do jogo

Tudo o que o programa desenha na tela tem posição e tamanho ajustáveis na aba **Tela do jogo** do painel, e a mudança aparece no LFS em menos de 1 segundo.

### Sempre na tela de todos

- **Nome do servidor**: `^2LFS^3BRASIL` no canto superior direito (`hud_nome`, aceita cores).
- **Data e hora**: no canto superior esquerdo, no fuso de Brasília (`hud_fuso = -3`, formato `hud_data_formato`).
- **Textos extras**: até 20 textos fixos (regras, link do Discord...), criados no editor com **+ Novo texto**.

### Elementos que o editor ajusta

| Elemento | Quando aparece | Tamanho padrão (largura × altura) |
| --- | --- | --- |
| Nome do servidor | Sempre | até a borda × 6 |
| Data e hora | Sempre | 40 × 5 |
| Cronômetro | Durante a volta | 58 × 17 |
| Painel da polícia (com o botão SIRENE) | Policial em serviço | 48 × 40 |
| Botão do guincho | Policial perto de um carro parado ou guinchando | 48 × 13 |
| Aviso GUINCHADO | Para quem está sendo guinchado | 90 × 6 |
| Tabela do `!tempo`, `!fugas`, `!bus` | Depois do comando, por 20 s | 96 × 60 |
| Balão de perseguição | Para quem está perto da perseguição | automático (muda com a distância) |
| Balão da sirene | Para quem está perto de um policial com a sirene ligada | automático (muda com a distância) |
| Aviso de reforço | Para os policiais em serviço, enquanto há pedido ativo | 80 × 5 |
| Painel do ônibus | Durante a rota | 56 × 21 |
| Barra do ônibus | Embarque e desembarque | 100 × 8 |
| Seta do ônibus (bússola) | A caminho do ponto | 40 × 25 |
| Menu da rodoviária | Motorista na rodoviária | 80 × 50 |

A tela do LFS vale 200 × 200 nesse sistema de medida: x = 0 é a esquerda, y = 0 é o alto.

### Como usar o editor

1. Clique num elemento na tela ou na lista Elementos.
2. Arraste para mover. Arraste a alça amarela do canto para mudar o tamanho, ou digite X, Y, Alt. e Larg.
3. O elemento inteiro estica junto no jogo, com os botões e textos de dentro.
4. Para posicionar com precisão, use **Fundo: print do jogo** e abra uma captura do LFS atrás do editor.
5. **Prévia no jogo** mostra caixas de todos os elementos só na tela dos admins, para ajustar vendo no LFS. Desligue depois.

## Painel de controle

O painel abre numa janela própria quando o `LFSBRinsimAC.exe` liga, no estilo Frutiger Aero (vidro, bolhas, botões azul-água e verdes), e conversa direto com a InSim: o que se muda nele vale no jogo na hora.

| Aba | O que tem |
| --- | --- |
| Início | Pilotos online, perseguições agora, recordes salvos, traçado atual, dados da conexão, mensagem para todos e as últimas linhas do console |
| Jogadores | Nome com cores, licença, carro, km/h e situação (admin, polícia, perseguido, guinchado, IA). Botões: tornar ou tirar da polícia, espectador e kick (pede confirmação) |
| Polícia | Perseguições com Encerrar, policiais em serviço, guinchos com Soltar, ranking de fugas e cadastro de policiais |
| Ônibus | Rodoviária e pontos do layout (com os nomes), rotas (criar, editar, apagar), veículos de ônibus, motoristas cadastrados, ônibus rodando agora e ranking de motoristas |
| Traçados | Nome do traçado atual, os círculos 0 a 10 presentes no layout e todos os traçados salvos, com Renomear, Recordes e Apagar |
| Recordes | Tempos por carro do traçado escolhido, com setores e data. Apaga um tempo, um carro ou o traçado todo |
| Tela do jogo | Editor de posição e tamanho de tudo o que aparece no LFS, textos extras e prévia no jogo |
| Console | Tudo o que o programa registra, mais um campo para mandar mensagem para todos ou comando do servidor (`/restart`, `/track`, `/axload`...). Botão Desligar |
| Configurações | Todas as opções do `configuracao.ini`, com chaves liga/desliga. Vale na hora, menos conexão e painel, que valem ao reabrir |

### Segurança e acesso

- O painel só abre no próprio PC (`http://127.0.0.1:8765`), e outros sites não conseguem mandar comandos por ele.
- A senha de admin nunca aparece no painel; campos de senha em branco mantêm a senha atual.
- Para abrir pelo celular ou outro PC da mesma rede: `painel_rede = sim` e uma `painel_senha`. O console mostra o endereço da rede.
- Com `painel_janela = nao`, o painel abre no navegador em vez da janela própria.

## Lembretes no chat

Três lembretes saem sozinhos no chat de todos, cada um a cada 3 minutos e com 1 minuto de distância entre eles: depois que o programa liga, o do `!tempo` sai aos 3 min, o do `!fugas` aos 4 e o do `!bus` aos 5.

| Lembrete | Texto padrão | Opções (seção) |
| --- | --- | --- |
| `!tempo` | Use !tempo para ver os recordes desta pista | `anuncio_tempo`, `anuncio_tempo_min`, `anuncio_tempo_texto` (Traçado) |
| `!fugas` | Use !fugas para ver o top 10 fugas | `anuncio_fugas`, `anuncio_fugas_min`, `anuncio_fugas_texto` (Polícia) |
| `!bus` | Use !bus para ver o top 10 motoristas de ônibus | `anuncio_bus`, `anuncio_bus_min`, `anuncio_bus_texto` (Ônibus) |

Os lembretes saem sem bipe e sem prefixo, não aparecem com o servidor vazio e não saem quando a função deles (polícia ou ônibus) está desligada.

## Comandos do chat

Todos os comandos começam com `!` no chat; trocar o `!` por `/i` faz o comando não aparecer para os outros (ex.: `/i tempo`).

| Comando | Quem usa | O que faz |
| --- | --- | --- |
| `!tempo` | Todos | Recorde de cada carro neste traçado (tabela na tela) |
| `!tempo XFG` | Todos | Top 10 com aquele carro (vale nome de mod) |
| `!tempo ajuda` | Todos | Lista os comandos no chat |
| `!tracado` | Todos | Círculos encontrados no layout e os setores |
| `!setores` | Todos | Mostra os setores |
| `!cronometro` | Todos | Liga ou desliga o próprio cronômetro |
| `!fugas` | Todos | Top 10 de fugas da polícia |
| `!fugas nome` | Todos | Fugas, prisões e posição de um piloto |
| `!bus` | Todos | Top 10 motoristas de ônibus |
| `!bus rotas` | Todos | Rotas do layout com as paradas |
| `!pm lista` | Todos | Policiais cadastrados |
| `!bus lista` | Todos | Motoristas cadastrados pelo login |
| `!pp` | Policial | Abre e fecha o painel de perseguição |
| `!pp nome` | Policial | Persegue direto o jogador próximo com esse nome |
| `!encerrar` | Policial | Encerra a perseguição |
| `!preso` | Policial | Prende o suspeito |
| `!sirene` | Policial | Liga ou desliga o balão da sirene (`!sirene on` / `!sirene off`) |
| `!reforco` | Policial | Pede reforço aos outros policiais (`!rf`, `!apoio`) |
| `!reforco off` | Policial | Cancela o pedido de reforço |
| `!g` | Policial | Guincha o carro parado mais perto, ou solta se já estiver guinchando |
| `!g nome` | Policial | Guincha aquele carro |
| `!soltar` | Policial | Solta o carro guinchado |
| `!bus menu` | Motorista | Abre o menu de rotas |
| `!bus cancelar` | Motorista | Cancela a rota em andamento |
| `!nomear Nome` | Admin | Dá nome ao traçado atual |
| `!setores 2 5` | Admin | Define os círculos que fecham setores |
| `!setores auto` | Admin | Volta aos setores automáticos |
| `!zerar XFG` | Admin | Apaga os tempos de um carro neste traçado |
| `!zerar tudo` | Admin | Apaga todos os tempos deste traçado |
| `!pm add` / `del licença` | Admin | Cadastra ou remove policial |
| `!fugas zerar [nome]` | Admin | Zera o ranking de fugas, ou só de um piloto |
| `!bus add` / `del login` | Admin | Cadastra ou remove motorista |

## Configuração (configuracao.ini)

Todas as opções ficam no `configuracao.ini`, ao lado do .exe, e podem ser mudadas pela aba **Configurações** do painel ou no Bloco de Notas. Ao salvar, o programa aplica sozinho em menos de 1 segundo; só conexão e painel valem ao reabrir.

- Sim/não: `sim` ou `nao`. Listas: separadas por vírgula, sem aspas (ex.: `fulano, ciclano`). Textos aceitam as cores do LFS.
- Posições e tamanhos na tela vão de 0 a 200.

| Seção | Principais opções (padrão) |
| --- | --- |
| `[conexao]` | `host`, `porta` (porta InSim do servidor, não a do jogo), `senha_admin` |
| `[tracado]` | `circulo_largada` (0), `circulo_chegada` (10), `tempo_minimo_s` (5), `contar_ia` (nao), `avisar_voltas` (sim), `prefixo_tempos` (`^7[Tempos]`), `buscar_nomes_mods` (sim), `anuncio_tempo*` |
| `[cronometro]` | `cronometro` (sim), `crono_x` / `crono_y` (71, 12), `crono_largura` / `crono_altura` (58, 17), `crono_atualizacoes` (10 por s), `crono_segundos_fim` (8) |
| `[policia]` | `policia` (sim), `policiais`, `carros_policia`, `raio_lista_m` (200), `distancia_fuga_m` (300), `tempo_fuga_s` (5), `aviso_some_m` (30), `aviso_tamanho_min` / `max` (4, 12), `aviso_fov` (90), `aviso_chat_todos`, `sirene_balao` (sim), `sirene_alcance_m` (120), `sirene_perto_m` (10), `sirene_tamanho_min` / `max` (3, 14), `sirene_auto_perseguicao` (nao), `reforco` (sim), `reforco_duracao_s` (45), `reforco_espera_s` (20), `reforco_chegada_m` (40), `perseguir_ia` (nao), `prefixo_policia` (`^4[POLÍCIA]`), `painel_x` / `y` / `largura` / `altura`, `mci_intervalo_ms` (500), `anuncio_fugas*` |
| `[guincho]` | `guincho` (sim), `guincho_raio_m` (20), `guincho_vel_max_kmh` (5), `guincho_atras_m` (8), `guincho_conserta` (nao), `guincho_atualizacoes` (15), `guincho_mci_ms` (100), `prefixo_guincho`, posições e tamanhos do botão e do aviso GUINCHADO |
| `[onibus]` | `onibus` (sim), `onibus_tag` (`[BUS]`), `onibus_tag_amarela` (sim), `onibus_carros`, `onibus_carro_basta` (nao), `onibus_rodoviaria_1` / `_2` (19, 20), `onibus_ponto_de` / `_ate` (21, 70), `onibus_embarque_s` (60), `onibus_parada_s` (10), `onibus_desembarque_s` (15), `onibus_passageiros_min` / `max` (15, 40), `onibus_parado_kmh` (3), posições e tamanhos do painel, barra, seta e menu, `anuncio_bus*` |
| `[tela]` | `hud_nome` (`^2LFS^3BRASIL`), `hud_nome_x` / `y` / `tamanho` / `largura`, `hud_data` (sim), `hud_data_x` / `y` / `tamanho` / `largura`, `hud_data_formato` (`%d/%m/%Y %H:%M`), `hud_fuso` (-3) |
| `[editor]` | `previa_no_jogo` (nao) |
| `[tabela]` | `tabela_segundos` (20), `tabela_linhas` (20, no máximo 31), `tabela_x` / `y` (55, 35), `tabela_largura` / `altura` (96, 60) |
| `[painel]` | `painel_web` (sim), `painel_porta` (8765), `painel_abrir` (sim), `painel_janela` (sim), `painel_rede` (nao), `painel_senha` |
| `[textos]` | `texto1` a `texto20` = `x; y; altura; largura; texto` (feitos pelo editor da tela) |

O asterisco (`anuncio_tempo*`) indica as três opções de cada lembrete: ligar, minutos e texto.

## Referência técnica

O programa é um único arquivo Python (`LFSBRinsimAC.py`, só biblioteca padrão, mais pywebview no .exe) que fala InSim versão 9 com o servidor e serve o painel em `http://127.0.0.1:8765`.

### Como roda

- **Laço principal**: recebe os pacotes do LFS e, no mesmo fio, atualiza o cronômetro (10 vezes por s), o guincho (15 vezes por s), a polícia e o ônibus (4 vezes por s) e as tarefas de fundo (2 vezes por s: estado do painel, lembretes, releitura do ini, textos da tela).
- **Painel**: um servidor web em outro fio só lê o retrato do estado e põe as ações numa fila, que o laço principal executa. Nada mexe na InSim fora do laço.
- **Proteção**: cada parte roda protegida; um erro aparece no Console (no máximo uma vez por minuto por erro) e o resto segue. Se a conexão cai, reconecta a cada 3 s.
- **Nomes dos mods**: buscados no site do LFS num fio separado e guardados no JSON.

### Mapa dos círculos InSim

| Círculos | Uso |
| --- | --- |
| 0 | Largada do traçado |
| 1 a 9 | Pontos do traçado |
| 10 | Chegada do traçado |
| 11 a 18 | Livres (ignorados) |
| 19 e 20 | Rodoviária |
| 21 a 70 | Pontos de ônibus |
| 71 a 255 | Livres (ignorados) |

### Mapa dos botões (ClickID)

| ClickID | Elemento |
| --- | --- |
| 10 a 30 | Cronômetro |
| 31 a 39 | Bússola do ônibus (3×3) |
| 40 a 52 | Painel da polícia (aba, lista, Fechar, Preso, Encerrar) |
| 53 | Aviso de reforço |
| 54 | Botão SIRENE |
| 55 a 58 | HUD da sirene |
| 59 | Balão da sirene |
| 60 | Balão de perseguição |
| 61 a 70 | Menu da rodoviária |
| 71 e 72 | Botão do guincho |
| 85 | Aviso GUINCHADO |
| 90 e 91 | Nome do servidor e data/hora |
| 100 a 199 | Tabela do `!tempo`, `!fugas` e `!bus` |
| 200 a 219 | Textos extras |
| 220 a 228 | Painel, barra e texto da seta do ônibus |
| 230 a 239 | Prévia no jogo (só admins) |

### Dados salvos (tempos_lfs.json)

| Chave | Conteúdo |
| --- | --- |
| `tracados` | Por traçado (`PISTA\|layout`): nome, recordes por carro e piloto (tempo, setores, parciais, data), setores definidos, rotas de ônibus e nomes dos pontos |
| `policiais` | Licenças cadastradas com `!pm add` |
| `motoristas` | Logins cadastrados com `!bus add` |
| `fugas` | Por licença: nome, fugas, presos, data |
| `onibus` | Por licença: nome, viagens, passageiros, data |
| `mods` | ID do mod e nome |

O arquivo é gravado de forma atômica (num .tmp e depois trocado). Se o Windows travar o arquivo, o programa avisa e tenta de novo em seguida. O nome `tempos_lfs.json` ficou igual ao das versões anteriores para manter os recordes.

### Pacotes InSim usados

- **Conexão**: ISI (como host, com a senha de admin), VER, STA, ISM, TINY e SMALL (NLI para mudar o ritmo das posições).
- **Jogadores**: NCN, CNL, NPL, PLL, PLP, TOC, CPR (troca de nome), MCI (posição, velocidade e direção).
- **Layout**: AXI, AXM e UCO (entrada e saída dos círculos).
- **Chat e comandos**: MSO, III, MTC, MSL, MST (comandos do servidor como `/cansiren`, `/kick`, `/spec`).
- **Tela**: BTN, BTC, BFN.
- **Guincho**: JRR (reposiciona o carro guinchado).

## Solução de problemas

Quase todo problema aparece com o motivo na aba **Console** do painel; comece por lá.

| Problema | O que fazer |
| --- | --- |
| Não conecta no servidor | Confira host e porta InSim (não a porta do jogo). Libere no Access control da hospedagem o IPv4 que o Console mostra |
| Conecta e cai logo em seguida | A `senha_admin` está errada |
| Aparece "você está como convidado" | O programa não está como host: use o IP, a porta e a senha de admin do servidor |
| O tempo não conta | O layout precisa do círculo 0. Digite `!tracado` para ver o que foi encontrado |
| Volta inválida | O piloto pulou um ponto do caminho (1 a 9); o cronômetro mostra qual faltou |
| Recordes antigos não batem com o traçado novo | Se a chegada mudou (179 para 10), zere os tempos desse traçado com `!zerar tudo` ou pela aba Recordes |
| Policial sem sirene | Confira se a licença está cadastrada e, com `carros_policia` preenchido, se está num carro de polícia |
| Balão fora do lugar do policial | Ajuste `aviso_fov` até o balão ficar em cima do carro |
| O balão da sirene não aparece | O policial precisa ligar a sirene pelo botão SIRENE ou por `!sirene`: o LFS não avisa a InSim quando a tecla da sirene é usada |
| `!reforco` diz que não há outro policial | O pedido só vale com pelo menos mais um policial em serviço |
| Menu do ônibus não abre | Veja no Console a linha "entrou na rodoviária" e o motivo. Sem essa linha, confira na aba Ônibus se o círculo 19 aparece com ✓ |
| Ponto da rota "falta no layout" | O círculo daquele ponto não está no layout carregado: coloque o círculo ou edite a rota |
| Setas da bússola com caractere estranho | As diagonais usam outra página de letras do LFS; a casa acesa ainda mostra a direção |
| A janela do painel não abre | O programa tenta o Edge em modo janela e depois o navegador. Abra `http://127.0.0.1:8765` à mão |
| "Porta do painel em uso" | Outro programa usa a 8765: mude `painel_porta` |
| "Não consegui salvar" no Console | O `tempos_lfs.json` está travado (antivírus, OneDrive); o programa tenta de novo sozinho. Tire a pasta da sincronização se repetir |
| `Gerar exe.bat` dá erro | Instale o Python (marcando Add to PATH) e rode com internet |
