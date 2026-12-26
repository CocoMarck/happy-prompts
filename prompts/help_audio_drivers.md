# Ayúdame con los drivers para mi tarjeta/chip de audio.

Necesito que jale el audio. Que se escuche estable, evitar artefactos sonoros, como pitidos, o silencios raros.

¿Me podrías decir si tengo los drivers? Si tengo los drivers; ¿Como me aseguro de que el audio sea estable?.

Este es mi OS
`fastfetch -s os:kernel:de:wm:cpu:gpu:memory:disk:display --logo none`
```
OS: Debian GNU/Linux 13 (trixie) x86_64
Kernel: Linux 6.12.121+deb13-amd64
DE: KDE Plasma 6.3.6
WM: KWin (Wayland)
CPU: AMD Ryzen 5 3500X (6) @ 4.12 GHz
GPU: AMD Radeon RX 6400 [Discrete]
Memory: 5.88 GiB / 15.55 GiB (38%)
Disk (/): 217.39 GiB / 271.53 GiB (80%) - ext4
Disk (/media/public/500gb-games-ext4): 404.06 GiB / 593.33 GiB (68%) - ext4
Disk (/media/public/SSD-256): 187.51 GiB / 238.46 GiB (79%) - exfat
Display (MSI MP223): 1920x1080 @ 100 Hz in 21" [External]
```

Mi tarjeta de audio `sudo lspci | grep -i audio`:
```
08:00.1 Audio device: Advanced Micro Devices, Inc. [AMD/ATI] Navi 21/23 HDMI/DP Audio Controller
0a:00.4 Audio device: Advanced Micro Devices, Inc. [AMD] Starship/Matisse HD Audio Controller
```

Card codec `grep -i 'Codec:' /proc/asound/card*/codec*`:
```
/proc/asound/card1/codec#0:Codec: ATI R6xx HDMI
/proc/asound/card2/codec#0:Codec: Realtek ALC897
```

Gestión de energia de audio `cat /sys/module/snd_hda_intel/parameters/power_save`
```
0
```
