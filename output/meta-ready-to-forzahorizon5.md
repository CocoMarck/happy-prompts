Sí we, **sí jala**, pero en bajo/medio a 1080p. No esperes 100 fps estables nomás porque tu monitor es de 100 Hz.

### Por qué sí / dónde cojea

- **CPU y RAM: sobrados.** El recomendado es Ryzen 5 1500X y 16 GB, tu 3500X va arriba de eso.
- **GPU: es el límite.** El mínimo es RX 470 y el recomendado RX 590. La RX 6400 rinde parecido en cómputo, pero sus **4 GB de VRAM** y bus recortado te obligan a bajar texturas. Ahí sí te va a tirar stutter si le subes.
- **Espacio: solo en un disco.** Pide **110 GB**. En `/` tienes 41 GB y en el SSD exFAT 51 GB, no cabe. En `/media/public/500gb-games-ext4` tienes 160 GB libres, ahí sí, y ext4 es lo correcto para Proton.
- **Linux: sin pedo grande.** Es Gold en ProtonDB y Playable en Steam Deck, nomás a veces da lata el login de Microsoft/Xbox.

### Con presupuesto 0, haz esto

1. Instálalo en el disco de juegos ext4, con **Proton Experimental** en Steam.
2. Empieza así: **1080p, preset Bajo, FSR en Calidad, texturas Bajo/Medio, sombras Bajo, ray tracing apagado, cap a 60 fps**.
3. Si se ve borroso, sube FSR a Calidad y baja resolución interna a 900p antes de subir texturas. La VRAM manda.
4. Si vas a streamear al mismo tiempo, baja el juego a 900p/720p. El x264 + Forza te va a comer el 3500X y ahí vienen los tirones, no por la GPU.

Mi apuesta: **50-60 fps en bajo a 1080p con FSR**, jugable chido. En medio nativo sin FSR, vas a andar peleando con la VRAM.