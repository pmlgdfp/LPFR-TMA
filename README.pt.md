# LPFR TMA

Mais uma posição em Faro: LPFR_U_APP, 119.130.

[English](README.md) · **Português** · [Descarregar](https://github.com/pmlgdfp/LPFR-TMA/releases/latest) · [Manual em PDF](manual/LPFR-TMA-Manual-PT.pdf)

![Downloads](https://img.shields.io/github/downloads/pmlgdfp/LPFR-TMA/total?label=downloads)

![LPFR TMA](images/lpfr-tma.png)

## Instalar e usar, em resumo

1. Descarrega [`LPFR-TMA-Quick.exe`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA-Quick.exe), fecha o EuroScope e dá-lhe dois cliques. Ele instala tudo sozinho.
2. Quando disser **Feito**, abre o EuroScope, carrega em **CONNECT** e escolhe **LPFR_U_APP** na lista **Callsign**.

Também há o instalador normal, o `.zip` e os ficheiros soltos: está tudo em [Instalar](#instalar).

## Introdução

### O que é

O **LPFR TMA** junta ao teu pacote LPPC a posição **LPFR_U_APP** (Faro TMA, 119.130), que fica com o TMA de Faro do FL110 ao FL240. Com ela ligada, **LPFR_APP** fica até ao FL100. O indicativo acaba em APP, como o **LPPR_U_APP** do Porto, para aparecer nos mapas da rede.

### Para que serve

- Dividir a aproximação de Faro por dois controladores em dias de muito tráfego.
- Passar os voos de um para o outro no EuroScope, como entre dois setores.

### O que é preciso

- O EuroScope 3.2 (Windows) com o pacote da tua vACC a funcionar.

## Instalar

### O que há para descarregar

Está tudo na página do projeto, nos [Releases](https://github.com/pmlgdfp/LPFR-TMA/releases/latest). Escolhe **um** destes ficheiros:

| Ficheiro | Para que serve |
|---|---|
| [`LPFR-TMA-Quick.exe`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA-Quick.exe) | Rápido. Dois cliques e fica pronto: encontra o EuroScope, instala e liga. Com mais dois cliques, tira. |
| [`LPFR-TMA-Setup.exe`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA-Setup.exe) | Normal. Instalador em que escolhes a pasta. |
| [`LPFR-TMA.zip`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA.zip) | Tudo numa pasta, com este manual e as licenças. |
| [`LPFR-TMA.dll`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA.dll) | Só o plugin. Junta a posição quando abres o EuroScope e volta a juntá-la quando sai um setor novo. |

### Rápido

1. Fecha o EuroScope.
2. Dá dois cliques em **LPFR-TMA-Quick.exe** e aceita o pedido de permissão do Windows. Se o Windows disser «O Windows protegeu o PC», clica em **Mais informações** e depois em **Executar mesmo assim**: o programa não tem uma assinatura paga.
3. Quando disser **Feito**, abre o EuroScope, carrega em **CONNECT** e escolhe **LPFR_U_APP** na lista **Callsign**.

> [!TIP]
> Para tirar, abre outra vez o **LPFR-TMA-Quick.exe** e responde **Sim**. Se a vACC mandar um pacote novo e a ferramenta deixar de aparecer, abre-o também: volta a ligá-la.

### Normal e à mão

1. Fecha o EuroScope.
2. Abre **LPFR-TMA-Setup.exe** e escolhe a pasta do EuroScope. O pacote LPPC oficial já tem de lá estar.
3. Para a posição continuar lá quando a vACC mandar um setor novo, liga o plugin: **OTHER SET** > **Plug-ins...** > **Load** > `LPPC\Plugins\LPFR-TMA.dll`.
4. À mão: copia **LPFR-TMA.dll** para `LPPC\Plugins` e liga-o da mesma maneira. Espera pela mensagem **Ready**, fecha o EuroScope e volta a abrir.

### Tirar

Abre outra vez o **LPFR-TMA-Quick.exe** e responde **Sim**: os ficheiros voltam a ficar como estavam.

## No radar

### Quem fica com o quê

![Quem fica com o quê](images/lpfr-tma-numbered.png)

### O que é acrescentado

| O que se vê | Significado |
|---|---|
| Setor | A posição **LPFR_U_APP** (código **FRTMA**) e o TMA de Faro dividido no FL105. |
| Perfis e frequências | **LPFR_U_APP** aparece na lista de perfis do **CONNECT** e na lista das frequências. |
| **CPDLC** | **LPYU** para o LPFR_U_APP. **LPYF** fica no LPFR_APP. |

## Passo a passo

### Ligar

1. Em **CONNECT**, escolhe **LPFR_U_APP** na lista **Callsign**.
2. A **119.130** fica logo marcada como frequência primária, com o plugin ligado.

### Trabalhar com o LPFR_APP

1. As chegadas entram no TMA. Passa-as ao LPFR_APP quando descerem para o FL100.
2. As partidas passam do LPFR_APP para o TMA a caminho do FL110.
3. Sem ninguém no LPFR_U_APP, o LPFR_APP fica com tudo até ao FL240, como sempre.

> [!NOTE]
> Todos os controladores de Faro que estão ligados precisam de ter isto instalado para verem a divisão. Se tinhas a versão com o indicativo `LPFR_TMA`, passa a `LPFR_U_APP` sozinho. Confirma com a tua vACC se podes ligar nesta posição.

## Se algo correr mal

| Problema | O que fazer |
|---|---|
| O Windows não deixa abrir o ficheiro. | Botão direito no ficheiro > **Propriedades** > visto em **Desbloquear** > **OK**. |

Se nada disto resolver, abre um **Issue** na página do projeto (https://github.com/pmlgdfp/LPFR-TMA/issues).

## Código

O código está em [`src`](src): é o mesmo das outras ferramentas, e esta parte é a do [`setup/lpfr_tma.h`](src/setup/lpfr_tma.h). Lê o `.ese` mais recente, junta a posição e divide os setores. Antes de mudar um ficheiro guarda uma cópia ao lado, com `.before_LPFR_TMA` no fim do nome.

Para compilar: Python 3 com `pip install ziglang`, o ficheiro `EuroScopePlugIn.h` (ficheiros de desenvolvimento de plugins do EuroScope) na pasta `src/inc`, e depois

```
bash src/build.sh LPFR-TMA
```

O programa que os instaladores usam é o [`src/tma.cpp`](src/tma.cpp).

Os instaladores estão em [`installer`](installer) (NSIS). O [`plugon.cpp`](installer/plugon.cpp) é o que liga os plugins nos perfis do EuroScope.

## Licença

GPL-3.0: [LICENSE](LICENSE). O trabalho de outras pessoas está em [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). Só para simulação de voo.
