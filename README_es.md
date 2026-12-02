# Exelvision EXL 100 / Exeltel para MiSTer

*[Read in English](README.md)*

Core de MiSTer del **Exelvision EXL 100** (1984) y de su hermano Videotex, el
**Exeltel** (vendido en España como **Amper Exeltel-VX**). Es la misma máquina
que funciona en Poseidon, SiDi, Calypso y MiST
([shaeon/exl100](https://github.com/shaeon/exl100)), con el marco de MiSTer
alrededor: los dos TMS7000 con sus ROMs originales, el TMS3556, la voz del
TMS5220, Exelbasic, cartuchos, cintas `.K7` con carga turbo, la unidad de disco
EXL135 y la Exelmémoire.

Autor: Shaeon (Carlos Palmero). Correcciones para MiSTer y funciones de cinta: alanswx.

## Instalación

- Copia el `.rbf` de `releases/` a `/media/fat/_Computer/`.
- El core necesita las ROMs del sistema en `/media/fat/games/EXL100/`. No
  están en este repositorio:
  - `boot.rom`: todas las ROMs de las dos máquinas, del EXL135, de la
    Exelmémoire y de voz (144896 bytes, CRC32 `b01be681`). Es el `EXL100.ROM`
    de las otras placas con otro nombre; cómo se monta está en
    [shaeon/exl100 `sd/`](https://github.com/shaeon/exl100/tree/main/sd). Se
    carga solo al arrancar el core.
  - `boot2.vhd`: la Exelmémoire (16K, vacía), en la carpeta `SD/` de este
    repositorio. MiSTer la monta sola en la unidad 2 al arrancar y el core
    guarda en ella lo que se escriba en la Exelmémoire. Para vaciarla, vuelve a
    copiarla. También se puede montar a mano (*Peripherals > Exelmemoire file*).
- Cartuchos (`.rom`/`.bin`), cintas (`.k7`) y disquetes (`.fd`) pueden ir en
  la misma carpeta.

## Uso

- **Exelbasic** es un cartucho: carga `ExelBASIC` (o `ExelBASIC+`) con *Load
  cartridge*. Algunas cintas (Civil War, Startrek) necesitan ExelBASIC+.
- **Cintas**: carga un `.K7` con *Load tape*. Abajo en la pantalla aparece lo
  que hay que escribir, leído de la cabecera de la propia cinta, por ejemplo
  `TYPE LOAD"1.KART"↵ ESC`. Con *Tape start: Auto* la cinta arranca sola cuando
  `LOAD` la lee; ESC empieza la lectura. Mientras carga, una barra muestra la
  posición, la duración y la velocidad; cuando el programa está dentro, pone
  `TYPE RUN↵`. Las imágenes binarias y los ficheros de datos no llevan pista.
- **Teclado**: el EXL 100 no tiene retroceso. Su tecla de borrar quita el
  carácter *bajo* el cursor. **Retroceso** del PC envía ← y luego borrar;
  **Supr** del PC es el borrar del EXL. Los modificadores se envían antes de la
  tecla, como hace el teclado infrarrojo real.
- **Disquetes**: monta un `.fd` en Disk A: y el core arranca de él (ExelDOS).
- **Exelmémoire**: actívala en *Peripherals* (la máquina se reinicia). La
  primera vez hay que formatearla: `CALL CROS`, luego `FMT` y un nombre.
  Después `SAVE "2.NOMBRE"` / `LOAD "2.NOMBRE"` la usan como disco RAM, que se
  conserva en `boot2.vhd` al apagar.

## OSD

| Opción | |
|---|---|
| Load cartridge | Cartucho del EXL 100: imágenes de 8K, 16K o 32K (TOSEC/MAME), o de 32256 bytes que empiezan en 0200 |
| Disk A: / Disk B: | Imágenes `.fd` del EXL135 |
| Load tape | Cinta `.K7` |
| Tape play/pause, Tape stop & rewind | Control manual de la cinta |
| Tape speed | *5x* (por defecto) o *Normal*. Solo va rápida la rutina de cinta de la ROM; los programas van siempre a velocidad normal y `SAVE` nunca se acelera |
| Tape start | *Auto* (por defecto): la cinta avanza mientras la ROM la lee y se para después. *Manual*: con Tape play/pause |
| Machine | EXL 100 o Exeltel/Amper (cambiarla reinicia) |
| **Video & audio** | |
| Aspect ratio, Scandoubler Fx, Scale | Las de siempre de MiSTer |
| Speech (TMS5220) | *On* (por defecto). Todo el sonido y la música del EXL 100 salen del sintetizador de voz |
| Tape sound | *Off* (por defecto) u oír la cinta mientras carga |
| Tape overlay | Pista y barra de la cinta, *On* (por defecto) u *Off* |
| **Peripherals** | |
| Disk unit (EXL135) | *Auto*: se conecta al montar un disquete y arranca de él |
| Exelmemoire 16K, Exelmemoire file | Cartucho de RAM con batería, guardado en la SD |
| Exelmouse | El ratón PS/2 como Exelmouse |
| Exeltel cartridge slot | Ranura de cartucho del Exeltel |
| Exeltel modem link | Velocidad del enlace serie del módem |
| Modem carrier | *When off-hook*: hay portadora en cuanto el software descuelga; *Always*: siempre |
| **Input** | |
| Keyboard | *US (PC)* (por defecto) o *Spanish (PC)*: lo que pone en el teclado del PC; *Original EXL*: AZERTY por posición |
| Joystick | El primer mando en el receptor del teclado (naranja) o en el blanco |
| **ROMs** | Recargar EXL100.ROM o cargar ROMs sueltas |

## Problemas conocidos

- La máquina va un 3,5% más lenta que un EXL 100 real (medido con la música
  del título de Virus frente a una grabación del aparato real; el tono es
  exacto).
- Escribiendo a más de unas 8 teclas por segundo se pierden teclas (el enlace
  infrarrojo del teclado es lento y la cola guarda 8).
- Una docena de cintas de TOSEC tampoco cargan a velocidad normal (algunas
  son volcados malos).

## Qué cambia respecto a las otras placas

La máquina está en `rtl/exl100` (de [shaeon/exl100](https://github.com/shaeon/exl100),
con las correcciones de abajo). Lo propio de MiSTer está en `EXL100.sv`, que
hace lo mismo que `exl100_top.sv` en las placas MiST:

- **Reloj**: una PLL de 50 a 29 MHz (4 × 7,25 MHz, el reloj de punto del
  TMS3556). Es también `CLK_VIDEO`; el punto sale cada 4 ciclos.
- **Memoria**: todo en block RAM, como en la Poseidon. **No hace falta el
  módulo de SDRAM.**
- **Vídeo**: los 8 colores del TMS3556 por el `video_mixer` de MiSTer
  (scandoubler, HQ2x, scanlines, escalador HDMI), con la capa de la cinta
  encima.
- **Teclado y ratón**: `ps2_key` y `ps2_mouse` de `hps_io`, convertidos a la
  interfaz de `user_io` que esperan `exl_ps2` y `exl_raton`.
- **Exelmémoire**: en MiST el firmware monta solo `EXL100.HD2`; aquí lo hace
  `boot2.vhd`.
- **Módem del Exeltel**: el enlace serie va por la UART de MiSTer (menú
  *UART* del OSD), en vez de los pines `PUERTO_MODEM`. La impresora serie no
  está conectada.

Cambios en la máquina para esta versión:

- **TMS5220**: la marca de parada de una frase pasaba a la siguiente, así que
  un nuevo clic de tecla podía dejar el chip de voz con READY inactiva para
  siempre y el 7041 dejaba de leer el teclado (teclas que se repiten, teclado
  bloqueado).
- **Teclado**: distribución de EE. UU., cola de pulsaciones para escribir
  rápido y pegar desde el OSD, teclas soltadas por su código PS/2,
  Retroceso/Supr.
- **Cintas**: turbo 5x (CPU, cinta e infrarrojos a la vez, solo dentro de la
  rutina de cinta de la ROM), arranque y parada automáticos, detección de
  `SAVE`, tiempo de cinta.
- **Cartuchos**: imágenes TOSEC/MAME de 8K/16K/32K colocadas como en MAME.
- **TMS3556**: leer la VRAM por 0124 avanza el puntero, y 0128 solo marca la
  siguiente lectura como la primera, como en MAME. Los programas que leen la
  memoria de pantalla en bucle (Musical A, de Les Editions Parallèles) se
  colgaban.

## Compilar

Con Quartus 17.0 (`EXL100.qpf`) o `build.bat`.

`rtl/exl100/test` tiene la simulación del sistema con Verilator
(`make sistema`, `exlrun.py` para un título, `sweep.py` para una colección
entera) y los bancos de prueba. Precargan las ROMs de `rtl/exl100/roms/*.hex`,
que no se incluyen aquí: genéralas a partir de tus volcados como se explica en
[shaeon/exl100](https://github.com/shaeon/exl100).

## Créditos

Los del core ([shaeon/exl100](https://github.com/shaeon/exl100#credits)):
TMS5220 de d18c7db, fdc1772 de Till Harbaum y gyurco, el driver `exelv` de
**MAME**, DCexel y DCexeltel de Daniel Coulom, ti99.com, TOSEC y Gregory
(Torlus). El marco de MiSTer (`sys/`, MiSTer-devel, Sorgelig). La fuente y la
disposición de la capa de la cinta siguen al core VG5000 de MiSTer.

Al **Retro-Wiki FPGA-dev Team**, en especial a Ron, Manuel (teiram), Somhi,
Roderick, Rampa, Kyp y Benito.

## Licencia

GPL v3, como el core (el marco `sys/` es GPL v2 o posterior). Las ROMs son de
sus propietarios, no están cubiertas por esta licencia y no se distribuyen
aquí.

---

Desarrollado con la ayuda de Claude (Anthropic).
