# LPFR TMA

Mais uma posição em Faro: LPFR_TMA, 119.130.

[English](README.md) · **Português** · [Descarregar](download) · [Manual em PDF](manual/LPFR-TMA-Manual-PT.pdf)

![LPFR TMA](images/lpfr-tma.png)

## Instalar e usar, em resumo

1. Fecha o EuroScope.
2. Abre [`LPFR-TMA-Setup.exe`](download/LPFR-TMA-Setup.exe?raw=true) e escolhe a pasta do EuroScope. O pacote LPPC oficial já tem de lá estar.
3. Sem instalador: dá dois cliques em **LPFR_TMA.bat** e aceita o aviso do Windows.
4. Em **CONNECT**, escolhe **LPFR_TMA** na lista **Callsign**.

## Introdução

### O que é

O **LPFR TMA** junta ao teu pacote LPPC a posição **LPFR_TMA** (Faro TMA, 119.130), que fica com o TMA de Faro do FL110 ao FL240. Com ela ligada, **LPFR_APP** fica até ao FL100.

### Para que serve

- Dividir a aproximação de Faro por dois controladores em dias de muito tráfego.
- Passar os voos de um para o outro no EuroScope, como entre dois setores.

### O que é preciso

- O EuroScope 3.2 (Windows) com o pacote da tua vACC a funcionar.

## Instalar

### O que há para descarregar

Está tudo na página do projeto, na pasta [`download`](download). Escolhe **um** destes ficheiros:

| Ficheiro | Para que serve |
|---|---|
| [`LPFR-TMA-Setup.exe`](download/LPFR-TMA-Setup.exe?raw=true) | Instalador. É a maneira mais fácil. |
| [`LPFR-TMA.zip`](download/LPFR-TMA.zip?raw=true) | Tudo numa pasta, com este manual e as licenças. |
| [`LPFR_TMA.bat`](download/LPFR_TMA.bat?raw=true) | Dois cliques e a posição fica instalada. Procura sozinho a pasta do EuroScope. |
| [`LPFR-TMA.exe`](download/LPFR-TMA.exe?raw=true) | O mesmo, num programa com botões. |

### Passo a passo

1. Fecha o EuroScope.
2. Abre **LPFR-TMA-Setup.exe** e escolhe a pasta do EuroScope. O pacote LPPC oficial já tem de lá estar.
3. Sem instalador: dá dois cliques em **LPFR_TMA.bat** e aceita o aviso do Windows.
4. Quando a vACC mandar um setor novo, faz isto outra vez.

### Tirar

Volta a dar dois cliques em **LPFR_TMA.bat** e responde **Sim**: os ficheiros voltam a ficar como estavam.

## No radar

### Quem fica com o quê

![Quem fica com o quê](images/lpfr-tma-numbered.png)

### O que é acrescentado

| O que se vê | Significado |
|---|---|
| Setor | A posição **LPFR_TMA** (código **FRTMA**) e o TMA de Faro dividido no FL105. |
| Perfis e frequências | **LPFR_TMA** aparece na lista de perfis do **CONNECT** e na lista das frequências. |
| **CPDLC** | **LPYU** para o LPFR_TMA. **LPYF** fica no LPFR_APP. |

## Passo a passo

### Ligar

1. Em **CONNECT**, escolhe **LPFR_TMA** na lista **Callsign**.
2. Marca a **119.130** como frequência primária. Com o Active Positions ou o LPPC Tools, fica marcada sozinha.

### Trabalhar com o LPFR_APP

1. As chegadas entram no TMA. Passa-as ao LPFR_APP quando descerem para o FL100.
2. As partidas passam do LPFR_APP para o TMA a caminho do FL110.
3. Sem ninguém no LPFR_TMA, o LPFR_APP fica com tudo até ao FL240, como sempre.

> [!NOTE]
> Todos os controladores de Faro que estão ligados precisam de ter isto instalado para verem a divisão. Confirma com a tua vACC se podes ligar nesta posição, e se a rede aceita o indicativo `LPFR_TMA`.

## Se algo correr mal

| Problema | O que fazer |
|---|---|
| O Windows não deixa abrir o ficheiro. | Botão direito no ficheiro > **Propriedades** > visto em **Desbloquear** > **OK**. |

Se nada disto resolver, abre um **Issue** na página do projeto (https://github.com/pmlgdfp/LPFR-TMA/issues).

## Código

O programa está em [`src/tma.cpp`](src/tma.cpp) e as regras em [`src/tma205.h`](src/tma205.h). Lê o `.ese` mais recente da pasta do EuroScope, junta a posição e divide os setores. Antes de mudar um ficheiro guarda uma cópia ao lado, com `.before_LPFR_TMA` no fim do nome. O ficheiro do setor não vem neste projeto.

## Licença

GPL-3.0: [LICENSE](LICENSE). O trabalho de outras pessoas está em [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). Só para simulação de voo.
