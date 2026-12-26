# Sahur War

*[Read in English](README.md)*

[![GML](https://img.shields.io/badge/linguagem-GML-71B417)](scripts/scAttack/scAttack.gml)
[![GameMaker](https://img.shields.io/badge/engine-GameMaker-000000?logo=gamemaker&logoColor=white)](https://gamemaker.io/)
[![Windows | Linux](https://img.shields.io/badge/plataforma-Windows%20%7C%20Linux-0078D6)](#como-começar)

**Sahur War é um jogo de plataforma 2D em arena estrelado por quarenta personagens do meme
"Italian brainrot".** Esqueletos, morcegos e ceifadores saem de portais enquanto você caça gemas.
Cada gema vale um ponto e transforma você num personagem aleatório diferente, com o próprio ataque,
do taco do Tung Tung Tung Sahur às bombas do Bombardiro Crocodilo. Encoste num inimigo ou caia na
lava e a partida acaba. O jogo é em inglês, e o menu troca para português.

Feito no GameMaker em 2025 por Augusto Mattei Grohmann e [João Gabriel Pereira](https://github.com/jGp34),
e apresentado no Portas Abertas 2025.

![Mapa 7: um míssil voa na direção dos esqueletos enquanto morcegos voam em volta e um carniçal anda pela plataforma de cima](docs/screenshot.png)

## Como jogar

### Controles

| Tecla | Ação |
|---|---|
| `A` `D` / `←` `→` | Andar |
| `Espaço` / `↑` | Pular |
| Clique esquerdo / `Z` | Atacar |
| `Esc` | Voltar ao menu |
| `F11` | Tela cheia |
| `Espaço`, na tela de fim de jogo | Jogar o mesmo mapa de novo |

O menu é usado com o mouse. Clique num mapa para jogá-lo, ou na linha do idioma para trocar entre
inglês e português.

### A arena

| Você vê | É |
|---|---|
| Gema | Um ponto. Encoste nela para virar um personagem aleatório diferente, e uma gema nova aparece em outro lugar. |
| Esqueleto | Anda pelas plataformas e dá meia-volta nas paredes. |
| Morcego | Voa pelo mapa, rebatendo nas paredes. Um morcego atordoado cai no chão até o atordoamento passar, e um congelado fica lá. |
| Ceifador | Um esqueleto maior e mais lento. |
| Portal | De onde vêm os inimigos. Os portais verdes mandam qualquer tipo, os vermelhos só os que andam, os azuis só morcegos. Eles começam com um inimigo a cada 4 segundos e aceleram até um por segundo. |
| Lava | Mata você. Também mata os inimigos que caem nela, mas cada um deles volta *enfurecido*: vermelho e duas vezes mais rápido. |

Cada personagem ataca do seu jeito, com o próprio tempo de recarga. A maioria dos ataques destrói
os inimigos que acerta, mas alguns os atordoam, congelam (um segundo golpe os despedaça),
envenenam, deixam lentos, fazem dançar no lugar ou encantam, para que se voltem contra os outros
inimigos. Há bombas, orbes em órbita, uma investida, um raio que vai até a parede mais próxima e um
tiro que teletransporta você para onde ele acertar.

O contador no canto superior esquerdo mostra as gemas desta partida. O *Recorde*, no canto superior
direito, é o mesmo para todos os mapas e fica guardado entre as sessões.

### Teclas de depuração

Duas ferramentas de teste ficaram no jogo:

| Tecla | Ação |
|---|---|
| `Enter` / `Backspace` | Trocar para o próximo personagem ou para o anterior |
| `1` | As gemas trocam o seu personagem (o jogo normal) |
| `2` | As gemas dão uma cópia nova do mesmo personagem |

## Como funciona

```mermaid
flowchart LR
    A[Menu] -- "clicar num mapa" --> B[Mapa]
    B -- "encostar numa gema" --> C[Novo personagem aleatório]
    C --> B
    B -- "inimigo ou lava" --> D[Fim de jogo]
    D -- "Espaço" --> B
    B -- "Esc" --> A
```

O jogo é feito de objetos do GameMaker. Cada personagem é filho de `oPlayer`, que cuida de andar,
pular e da gravidade com as funções de [scPlayer](scripts/scPlayer/scPlayer.gml). Cada filho
acrescenta o próprio tempo de recarga e chama o seu ataque de [scAttack](scripts/scAttack/scAttack.gml),
e cada ataque é um objeto próprio, que se move, colide e se destrói sozinho quando termina. Os inimigos funcionam do
mesmo jeito: `oEnemy` guarda os efeitos de status (atordoar, congelar, envenenar, encantar, dançar,
deixar lento), e o esqueleto, o morcego e o ceifador definem cada um o próprio movimento.

Trocar de personagem significa criar o personagem novo onde o antigo estava, copiar a direção para
onde ele olhava e empurrá-lo para fora de qualquer parede em que tenha caído, e depois destruir o
antigo. Isso acontece na colisão de `oPlayer` com a gema. `oGameController` conta as gemas e salva
um recorde novo, e [scSettings](scripts/scSettings/scSettings.gml) guarda o recorde e o idioma em
`settings.ini`, na pasta de saves do GameMaker para o jogo (no Linux, `~/.config/Sahur_War/`).

**Acrescentar um personagem** leva três passos: criar um filho de `oPlayer` cujo evento Step chama
uma função de ataque nova, escrever essa função em `scAttack` e acrescentar o objeto a
`global.character_list` no evento Create de `oGameController`.

## Como começar

### Requisitos

O **[GameMaker](https://gamemaker.io/)**, que é gratuito para uso não comercial e roda no Windows,
no macOS e no Ubuntu. O jogo foi feito com o GameMaker 2024.13 e também compila com o GameMaker
LTS 2026.1. Um GameMaker mais novo atualiza os arquivos do projeto ao abri-los.

### Rodar

Abra `Sahur War.yyp` no GameMaker e aperte **Run** (`F5`). Para gerar um executável do jogo, use **Build → Create Executable**.

Compilar para o Ubuntu precisa de alguns pacotes e ferramentas a mais, que o GameMaker lista no
seu [guia de configuração para o Ubuntu](https://github.com/YoYoGames/GameMaker-Bugs/wiki/Ubuntu-GMS2).

## Estrutura do projeto

```
Sahur War.yyp   o projeto do GameMaker
objects/        os personagens e os seus ataques, os inimigos, portais, gema, lava, menu e controlador do jogo
scripts/        código compartilhado: movimento, ataques, inimigos, fim de jogo, configurações e tradução, teclas de depuração
rooms/          o menu, os nove mapas e a tela de fim de jogo
sprites/        personagens, ataques, inimigos e arte dos mapas
sounds/         músicas, falas dos personagens e efeitos sonoros
fonts/          a fonte do HUD
options/        configurações de exportação para cada plataforma
docs/           a captura de tela acima
```

## Limitações

- **A imagem de fim de jogo fica em inglês.** O texto dela está pintado na imagem, então a opção
  em português traduz todo o resto.
- **O texto em português não tem acentos.** As fontes do jogo só têm as letras latinas básicas,
  então as letras acentuadas aparecem sem acento, como em *Idioma: Portugues*.
- **Os mapas ficam um pouco esticados.** A câmera mostra uma área de 1344×832 numa janela de
  1366×768.
- **Mais dez personagens foram começados mas ficaram de fora.** Zibralini, Brother, Rhino, Esok,
  Graipussi, Lololo, Ganganzeli, Orcalero, Eco e Salamino estão no projeto, mas não na lista de
  personagens em que você pode se transformar.

## Licença

O código é distribuído sob a [Licença MIT](LICENSE). A maior parte da arte, da música e dos
efeitos sonoros não é nossa. Eles vêm de outros autores e não estão cobertos por ela. Os
personagens e as suas falas vêm do meme de internet "Italian brainrot".
