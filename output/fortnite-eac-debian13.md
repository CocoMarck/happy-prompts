**Sí, en tu PC es posible hacerlo funcionar**, pero **ahora mismo no cumples varios requisitos críticos** de EAC Linux v2 (el que usa Fortnite desde diciembre 2026). Debian está en la lista de claves “well-known” de Epic (Debian Secure Boot CA), así que el distro en sí es compatible. El problema está en la configuración actual.

### 1. Requisitos que cumples vs. los que te faltan

| Requisito EAC Linux v2 | Tu estado actual | Notas |
|------------------------|------------------|-------|
| **Kernel firmado con clave well-known** | ✅ Cumple | Debian + kernel oficial firmado |
| **TPM 2.0 presente y habilitado** | ✅ Cumple | Tienes `/dev/tpm0` y `/dev/tpmrm0` |
| **Secure Boot habilitado** | ❌ Falta | `SecureBoot disabled` + `Platform is in Setup Mode` |
| **Measured Boot** | ⚠️ Probable | GRUB normalmente lo hace; hay que verificar |
| **IOMMU habilitado + passthrough desactivado** | ⚠️ Parcial | Hay 26 grupos IOMMU (bueno), pero no está forzado en cmdline y falta el parámetro AMD |
| **Kernel Lockdown = integrity** | ❌ Falta | Actualmente `[none]` |
| **kexec deshabilitado** | ❌ Falta | `kexec_load_disabled = 0` |
| **LSM BPF activo** | ✅ Cumple | Aparece `bpf` en la lista de LSMs |
| **Módulos firmados / sin módulos problemáticos** | ⚠️ Casi | Solo tienes `v4l2loopback` por DKMS. En modo lockdown integrity ese módulo **no cargará** (a menos que esté firmado con clave well-known) |

**Hardware relevante:**
- CPU: Ryzen 5 3500X → tiene AMD-V e IOMMU (AMD-Vi).
- Placa: Gigabyte A520M K V2 (BIOS FA 08/08/2023) → suele tener fTPM y opciones de Secure Boot / IOMMU.
- GPU: RX 6400 (AMD) → no hay problema de firmas de NVIDIA.
- RAM/Disco: suficiente.
- UEFI: ya estás en modo UEFI.

### 2. Verificador open source de requisitos

No hay un verificador oficial de Epic open source todavía, pero existen scripts de la comunidad que comprueban casi todo:

