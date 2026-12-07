# Escalado de video (resolución/FPS) — opciones open source en Linux

## Contexto (tu caso)
- HW: Ryzen 5 3500X + RX 6400 4GB (RDNA2), 16GB RAM, Debian 13 (Wayland/KDE). GPU apta para Vulkan/VAAPI; 4GB VRAM limita upscaling IA en 4K.
- Input: 480p/720p/1080p @ 10/15/30/60 fps (nítido). Output objetivo: 1080p/1440p/2K/4K @ 30/60/100 fps.

## 1) Herramientas locales (escritorio/CLI) — prioridad open source
| Herramienta | Uso | Notas Linux/RX 6400 |
|---|---|---|
| **FFmpeg** (`scale`, `minterpolate`, VAAPI) | Escalado no-IA y conversión; encode HW (`vaapi`) | Mejor para tiempo real/rápido. Ej.: `ffmpeg -i in.mp4 -vf "scale=2560:1440:flags=lanczos,minterpolate=fps=60" -c:v h264_vaapi out.mp4`. `minterpolate` no es IA (artefactos en movimiento). |
| **RIFE ncnn Vulkan** (`rife-ncnn-vulkan`) | Interpolación FPS (IA), muy buena calidad | Open source. Corre en Vulkan (AMD ok). 1080p 30→60 viable offline; 60→100 posible pero más lento. |
| **Real-ESRGAN ncnn Vulkan** (`realesrgan-ncnn-vulkan`) | Upscaling IA (resolución) | Open source. En RX 6400: 720p→1440p offline razonable; 1080p→4K lento y justo de VRAM (4GB). |
| **Video2X** | GUI/CLI que orquesta Real-ESRGAN/waifu2x/RIFE/Anime4K | Open source, Linux. Útil para “todo en uno” en videos locales. |
| **mpv + shaders (Anime4K/FSR/CAS)** | Upscaling en tiempo real (no-IA/ligero) | Open source. Ideal para reproducir/escalar al vuelo con bajo costo; calidad inferior a IA pero sin latencia. |
| **VapourSynth + vs-mlrt / vs-rife** | Pipeline avanzado (local/servidor) | Open source. Máxima calidad/control para videos locales; en AMD usa backend Vulkan (NCNN). NVIDIA rinde más (TensorRT), pero funciona en tu RX 6400. |
| **OBS Studio** | Captura/stream; escalado básico (Lanczos/Bicubic) | Open source. Escala en tiempo real sin IA; para IA en vivo en Linux/AMD es limitado. |

## 2) Herramientas online
- La mayoría de escaladores online (Topaz Web, CapCut, etc.) son **propietarios/pagos** y suben tu video (privacidad/costo/límites) — no cumplen la preferencia open source.
- Alternativa alineada: **auto-hospedar** Video2X/Real-ESRGAN+RIFE en un servidor propio (open source, control total). Para streaming, un relay propio con FFmpeg/VapourSynth es la opción “online” realmente abierta.

## 3) Recomendación de HW (según objetivo)
- **Videos locales (offline, calidad IA):** Tu RX 6400 sirve para 480p/720p→1080p/1440p y 30→60 fps (paciencia). Para 1080p→4K o 60→100 fps cómodo: GPU con más VRAM/velocidad; mejor costo/rendimiento para IA: **NVIDIA RTX 3060 12GB / 4060 Ti 16GB** (CUDA+TensorRT acelera vs-mlrt/RIFE). 16GB RAM ok; 32GB recomendable para 4K.
- **Capturadora en tiempo real:** Upscaling IA en vivo a 4K no es realista en RX 6400. Realista: escalar en **OBS/mpv con Lanczos/FSR** (tu HW lo aguanta) o 1080p→1440p máximo. IA en vivo requiere GPU alta gama (RTX 4070+).
- **PC/servidor de stream (recibir → escalar → reenviar):** 2º equipo con NVIDIA (NVENC para encode + TensorRT para IA) es lo más estable en Linux; si te quedas en AMD, usa **FFmpeg + VAAPI** para encode y escalado no-IA (o IA offline). Para 1080p60 salida, RX 6400 codifica bien por VAAPI.

**Nota:** “2K” suele usarse como 1440p (2560x1440) o DCI 2048x1080; conviene fijar 2560x1440 para evitar ambigüedad. 100 fps es inusual (60 suele bastar para streaming).
