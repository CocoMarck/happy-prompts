# Instalar Fortnite en distro GNU/Linux

Según [articulo linux setup easy ac](https://www.easy.ac/support/articles#linux-setup).

1. Dime si en mi pc es posible hacerla jalar. Si es posible dime que requisitos cumplo, y cuales me faltan. 

2. Dime si existe algún verificador de requisitos open source, para evitar instalar un juego que no me jalara.

4. Si la instalación necesita cambios en mi hermoso grub; entonces dime como crearle una sesión aparte, que diga algo asi `OS name (Easy Anti Cheat Shit)`.

5. Dime que tan intrusivo es este anti cheat malvado.

6. Si mi pc tiene posibilidades; Al final dime que tengo que hacer paso por paso. 

7. Dale prioridad a que el primer paso sea crear la sesión en mi gestor de inicio (crear sesión especial, es lo bastante safe), después lo demás.

# Información de HW y SW.
Kernels disponibles `ls -1 /boot/vmlinuz*`:
```
/boot/vmlinuz-6.12.117+deb13-amd64
/boot/vmlinuz-6.12.121+deb13-amd64
```

Fastfetch command and output:
```bash
fastfetch -s os:kernel:de:wm:cpu:gpu:memory:disk:display --logo none
```
```
OS: Debian GNU/Linux 13 (trixie) x86_64
Kernel: Linux 6.12.113+deb13-amd64
DE: KDE Plasma 6.3.6
WM: KWin (Wayland)
CPU: AMD Ryzen 5 3500X (6) @ 4.12 GHz
GPU: AMD Radeon RX 6400 [Discrete]
Memory: 6.44 GiB / 15.55 GiB (41%)
Disk (/): 214.89 GiB / 271.53 GiB (79%) - ext4
Disk (/media/public/500gb-games-ext4): 306.49 GiB / 445.68 GiB (69%) - ext4
Disk (/media/public/500gb-games-ntfs): 246.54 GiB / 500.00 GiB (49%) - ntfs3
Disk (/media/public/SSD-256): 186.60 GiB / 238.46 GiB (78%) - exfat
Display (MSI MP223): 1920x1080 @ 100 Hz in 21" [External]
```

Pa salir de dudas de firmas locas
```bash
sudo dkms status
mokutil --list-enrolled
```
```
v4l2loopback/0.15.0: added
[key 1]
Owner: 605dab50-e046-4300-abb6-3dd810dd8b23
SHA1 Fingerprint: 53:61:0c:f8:1f:bd:7e:0c:eb:67:91:3c:9e:f3:e7:94:a9:63:3e:cb
Certificate:
    Data:
        Version: 3 (0x2)
        Serial Number:
            ed:54:a1:d5:af:87:48:94:8d:9f:89:32:ee:9c:7c:34
        Signature Algorithm: sha256WithRSAEncryption
        Issuer: CN=Debian Secure Boot CA
        Validity
            Not Before: Aug 16 18:09:18 2016 GMT
            Not After : Aug  9 18:09:18 2046 GMT
        Subject: CN=Debian Secure Boot CA
        Subject Public Key Info:
            Public Key Algorithm: rsaEncryption
                Public-Key: (2048 bit)
                Modulus:
                    00:9d:95:d4:8b:9b:da:10:ac:2e:ca:82:37:c1:a4:
                    cb:4a:c3:1b:42:93:c2:7a:29:d3:6e:dd:64:af:80:
                    af:ea:66:a2:1b:61:9c:83:0c:c5:6b:b9:35:25:ff:
                    c5:fb:e8:29:43:de:ce:4b:3d:c6:12:4d:b1:ef:26:
                    43:95:68:cd:04:11:fe:c2:24:9b:de:14:d8:86:51:
                    e8:38:43:bd:b1:9a:15:e5:08:6b:f8:54:50:8b:b3:
                    4b:5f:fc:14:e4:35:50:7c:0b:b1:e2:03:84:a8:36:
                    48:e4:80:e8:ea:9f:fa:bf:c5:18:7b:5e:ce:1c:be:
                    2c:80:78:49:35:15:c0:21:cf:ef:66:d5:8a:96:08:
                    2b:66:2f:48:17:b1:e7:ec:82:8f:07:e6:ca:e0:5f:
                    71:24:39:50:0a:8e:d1:72:28:50:a5:9d:21:f4:e3:
                    61:ba:09:03:66:c8:df:4e:26:36:0b:15:0f:63:1f:
                    2b:af:ab:c4:28:a2:56:64:85:8d:a6:55:41:ae:3c:
                    88:95:dd:d0:6d:d9:29:db:d8:c4:68:b5:fc:f4:57:
                    89:6b:14:db:e0:ef:ee:40:0d:62:1f:ea:58:d4:a3:
                    d8:ba:03:a6:97:2e:c5:6b:13:a4:91:77:a6:b5:ad:
                    23:a7:eb:0a:49:14:46:7c:76:e9:9e:32:b4:89:af:
                    57:79
                Exponent: 65537 (0x10001)
        X509v3 extensions:
            Authority Information Access: 
                CA Issuers - URI:https://dsa.debian.org/secure-boot-ca
            X509v3 Authority Key Identifier: 
                6C:CE:CE:7E:4C:6C:0D:1F:61:49:F3:DD:27:DF:CC:5C:BB:41:9E:A1
            Netscape Cert Type: critical
                SSL Client, SSL Server, S/MIME, Object Signing, SSL CA, S/MIME CA, Object Signing CA
            X509v3 Extended Key Usage: 
                Code Signing
            X509v3 Key Usage: critical
                Digital Signature, Certificate Sign, CRL Sign
            X509v3 Basic Constraints: critical
                CA:TRUE
            X509v3 Subject Key Identifier: 
                6C:CE:CE:7E:4C:6C:0D:1F:61:49:F3:DD:27:DF:CC:5C:BB:41:9E:A1
    Signature Algorithm: sha256WithRSAEncryption
    Signature Value:
        77:96:3e:47:c9:ce:09:cf:8b:89:ce:59:ed:26:0e:26:0b:b9:
        ad:a9:2b:bd:a1:eb:88:79:02:ff:31:de:fe:f5:6a:07:ef:61:
        13:11:70:1e:bf:9c:4e:66:6c:e1:62:12:97:01:57:65:47:dd:
        4a:c6:f7:f4:de:a8:f1:13:62:cc:83:57:ac:3c:a6:91:15:af:
        55:26:72:69:2e:14:cd:dd:4d:b3:d1:60:24:2d:32:4f:19:6c:
        11:5e:f2:a3:f2:a1:5f:62:0f:30:ae:ad:f1:48:66:64:7d:36:
        44:0d:06:34:3d:2e:af:8e:9d:c3:ad:c2:91:d8:37:e0:ee:7a:
        5f:82:3b:67:8e:00:8a:c4:a4:df:35:16:c2:72:2b:4c:51:d7:
        93:93:9e:ba:08:0d:59:97:f2:e2:29:a0:44:4d:ea:ee:f8:3e:
        02:60:ca:15:cf:4e:9a:25:91:84:3f:b7:5a:c7:ee:bc:6b:80:
        a3:d9:fd:b2:6d:7a:1e:63:14:eb:ef:f1:b0:40:25:d5:e8:0e:
        81:eb:6b:f7:cb:ff:e5:21:00:22:2c:2e:9a:35:60:12:4b:5b:
        5f:38:46:84:0c:06:9c:cf:72:93:62:18:ee:5c:98:d6:b3:7d:
        06:25:39:95:df:4e:60:76:b0:06:7b:08:b0:6e:e3:64:9f:21:
        56:ad:39:0f
```


#### 1. Motherboard, fabricante, modelo y versión de BIOS/UEFI
```bash
sudo dmidecode -t baseboard -t bios
```
```
# dmidecode 3.6
Getting SMBIOS data from sysfs.
SMBIOS 3.3.0 present.

Handle 0x0000, DMI type 0, 26 bytes
BIOS Information
        Vendor: American Megatrends International, LLC.
        Version: FA
        Release Date: 08/08/2023
        Address: 0xF0000
        Runtime Size: 64 kB
        ROM Size: 16 MB
        Characteristics:
                PCI is supported
                BIOS is upgradeable
                BIOS shadowing is allowed
                Boot from CD is supported
                Selectable boot is supported
                BIOS ROM is socketed
                EDD is supported
                Japanese floppy for NEC 9800 1.2 MB is supported (int 13h)
                Japanese floppy for Toshiba 1.2 MB is supported (int 13h)
                5.25"/360 kB floppy services are supported (int 13h)
                5.25"/1.2 MB floppy services are supported (int 13h)
                3.5"/720 kB floppy services are supported (int 13h)
                3.5"/2.88 MB floppy services are supported (int 13h)
                Print screen service is supported (int 5h)
                Serial services are supported (int 14h)
                Printer services are supported (int 17h)
                CGA/mono video services are supported (int 10h)
                USB legacy is supported
                BIOS boot specification is supported
                Targeted content distribution is supported
                UEFI is supported
        BIOS Revision: 5.17

Handle 0x0002, DMI type 2, 15 bytes
Base Board Information
        Manufacturer: Gigabyte Technology Co., Ltd.
        Product Name: A520M K V2
        Version: x.x
        Serial Number: Default string
        Asset Tag: Default string
        Features:
                Board is a hosting board
                Board is replaceable
        Location In Chassis: Default string
        Chassis Handle: 0x0003
        Type: Motherboard
        Contained Object Handles: 0

Handle 0x0004, DMI type 10, 6 bytes
On Board Device Information
        Type: Video
        Status: Enabled
        Description:    To Be Filled By O.E.M.

Handle 0x0031, DMI type 41, 11 bytes
Onboard Device
        Reference Designation: Realtek ALC1220
        Type: Sound
        Status: Enabled
        Type Instance: 1
        Bus Address: 0000:0a:00.4

Handle 0x0032, DMI type 13, 22 bytes
BIOS Language Information
        Language Description Format: Long
        Installable Languages: 15
                en|US|iso8859-1
                zh|TW|unicode
                zh|CN|unicode
                ru|RU|iso8859-5
                de|DE|iso8859-1
                ja|JP|unicode
                ko|KR|unicode
                es|ES|iso8859-1
                fr|FR|iso8859-1
                it|IT|iso8859-1
                pt|PT|iso8859-1
                vi|VI|iso8859-1
                id|ID|iso8859-1
                tr|TR|iso8859-1
                pl|PL|iso8859-1
        Currently Installed Language: es|ES|iso8859-1
```

#### 2. Detalles de CPU, virtualización/IOMMU y capacidades
```bash
lscpu # lscpu a secas, porque tengo el output de eso en español jejej, un grep no seria suficiente
```
```
Arquitectura:                            x86_64
  modo(s) de operación de las CPUs:      32-bit, 64-bit
  Tamaños de las direcciones:            43 bits physical, 48 bits virtual
  Orden de los bytes:                    Little Endian
CPU(s):                                  6
  Lista de la(s) CPU(s) en línea:        0-5
ID de fabricante:                        AuthenticAMD
  Nombre del modelo:                     AMD Ryzen 5 3500X 6-Core Processor
    Familia de CPU:                      23
    Modelo:                              113
    Hilo(s) de procesamiento por núcleo: 1
    Núcleo(s) por «socket»:              6
    «Socket(s)»:                         1
    Revisión:                            0
    Aumento de frecuencia:               activada
    CPU(s) factor de escala MHz:         91%
    CPU MHz máx.:                        4120.0000
    CPU MHz mín.:                        550.0000
    BogoMIPS:                            7186.82
    Indicadores:                         fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clf
                                         lush mmx fxsr sse sse2 ht syscall nx mmxext fxsr_opt pdpe1gb rdtscp lm cons
                                         tant_tsc rep_good nopl xtopology nonstop_tsc cpuid extd_apicid aperfmperf r
                                         apl pni pclmulqdq monitor ssse3 fma cx16 sse4_1 sse4_2 x2apic movbe popcnt 
                                         aes xsave avx f16c rdrand lahf_lm cmp_legacy svm extapic cr8_legacy abm sse
                                         4a misalignsse 3dnowprefetch osvw ibs skinit wdt tce topoext perfctr_core p
                                         erfctr_nb bpext perfctr_llc mwaitx cpb cat_l3 cdp_l3 hw_pstate ssbd mba ibp
                                         b stibp vmmcall fsgsbase bmi1 avx2 smep bmi2 cqm rdt_a rdseed adx smap clfl
                                         ushopt clwb sha_ni xsaveopt xsavec xgetbv1 cqm_llc cqm_occup_llc cqm_mbm_to
                                         tal cqm_mbm_local clzero irperf xsaveerptr rdpru wbnoinvd arat npt lbrv svm
                                         _lock nrip_save tsc_scale vmcb_clean flushbyasid decodeassists pausefilter 
                                         pfthreshold avic v_vmsave_vmload vgif v_spec_ctrl umip rdpid overflow_recov
                                          succor smca sev sev_es
Características de virtualización:       
  Virtualización:                        AMD-V
Cachés (suma de todas):                  
  L1d:                                   192 KiB (6 instancias)
  L1i:                                   192 KiB (6 instancias)
  L2:                                    3 MiB (6 instancias)
  L3:                                    32 MiB (2 instancias)
NUMA:                                    
  Modo(s) NUMA:                          1
  CPU(s) del nodo NUMA 0:                0-5
Vulnerabilidades:                        
  Gather data sampling:                  Not affected
  Indirect target selection:             Not affected
  Itlb multihit:                         Not affected
  L1tf:                                  Not affected
  Mds:                                   Not affected
  Meltdown:                              Not affected
  Mmio stale data:                       Not affected
  Reg file data sampling:                Not affected
  Retbleed:                              Mitigation; untrained return thunk; SMT disabled
  Spec rstack overflow:                  Mitigation; SMT disabled
  Spec store bypass:                     Mitigation; Speculative Store Bypass disabled via prctl
  Spectre v1:                            Mitigation; usercopy/swapgs barriers and __user pointer sanitization
  Spectre v2:                            Mitigation; Retpolines; IBPB conditional; STIBP disabled; RSB filling; PBRS
                                         B-eIBRS Not affected; BHI Not affected
  Srbds:                                 Not affected
  Tsa:                                   Not affected
  Tsx async abort:                       Not affected
  Vmscape:                               Mitigation; IBPB before exit to userspace
```

#### 3. Modo de arranque (UEFI vs Legacy), estado de Secure Boot y TPM 2.0
```bash
[ -d /sys/firmware/efi ] && echo "Modo: UEFI" || echo "Modo: Legacy/BIOS"
mokutil --sb-state 2>/dev/null || dmesg | grep -i -E "secure boot|efi" | head -n 10
ls -la /dev/tpm* 2>/dev/null || echo "Sin dispositivo /dev/tpm*"
```
```
Modo: UEFI
SecureBoot disabled
Platform is in Setup Mode
crw-rw---- 1 tss root  10,   224 dic 14 01:43 /dev/tpm0
crw-rw---- 1 tss tss  253, 65536 dic 14 01:43 /dev/tpmrm0
jean_abraham@cm-debian13-2025:~/Proyectos/programacion/hap
```

#### 4. Estado de IOMMU en el kernel y grupos IOMMU
```bash
sudo dmesg | head -n 20
find /sys/kernel/iommu_groups/ -maxdepth 1 2>/dev/null | wc -l
```
```
[ 5052.363556] usb 1-2: input irq status -75 received
[ 5052.371556] usb 1-2: input irq status -75 received
[ 5052.379555] usb 1-2: input irq status -75 received
[ 5052.387551] usb 1-2: input irq status -75 received
[ 5052.395551] usb 1-2: input irq status -75 received
[ 5052.403551] usb 1-2: input irq status -75 received
[ 5052.411550] usb 1-2: input irq status -75 received
[ 5052.419549] usb 1-2: input irq status -75 received
[ 5052.427549] usb 1-2: input irq status -75 received
[ 5052.435549] usb 1-2: input irq status -75 received
[ 5052.443548] usb 1-2: input irq status -75 received
[ 5052.451548] usb 1-2: input irq status -75 received
[ 5052.459547] usb 1-2: input irq status -75 received
[ 5052.467548] usb 1-2: input irq status -75 received
[ 5052.475547] usb 1-2: input irq status -75 received
[ 5052.483547] usb 1-2: input irq status -75 received
[ 5052.491546] usb 1-2: input irq status -75 received
[ 5052.499546] usb 1-2: input irq status -75 received
[ 5052.507546] usb 1-2: input irq status -75 received
[ 5052.515545] usb 1-2: input irq status -75 received
26
```

#### 5. Parámetros de arranque actuales, Lockdown, kexec y LSM activos
```bash
cat /proc/cmdline
cat /sys/kernel/security/lockdown 2>/dev/null || echo "lockdown no expuesto"
cat /proc/sys/kernel/kexec_load_disabled 2>/dev/null || echo "kexec_load_disabled no expuesto"
cat /sys/kernel/security/lsm 2>/dev/null || echo "lsm no expuesto"
```
```
BOOT_IMAGE=/boot/vmlinuz-6.12.117+deb13-amd64 root=UUID=885ee902-46eb-4cff-a3f3-dc5524d87d5c ro quiet splash
[none] integrity confidentiality
0
lockdown,capability,landlock,yama,apparmor,tomoyo,bpf,ipe,ima,evm
```

#### 6. Módulos cargados fuera del árbol principal (tainted)
```bash
cat /proc/sys/kernel/tainted
```
```
0
```

---

> Notas finales, si no se ve output, es porque algun package no tengo jejej, capaz hasta sale el "no existe esa madre" como output.