- Repositorio útil: [MarceloAlm/EAC-compliance](https://github.com/MarceloAlm/EAC-compliance) → incluye `check-eac-compliance.sh` (pensado para Arch/CachyOS pero sirve de base).
- RakuOS tiene `rakuos eac-check` (si usas esa distro).
- Puedes hacer una comprobación manual rápida con estos comandos (después de aplicar los cambios):

```bash
# Secure Boot
mokutil --sb-state

# TPM 2.0
cat /sys/class/tpm/tpm0/tpm_version_major   # debe decir 2

# Lockdown
cat /sys/kernel/security/lockdown           # debe mostrar [integrity]

# kexec
cat /proc/sys/kernel/kexec_load_disabled    # debe ser 1

# LSM BPF
cat /sys/kernel/security/lsm | grep -o bpf

# IOMMU grupos
find /sys/kernel/iommu_groups/ -maxdepth 1 | wc -l   # > 0 es bueno

# Parámetros de arranque
cat /proc/cmdline
```

### 3 y 7. Crear una sesión aparte en GRUB (prioridad #1 – lo más safe)

Epic recomienda explícitamente **una entrada de arranque separada** para juegos con EAC. Así no tienes que vivir todo el tiempo con lockdown=integrity.

Haz esto **primero**:

```bash
# 1. Crear el directorio de drop-ins si no existe
sudo mkdir -p /etc/default/grub.d

# 2. Crear archivo de configuración solo para EAC
echo 'GRUB_CMDLINE_LINUX_DEFAULT="$GRUB_CMDLINE_LINUX_DEFAULT lockdown=integrity iommu=pt amd_iommu=on iommu.passthrough=0 sysctl.kernel.kexec_load_disabled=1"' | sudo tee /etc/default/grub.d/eac.cfg
```

**Importante para AMD (tu caso):**
- Usa `amd_iommu=on` (no `intel_iommu=on`).
- `iommu=pt` + `iommu.passthrough=0` es la combinación habitual que se recomienda.

Luego regenera GRUB:

```bash
sudo update-grub
```

Esto **no cambia tu entrada normal**. Solo añade los parámetros a la configuración. Para tener una entrada realmente separada y con nombre personalizado (`Debian GNU/Linux (Easy Anti Cheat Shit)` o similar) lo más limpio es:

1. Duplicar la entrada en `/boot/grub/grub.cfg` (o mejor usar `grub-customizer` / editar un custom file en `/etc/grub.d/`).
2. O crear un archivo en `/etc/grub.d/40_custom` con una entrada completa que apunte al mismo kernel pero con los parámetros EAC.

Ejemplo básico para `/etc/grub.d/40_custom` (ajusta el UUID y la versión del kernel):

```bash
#!/bin/sh
exec tail -n +3 $0
menuentry 'Debian GNU/Linux (Easy Anti Cheat Shit)' {
    load_video
    insmod gzio
    insmod part_gpt
    insmod ext2
    search --no-floppy --fs-uuid --set=root 885ee902-46eb-4cff-a3f3-dc5524d87d5c
    linux /boot/vmlinuz-6.12.117+deb13-amd64 root=UUID=885ee902-46eb-4cff-a3f3-dc5524d87d5c ro quiet splash lockdown=integrity amd_iommu=on iommu.passthrough=0 sysctl.kernel.kexec_load_disabled=1
    initrd /boot/initrd.img-6.12.117+deb13-amd64
}
```

Luego `sudo chmod +x /etc/grub.d/40_custom && sudo update-grub`.

### 4. Qué tan intrusivo es EAC Linux v2

**Bastante menos intrusivo que el de Windows:**

- **No instala ningún módulo de kernel** (ring-0).
- Solo arranca un **servicio systemd** mientras el juego está abierto y se apaga al cerrarlo.
- Usa eBPF + las protecciones del kernel que ya existen (lockdown, IOMMU, measured boot, etc.).
- No corre en segundo plano todo el tiempo.
- Si no cumples los requisitos solo te sale un error, **no te banean**.

Es intrusivo en el sentido de que **exige** Secure Boot + lockdown + IOMMU + kexec off, pero no es un rootkit permanente.

### 5. Pasos completos (en orden prioritario)

1. **Crear la sesión especial en GRUB** (como se indicó arriba) → es lo más seguro.
2. Reinicia y entra a la BIOS de la placa Gigabyte (normalmente Del o F2):
   - Activa **Secure Boot**.
   - Activa **fTPM** / TPM 2.0 (si no está ya).
   - Activa **IOMMU / AMD-Vi / SVM Mode**.
   - Guarda y sal.
3. Arranca con la entrada normal o la de EAC y verifica:
   ```bash
   mokutil --sb-state          # debe decir SecureBoot enabled
   cat /sys/kernel/security/lockdown
   cat /proc/sys/kernel/kexec_load_disabled
   ```
4. Si tienes módulos DKMS (como `v4l2loopback`), en la sesión EAC no cargarán. O los firmas con una clave well-known o los desactivas temporalmente.
5. Instala el **Epic Games Launcher** nativo para Linux (hay .deb oficial o AppImage).
6. Desde el launcher instala Fortnite (versión Windows + Proton).
7. La primera vez que lo lances te pedirá instalar el servicio de EAC (systemd). Acepta.
8. Arranca siempre desde la entrada de GRUB “Easy Anti Cheat Shit” cuando quieras jugar.

### Resumen rápido de tu situación

- **Hardware**: bueno (AMD + TPM + IOMMU posible).
- **Distro**: Debian 13 está soportada por clave.
- **Falta principalmente**: Secure Boot ON + lockdown=integrity + kexec off + parámetros IOMMU correctos para AMD.
- Lo más limpio y seguro es la **entrada de GRUB separada**.

Si quieres, en el siguiente mensaje te puedo dar el contenido exacto listo para copiar-pegar del archivo `/etc/grub.d/40_custom` adaptado a tu UUID y kernel actual, o los comandos para verificar measured boot.