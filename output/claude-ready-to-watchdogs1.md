Voy a revisar los requisitos oficiales y cómo se comporta el juego en Linux.

## 1. ¿Tu PC está lista?

**Sí, está lista.** Supera los requisitos recomendados, así que yo esperaría jugar bien a 1080p en calidad alta. Es una estimación, no una prueba en tu equipo.

| Componente | Mínimo | Recomendado | Tu PC |
|---|---|---|---|
| CPU | Core 2 Quad Q8400 / Phenom II X4 940 | i7-3770 / FX-8350 | Ryzen 5 3500X ✅ |
| GPU | GTX 460 / HD 5770 (1 GB) | GTX 560 Ti / HD 7850 (2 GB) | RX 6400 (4 GB) ✅ |
| RAM | 6 GB | 8 GB | 16 GB ✅ |
| Espacio | 25 GB | 25 GB | 160 GB en el disco de 500 GB ✅ |

Requisitos oficiales según la ficha de technical.city y TweakTown.

El juego es para Windows, pero en Linux funciona con Proton. Sifter lo reporta con nivel Gold en ProtonDB, aunque con algunos ajustes.

## 2. ¿Por qué no estaría lista?

No aplica por hardware. Los posibles problemas son de software:

- **Ubisoft Connect:** es obligatorio y a veces da lata. Un usuario reporta que no tuvo ningún problema, salvo que tarda más en abrir, pero otros han tenido que hacer ajustes.
- **Multijugador:** hay reportes de que no conecta en Linux, así que cuenta principalmente con la campaña.

## 3. Qué te recomiendo (gastando $0)

1. **No compres hardware.** No lo necesitas.
2. **Instala Steam,** si no lo tienes. Activa antes los repositorios `contrib` y `non-free` y ejecuta:
   ```bash
   sudo dpkg --add-architecture i386
   sudo apt update
   sudo apt install steam-installer mesa-vulkan-drivers mesa-vulkan-drivers:i386
   ```
3. **Instala el juego en `/media/public/500gb-games-ext4`.** Evita el SSD en exFAT, porque Proton suele fallar ahí.
4. **Prueba primero con la versión estable más reciente de Proton.** Si falla, prueba Proton Experimental o GE-Proton.
5. **Si se cierra o se congela,** desactiva las superposiciones de Steam y Ubisoft. Algunos usuarios reportan problemas al tenerlas activas.
6. **Empieza en calidad alta** y limita a 60 FPS. Si va fluido, sube los ajustes poco a poco; si hay tirones, baja primero las texturas y el antialiasing.

Como tu presupuesto es 0, esto supone que **ya tienes el juego**. Si no, tendrías que esperar a que lo regalen de forma oficial.