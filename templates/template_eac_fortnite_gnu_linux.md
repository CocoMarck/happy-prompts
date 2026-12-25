# Instalar Fortnite en distro GNU/Linux

Según [articulo linux setup easy ac](https://www.easy.ac/support/articles#linux-setup).

1. Dime si en mi pc es posible hacerla jalar. Si es posible dime que requisitos cumplo, y cuales me faltan. 

2. Dime si existe algún verificador de requisitos open source, para evitar instalar un juego que no me jalara.

4. Si la instalación necesita cambios en mi hermoso grub; entonces dime como crearle una sesión aparte, que diga algo asi `OS name (Easy Anti Cheat Shit)`.

5. Dime que tan intrusivo es este anti cheat malvado.

6. Si mi pc tiene posibilidades; Al final dime que tengo que hacer paso por paso. 

7. Dale prioridad a que el primer paso sea crear la sesión en mi gestor de inicio (crear sesión especial, es lo bastante safe), después lo demás.

# Información de HW y SW.
Kernels disponibles `$cmd_kernels`:
```
$kernels
```

`$cmd_fastfetch`:
```
$fastfetch
```

Pa salir de dudas de firmas locas:
```
$cmd_firmas_locas
```
```
$firmas_locas
```


#### 1. Motherboard, fabricante, modelo y versión de BIOS/UEFI
`$cmd_motherboard_bios`:
```
$motherboard_bios
```

#### 2. Detalles de CPU, virtualización/IOMMU y capacidades
`$cmd_cpuinfo`:
```
$cpuinfo
```

#### 3. Modo de arranque (UEFI vs Legacy), estado de Secure Boot y TPM 2.0
```bash
$cmd_startup_mode
```
```
$startup_mode
```

#### 4. Estado de IOMMU en el kernel y grupos IOMMU
```bash
$cmd_iommu_info
```
```
$iommu_info
```

#### 5. Parámetros de arranque actuales, Lockdown, kexec y LSM activos
```bash
$cmd_startup_parameters
```
```
$startup_parameters
```

#### 6. Módulos cargados fuera del árbol principal (tainted)
`$cmd_loaded_modules`
```
$loaded_modules
```

#### 7. UEFI y Secure Boot
```bash
$cmd_uefi_secure_boot
```
```
$uefi_secure_boot
```

#### 8. TPM y Measured Boot
```bash
$cmd_tpm_measured_boot
```
```
$tpm_measured_boot
```

#### 9. Requisitos de kernel (lockdown/kexec/LSM/IOMMU)
```bash
$cmd_kernel_requirements
```
```
$kernel_requirements
```

#### 10. Llaves MOK enrolladas
`$cmd_mok_keys`
```
$mok_keys
```

---

#### 11. Estado actual de grub
`$cmd_cat_grub`
```conf
$cat_grub
```

`$cmd_current_boot_image`
```
$current_boot_image
```

---

> Notas finales, si no se ve output, es porque algun package no tengo jejej, capaz hasta sale el "no existe esa madre" como output.