Sí we, ya tienes driver. Si no, ni te saldría el codec.

El **Realtek ALC897** y el **HDMI de la RX 6400** jalan con el mismo módulo del kernel: `snd_hda_intel`. No hay driver propietario que instalar como en Windows.

Confírmalo así:

```bash
lsmod | grep snd_hda
aplay -l
pactl info | grep -i "server name"
wpctl status
```

Te tiene que salir `snd_hda_intel`, `snd_hda_codec_realtek`, `snd_hda_codec_hdmi`, y PipeWire como servidor.

### Para que no haga pitidos / silencios raros

Ya hiciste lo principal: `power_save = 0`. Eso evita que la tarjeta se duerma y truene al despertar.

Checa también el controlador:

```bash
cat /sys/module/snd_hda_intel/parameters/power_save_controller
```

Si sale `Y`, déjalo fijo en 0 todo:

```bash
echo 'options snd_hda_intel power_save=0 power_save_controller=N' | sudo tee /etc/modprobe.d/audio-stable.conf
```

Aplica al reiniciar.

Lo otro que más causa artefactos en Plasma Wayland es PipeWire cambiando el quantum a cada rato, sobre todo con OBS / navegador / juego a la vez. Fíjalo a un valor seguro:

```bash
mkdir -p ~/.config/pipewire/pipewire.conf.d
cat > ~/.config/pipewire/pipewire.conf.d/99-stable.conf <<'EOF'
context.properties = {
    default.clock.rate = 48000
    default.clock.quantum = 1024
    default.clock.min-quantum = 1024
    default.clock.max-quantum = 2048
}
EOF
systemctl --user restart pipewire pipewire-pulse wireplumber
```

1024 a 48kHz = ∼21ms. No es lo más bajo, pero es estable y no se escucha delay en stream. Si aún truena, súbelo a 2048.

Y desactiva que WirePlumber suspenda la salida analógica:

```bash
mkdir -p ~/.config/wireplumber/wireplumber.conf.d
cat > ~/.config/wireplumber/wireplumber.conf.d/99-no-suspend.conf <<'EOF'
monitor.alsa.rules = [
  {
    matches = [ { node.name = "~alsa_output.*" } ]
    actions = { update-props = { session.suspend-timeout-seconds = 0 } }
  }
]
EOF
systemctl --user restart wireplumber
```

### Chequeo rápido si sigue fallando

```bash
sudo dmesg | grep -iE 'snd|hda|alc897' | tail -n 50
journalctl --user -u pipewire -u wireplumber --since "10 min ago" | grep -iE 'xrun|underrun|error'
```

Si salen **xruns**, es quantum muy bajo / CPU saturado con x264. Si no salen xruns pero se corta, casi siempre es la salida HDMI peleando con la analógica. En ese caso en `wpctl status` deja como default solo la que usas, y desactiva la otra en Configuración de Plasma > Sonido.

¿Estás saliendo por jack 3.5mm de la placa o por HDMI del monitor MSI? Porque el arreglo cambia un poco según cuál.