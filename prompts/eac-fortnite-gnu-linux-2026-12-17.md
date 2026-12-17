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

`fastfetch -s os:kernel:de:wm:cpu:gpu:memory:disk:display --logo none`:
```
OS: Debian GNU/Linux 13 (trixie) x86_64
Kernel: Linux 6.12.121+deb13-amd64
DE: KDE Plasma 6.3.6
WM: KWin (Wayland)
CPU: AMD Ryzen 5 3500X (6) @ 4.12 GHz
GPU: AMD Radeon RX 6400 [Discrete]
Memory: 6.78 GiB / 15.55 GiB (44%)
Disk (/): 190.35 GiB / 271.53 GiB (70%) - ext4
Disk (/media/public/500gb-games-ext4): 310.96 GiB / 445.68 GiB (70%) - ext4
Disk (/media/public/500gb-games-ntfs): 278.79 GiB / 500.00 GiB (56%) - ntfs3
Disk (/media/public/SSD-256): 187.58 GiB / 238.46 GiB (79%) - exfat
Display (MSI MP223): 1920x1080 @ 100 Hz in 21" [External]
```

Pa salir de dudas de firmas locas:
```

sudo dkms status; mokutil --list-enrolled
echo "=== KERNEL SIGNATURE ==="

sudo sbverify --list "/boot/vmlinuz-$(uname -r)" 2>&1

echo "=== DKMS ==="

sudo dkms status 2>&1

echo "=== LOADED EXTERNAL MODULES ==="

lsmod
cat /proc/sys/kernel/tainted

echo "=== MODULE SIGNERS ==="

for module in $(lsmod | awk 'NR>1 {print $1}'); do
    signer=$(modinfo -F signer "$module" 2>/dev/null)
    if [ -n "$signer" ]; then
        printf  '%-35s %s
' "$module" "$signer"
    fi
done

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
=== KERNEL SIGNATURE ===
signature 1
image signature issuers:
 - /CN=Debian Secure Boot CA
image signature certificates:
 - subject: /CN=Debian Secure Boot Signer 2022 - linux
   issuer:  /CN=Debian Secure Boot CA
=== DKMS ===
v4l2loopback/0.15.0: added
=== LOADED EXTERNAL MODULES ===
Module                  Size  Used by
ufs                   102400  0
qnx4                   12288  0
hfsplus               155648  0
hfs                    86016  0
cdrom                  81920  2 hfsplus,hfs
minix                  53248  0
msdos                  16384  0
jfs                   245760  0
nls_ucs2_utils          8192  1 jfs
xfs                  2605056  0
dm_mod                221184  0
ccm                    20480  9
exfat                 110592  1
snd_seq_dummy          12288  0
snd_hrtimer            12288  1
snd_seq               110592  7 snd_seq_dummy
xt_conntrack           12288  1
xt_MASQUERADE          16384  1
nf_conntrack_netlink    61440  0
xfrm_user              69632  1
xfrm_algo              16384  1 xfrm_user
xt_addrtype            12288  2
nft_compat             24576  4
br_netfilter           36864  0
nft_masq               12288  2
nft_chain_nat          12288  5
nf_nat                 65536  3 nft_masq,nft_chain_nat,xt_MASQUERADE
nf_conntrack          208896  5 xt_conntrack,nf_nat,nf_conntrack_netlink,nft_masq,xt_MASQUERADE
nf_defrag_ipv6         24576  1 nf_conntrack
nf_defrag_ipv4         12288  1 nf_conntrack
bridge                393216  1 br_netfilter
stp                    12288  1 bridge
llc                    16384  2 bridge,stp
nf_tables             368640  88 nft_compat,nft_masq,nft_chain_nat
uhid                   20480  1
rfcomm                106496  18
cmac                   12288  3
algif_hash             12288  1
algif_skcipher         12288  1
af_alg                 36864  6 algif_hash,algif_skcipher
overlay               217088  0
at24                   28672  0
ee1004                 16384  0
spd5118                12288  0
ntfs3                 315392  1
bnep                   36864  2
binfmt_misc            28672  1
nls_ascii              12288  1
nls_cp437              16384  1
vfat                   24576  1
fat                   102400  2 msdos,vfat
iwlmvm                651264  0
intel_rapl_msr         20480  0
intel_rapl_common      53248  1 intel_rapl_msr
mac80211             1458176  1 iwlmvm
edac_mce_amd           28672  0
kvm_amd               221184  0
snd_hda_codec_realtek   225280  1
libarc4                12288  1 mac80211
snd_hda_codec_generic   114688  1 snd_hda_codec_realtek
snd_hda_scodec_component    20480  1 snd_hda_codec_realtek
kvm                  1409024  1 kvm_amd
snd_hda_codec_hdmi     98304  1
snd_usb_audio         520192  1
iwlwifi               581632  1 iwlmvm
snd_hda_intel          61440  4
snd_intel_dspcfg       40960  1 snd_hda_intel
snd_intel_sdw_acpi     16384  1 snd_intel_dspcfg
btusb                  81920  0
snd_usbmidi_lib        53248  1 snd_usb_audio
snd_hda_codec         217088  4 snd_hda_codec_generic,snd_hda_codec_hdmi,snd_hda_intel,snd_hda_codec_realtek
btrtl                  36864  1 btusb
snd_rawmidi            53248  1 snd_usbmidi_lib
btintel                69632  1 btusb
irqbypass              12288  1 kvm
snd_seq_device         16384  2 snd_seq,snd_rawmidi
snd_hda_core          147456  5 snd_hda_codec_generic,snd_hda_codec_hdmi,snd_hda_intel,snd_hda_codec,snd_hda_codec_realtek
btbcm                  24576  1 btusb
crct10dif_pclmul       12288  1
mc                     94208  1 snd_usb_audio
btmtk                  32768  1 btusb
ghash_clmulni_intel    16384  0
snd_hwdep              20480  2 snd_usb_audio,snd_hda_codec
sha512_ssse3           53248  0
cfg80211             1404928  3 iwlmvm,iwlwifi,mac80211
sha256_ssse3           32768  0
snd_pcm               188416  6 snd_hda_codec_hdmi,snd_hda_intel,snd_usb_audio,snd_hda_codec,snd_hda_core
bluetooth            1114112  44 btrtl,btmtk,btintel,btbcm,bnep,btusb,rfcomm
sha1_ssse3             32768  0
aesni_intel           122880  10
snd_timer              53248  3 snd_seq,snd_hrtimer,snd_pcm
snd                   155648  24 snd_hda_codec_generic,snd_seq,snd_seq_device,snd_hda_codec_hdmi,snd_hwdep,snd_hda_intel,snd_usb_audio,snd_usbmidi_lib,snd_hda_codec,snd_hda_codec_realtek,snd_timer,snd_pcm,snd_rawmidi
gf128mul               16384  1 aesni_intel
crypto_simd            16384  1 aesni_intel
soundcore              16384  1 snd
wmi_bmof               12288  0
cryptd                 28672  3 crypto_simd,ghash_clmulni_intel
gigabyte_wmi           12288  0
rapl                   20480  0
pcspkr                 12288  0
k10temp                12288  0
ccp                   163840  1 kvm_amd
ecdh_generic           16384  2 bluetooth
rfkill                 40960  9 iwlmvm,bluetooth,cfg80211
joydev                 24576  0
sg                     45056  0
evdev                  28672  14
msr                    12288  0
i2c_dev                28672  0
parport_pc             40960  0
ppdev                  24576  0
lp                     20480  0
parport                81920  3 parport_pc,lp,ppdev
efi_pstore             12288  0
configfs               69632  1
nfnetlink              20480  5 nft_compat,nf_conntrack_netlink,nf_tables
ip_tables              28672  0
x_tables               53248  5 xt_conntrack,nft_compat,xt_addrtype,ip_tables,xt_MASQUERADE
autofs4                61440  2
ext4                 1146880  2
mbcache                16384  1 ext4
jbd2                  200704  1 ext4
btrfs                2162688  0
blake2b_generic        24576  0
raid10                 77824  0
raid456               200704  0
async_raid6_recov      20480  1 raid456
async_memcpy           16384  2 raid456,async_raid6_recov
async_pq               16384  2 raid456,async_raid6_recov
async_xor              16384  3 async_pq,raid456,async_raid6_recov
async_tx               16384  5 async_pq,async_memcpy,async_xor,raid456,async_raid6_recov
xor                    20480  2 async_xor,btrfs
raid6_pq              122880  4 async_pq,btrfs,raid456,async_raid6_recov
libcrc32c              12288  6 nf_conntrack,nf_nat,btrfs,nf_tables,xfs,raid456
crc32c_generic         12288  0
raid1                  61440  0
raid0                  28672  0
md_mod                233472  4 raid1,raid10,raid0,raid456
bochs                  16384  0
drm_vram_helper        28672  1 bochs
amdgpu              14516224  70
drm_buddy              12288  1 amdgpu
amdxcp                 12288  1 amdgpu
drm_exec               12288  1 amdgpu
gpu_sched              65536  1 amdgpu
video                  81920  1 amdgpu
hid_generic            12288  0
i2c_algo_bit           16384  1 amdgpu
drm_suballoc_helper    12288  1 amdgpu
drm_display_helper    274432  1 amdgpu
cec                    69632  1 drm_display_helper
usbhid                 77824  0
rc_core                73728  1 cec
hid                   262144  3 usbhid,hid_generic,uhid
drm_ttm_helper         16384  4 bochs,drm_vram_helper,amdgpu
sd_mod                 81920  3
ttm                   102400  3 drm_vram_helper,amdgpu,drm_ttm_helper
drm_kms_helper        253952  5 bochs,drm_vram_helper,drm_display_helper,amdgpu,drm_ttm_helper
ahci                   53248  3
r8169                 126976  0
libahci                61440  1 ahci
xhci_pci               24576  0
drm                   774144  38 gpu_sched,drm_kms_helper,drm_exec,bochs,drm_vram_helper,drm_suballoc_helper,drm_display_helper,drm_buddy,amdgpu,drm_ttm_helper,ttm,amdxcp
xhci_hcd              364544  1 xhci_pci
libata                471040  2 libahci,ahci
realtek                49152  1
sp5100_tco             20480  0
mdio_devres            12288  1 r8169
nvme                   61440  2
watchdog               49152  1 sp5100_tco
libphy                237568  3 r8169,mdio_devres,realtek
usbcore               413696  7 xhci_hcd,snd_usb_audio,usbhid,snd_usbmidi_lib,btmtk,btusb,xhci_pci
i2c_piix4              28672  0
scsi_mod              331776  3 sd_mod,libata,sg
crc16                  12288  3 bluetooth,amdgpu,ext4
nvme_core             225280  3 nvme
i2c_smbus              16384  1 i2c_piix4
crc32_pclmul           12288  0
crc32c_intel           16384  5
scsi_common            16384  4 scsi_mod,sd_mod,libata,sg
usb_common             16384  2 xhci_hcd,usbcore
nvme_auth              24576  1 nvme_core
wmi                    28672  3 video,gigabyte_wmi,wmi_bmof
gpio_amdpt             16384  0
gpio_generic           20480  1 gpio_amdpt
button                 24576  0
efivarfs               28672  1
0
=== MODULE SIGNERS ===
```


#### 1. Motherboard, fabricante, modelo y versión de BIOS/UEFI
`sudo dmidecode -t baseboard -t bios`:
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
`lscpu`:
```
Arquitectura:                             x86_64
modo(s) de operación de las CPUs:         32-bit, 64-bit
Tamaños de las direcciones:               43 bits physical, 48 bits virtual
Orden de los bytes:                       Little Endian
CPU(s):                                   6
Lista de la(s) CPU(s) en línea:           0-5
ID de fabricante:                         AuthenticAMD
Nombre del modelo:                        AMD Ryzen 5 3500X 6-Core Processor
Familia de CPU:                           23
Modelo:                                   113
Hilo(s) de procesamiento por núcleo:      1
Núcleo(s) por «socket»:                   6
«Socket(s)»:                              1
Revisión:                                 0
Aumento de frecuencia:                    activada
CPU(s) factor de escala MHz:              91%
CPU MHz máx.:                             4120.0000
CPU MHz mín.:                             550.0000
BogoMIPS:                                 7186.43
Indicadores:                              fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ht syscall nx mmxext fxsr_opt pdpe1gb rdtscp lm constant_tsc rep_good nopl xtopology nonstop_tsc cpuid extd_apicid aperfmperf rapl pni pclmulqdq monitor ssse3 fma cx16 sse4_1 sse4_2 x2apic movbe popcnt aes xsave avx f16c rdrand lahf_lm cmp_legacy svm extapic cr8_legacy abm sse4a misalignsse 3dnowprefetch osvw ibs skinit wdt tce topoext perfctr_core perfctr_nb bpext perfctr_llc mwaitx cpb cat_l3 cdp_l3 hw_pstate ssbd mba ibpb stibp vmmcall fsgsbase bmi1 avx2 smep bmi2 cqm rdt_a rdseed adx smap clflushopt clwb sha_ni xsaveopt xsavec xgetbv1 cqm_llc cqm_occup_llc cqm_mbm_total cqm_mbm_local clzero irperf xsaveerptr rdpru wbnoinvd arat npt lbrv svm_lock nrip_save tsc_scale vmcb_clean flushbyasid decodeassists pausefilter pfthreshold avic v_vmsave_vmload vgif v_spec_ctrl umip rdpid overflow_recov succor smca sev sev_es
Virtualización:                           AMD-V
Caché L1d:                                192 KiB (6 instancias)
Caché L1i:                                192 KiB (6 instancias)
Caché L2:                                 3 MiB (6 instancias)
Caché L3:                                 32 MiB (2 instancias)
Modo(s) NUMA:                             1
CPU(s) del nodo NUMA 0:                   0-5
Vulnerabilidad Gather data sampling:      Not affected
Vulnerabilidad Indirect target selection: Not affected
Vulnerabilidad Itlb multihit:             Not affected
Vulnerabilidad L1tf:                      Not affected
Vulnerabilidad Mds:                       Not affected
Vulnerabilidad Meltdown:                  Not affected
Vulnerabilidad Mmio stale data:           Not affected
Vulnerabilidad Reg file data sampling:    Not affected
Vulnerabilidad Retbleed:                  Mitigation; untrained return thunk; SMT disabled
Vulnerabilidad Spec rstack overflow:      Mitigation; SMT disabled
Vulnerabilidad Spec store bypass:         Mitigation; Speculative Store Bypass disabled via prctl
Vulnerabilidad Spectre v1:                Mitigation; usercopy/swapgs barriers and __user pointer sanitization
Vulnerabilidad Spectre v2:                Mitigation; Retpolines; IBPB conditional; STIBP disabled; RSB filling; PBRSB-eIBRS Not affected; BHI Not affected
Vulnerabilidad Srbds:                     Not affected
Vulnerabilidad Tsa:                       Not affected
Vulnerabilidad Tsx async abort:           Not affected
Vulnerabilidad Vmscape:                   Mitigation; IBPB before exit to userspace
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
crw-rw---- 1 tss root  10,   224 dic 17 01:30 /dev/tpm0
crw-rw---- 1 tss tss  253, 65536 dic 17 01:30 /dev/tpmrm0
```

#### 4. Estado de IOMMU en el kernel y grupos IOMMU
```bash

sudo dmesg | head -n 20
find /sys/kernel/iommu_groups/ -maxdepth 1 2>/dev/null | wc -l

```
```
[ 5117.957424] usb 1-2: input irq status -75 received
[ 5117.965423] usb 1-2: input irq status -75 received
[ 5117.973423] usb 1-2: input irq status -75 received
[ 5117.981421] usb 1-2: input irq status -75 received
[ 5117.989424] usb 1-2: input irq status -75 received
[ 5117.997422] usb 1-2: input irq status -75 received
[ 5118.005422] usb 1-2: input irq status -75 received
[ 5118.013421] usb 1-2: input irq status -75 received
[ 5118.021421] usb 1-2: input irq status -75 received
[ 5118.029421] usb 1-2: input irq status -75 received
[ 5118.037423] usb 1-2: input irq status -75 received
[ 5118.045421] usb 1-2: input irq status -75 received
[ 5118.053422] usb 1-2: input irq status -75 received
[ 5118.061419] usb 1-2: input irq status -75 received
[ 5118.069419] usb 1-2: input irq status -75 received
[ 5118.077420] usb 1-2: input irq status -75 received
[ 5118.085419] usb 1-2: input irq status -75 received
[ 5118.093417] usb 1-2: input irq status -75 received
[ 5118.101416] usb 1-2: input irq status -75 received
[ 5118.109416] usb 1-2: input irq status -75 received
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
BOOT_IMAGE=/boot/vmlinuz-6.12.121+deb13-amd64 root=UUID=885ee902-46eb-4cff-a3f3-dc5524d87d5c ro quiet splash lockdown=integrity amd_iommu=on iommu.passthrough=0 sysctl.kernel.kexec_load_disabled=1
none [integrity] confidentiality
1
lockdown,capability,landlock,yama,apparmor,tomoyo,bpf,ipe,ima,evm
```

#### 6. Módulos cargados fuera del árbol principal (tainted)
`cat /proc/sys/kernel/tainted`
```
0
```

#### 7. UEFI y Secure Boot
```bash

[ -d /sys/firmware/efi ] && echo "UEFI: YES" || echo "UEFI: NO"

mokutil --sb-state 2>&1
sudo efibootmgr -v 2>&1

```
```
UEFI: YES
SecureBoot disabled
Platform is in Setup Mode
BootCurrent: 0006
Timeout: 1 seconds
BootOrder: 0006,0000,0014,0010,0011,0013
Boot0000* Windows Boot Manager	HD(1,GPT,ae65b9be-c3d0-4d56-9fb6-bb6c0b889a4a,0x800,0x32000)/File(FI\MICROSOFT\BOOT\BOOTMGFW.EFI)57494e444f5753000100000088000000780000004200430044004f0042004a004500430054003d007b00390064006500610038003600320063002d0035006300640064002d0034006500370030002d0061006300630031002d006600330032006200330034003400640034003700390035007d00000061000100000010000000040000007fff0400
      dp: 04 01 2a 00 01 00 00 00 00 08 00 00 00 00 00 00 00 20 03 00 00 00 00 00 be b9 65 ae d0 c3 56 4d 9f b6 bb 6c 0b 88 9a 4a 02 02 / 04 04 46 00 5c 00 45 00 46 00 49 00 5c 00 4d 00 49 00 43 00 52 00 4f 00 53 00 4f 00 46 00 54 00 5c 00 42 00 4f 00 4f 00 54 00 5c 00 42 00 4f 00 4f 00 54 00 4d 00 47 00 46 00 57 00 2e 00 45 00 46 00 49 00 00 00 / 7f ff 04 00
    data: 57 49 4e 44 4f 57 53 00 01 00 00 00 88 00 00 00 78 00 00 00 42 00 43 00 44 00 4f 00 42 00 4a 00 45 00 43 00 54 00 3d 00 7b 00 39 00 64 00 65 00 61 00 38 00 36 00 32 00 63 00 2d 00 35 00 63 00 64 00 64 00 2d 00 34 00 65 00 37 00 30 00 2d 00 61 00 63 00 63 00 31 00 2d 00 66 00 33 00 32 00 62 00 33 00 34 00 34 00 64 00 34 00 37 00 39 00 35 00 7d 00 00 00 61 00 01 00 00 00 10 00 00 00 04 00 00 00 7f ff 04 00
Boot0006* debian	HD(1,GPT,ae65b9be-c3d0-4d56-9fb6-bb6c0b889a4a,0x800,0x32000)/File(FI\DEBIAN\SHIMX64.EFI)
      dp: 04 01 2a 00 01 00 00 00 00 08 00 00 00 00 00 00 00 20 03 00 00 00 00 00 be b9 65 ae d0 c3 56 4d 9f b6 bb 6c 0b 88 9a 4a 02 02 / 04 04 34 00 5c 00 45 00 46 00 49 00 5c 00 44 00 45 00 42 00 49 00 41 00 4e 00 5c 00 53 00 48 00 49 00 4d 00 58 00 36 00 34 00 2e 00 45 00 46 00 49 00 00 00 / 7f ff 04 00
Boot0010* P3-256	BBS(HD,,0x0)0000424f
      dp: 05 01 09 00 02 00 00 00 00 / 7f ff 04 00
    data: 00 00 42 4f
Boot0011* WALRAM 512G	BBS(HD,,0x0)0000424f
      dp: 05 01 09 00 02 00 00 00 00 / 7f ff 04 00
    data: 00 00 42 4f
Boot0013* Fanxiang S101 1TB	BBS(HD,,0x0)0000424f
      dp: 05 01 09 00 02 00 00 00 00 / 7f ff 04 00
    data: 00 00 42 4f
Boot0014* debian	HD(1,GPT,ae65b9be-c3d0-4d56-9fb6-bb6c0b889a4a,0x800,0x32000)/File(FI\DEBIAN\GRUBX64.EFI)0000424f
      dp: 04 01 2a 00 01 00 00 00 00 08 00 00 00 00 00 00 00 20 03 00 00 00 00 00 be b9 65 ae d0 c3 56 4d 9f b6 bb 6c 0b 88 9a 4a 02 02 / 04 04 34 00 5c 00 45 00 46 00 49 00 5c 00 44 00 45 00 42 00 49 00 41 00 4e 00 5c 00 47 00 52 00 55 00 42 00 58 00 36 00 34 00 2e 00 45 00 46 00 49 00 00 00 / 7f ff 04 00
    data: 00 00 42 4f
```

#### 8. TPM y Measured Boot
```bash

echo "=== TPM ==="

ls -l /dev/tpm* 2>&1
sudo tpm2_getcap properties-fixed 2>&1

echo "=== TPM EVENT LOG ==="

if [ -r /sys/kernel/security/tpm0/binary_bios_measurements ]; then
    sudo tpm2_eventlog /sys/kernel/security/tpm0/binary_bios_measurements 2>&1
else
    echo "TPM EVENT LOG NOT AVAILABLE"
fi

echo "=== TPM PCR ==="

sudo tpm2_pcrread sha256:0,2,4,7,14 2>&1

```
```
=== TPM ===
crw-rw---- 1 tss root  10,   224 dic 17 01:30 /dev/tpm0
crw-rw---- 1 tss tss  253, 65536 dic 17 01:30 /dev/tpmrm0
TPM2_PT_FAMILY_INDICATOR:
  raw: 0x322E3000
  value: "2.0"
TPM2_PT_LEVEL:
  raw: 0
TPM2_PT_REVISION:
  raw: 0x8A
  value: 1.38
TPM2_PT_DAY_OF_YEAR:
  raw: 0x3D
TPM2_PT_YEAR:
  raw: 0x7E2
TPM2_PT_MANUFACTURER:
  raw: 0x414D4400
  value: "AMD"
TPM2_PT_VENDOR_STRING_1:
  raw: 0x414D4400
  value: "AMD"
TPM2_PT_VENDOR_STRING_2:
  raw: 0x0
  value: ""
TPM2_PT_VENDOR_STRING_3:
  raw: 0x0
  value: ""
TPM2_PT_VENDOR_STRING_4:
  raw: 0x0
  value: ""
TPM2_PT_VENDOR_TPM_TYPE:
  raw: 0x1
TPM2_PT_FIRMWARE_VERSION_1:
  raw: 0x30057
TPM2_PT_FIRMWARE_VERSION_2:
  raw: 0x5
TPM2_PT_INPUT_BUFFER:
  raw: 0x400
TPM2_PT_HR_TRANSIENT_MIN:
  raw: 0x6
TPM2_PT_HR_PERSISTENT_MIN:
  raw: 0x2
TPM2_PT_HR_LOADED_MIN:
  raw: 0x3
TPM2_PT_ACTIVE_SESSIONS_MAX:
  raw: 0x40
TPM2_PT_PCR_COUNT:
  raw: 0x18
TPM2_PT_PCR_SELECT_MIN:
  raw: 0x3
TPM2_PT_CONTEXT_GAP_MAX:
  raw: 0xFF
TPM2_PT_NV_COUNTERS_MAX:
  raw: 0x0
TPM2_PT_NV_INDEX_MAX:
  raw: 0x800
TPM2_PT_MEMORY:
  raw: 0x6
TPM2_PT_CLOCK_UPDATE:
  raw: 0x1000
TPM2_PT_CONTEXT_HASH:
  raw: 0xB
TPM2_PT_CONTEXT_SYM:
  raw: 0x6
TPM2_PT_CONTEXT_SYM_SIZE:
  raw: 0x100
TPM2_PT_ORDERLY_COUNT:
  raw: 0xFF
TPM2_PT_MAX_COMMAND_SIZE:
  raw: 0x1000
TPM2_PT_MAX_RESPONSE_SIZE:
  raw: 0x1000
TPM2_PT_MAX_DIGEST:
  raw: 0x20
TPM2_PT_MAX_OBJECT_CONTEXT:
  raw: 0x6D0
TPM2_PT_MAX_SESSION_CONTEXT:
  raw: 0xFC
TPM2_PT_PS_FAMILY_INDICATOR:
  raw: 0x322E3000
TPM2_PT_PS_LEVEL:
  raw: 0x0
TPM2_PT_PS_REVISION:
  raw: 0x105
TPM2_PT_PS_DAY_OF_YEAR:
  raw: 0x3D
TPM2_PT_PS_YEAR:
  raw: 0x7E2
TPM2_PT_SPLIT_MAX:
  raw: 0x80
TPM2_PT_TOTAL_COMMANDS:
  raw: 0x6E
TPM2_PT_LIBRARY_COMMANDS:
  raw: 0x6D
TPM2_PT_VENDOR_COMMANDS:
  raw: 0x1
TPM2_PT_NV_BUFFER_MAX:
  raw: 0x400
TPM2_PT_MODES:
  raw: 0x0
=== TPM EVENT LOG ===
TPM EVENT LOG NOT AVAILABLE
=== TPM PCR ===
  sha256:
    0 : 0x029C7C94670021CCA09F3363056CA06336DD223C52DED0B403F28E08BBB90100
    2 : 0x3D458CFE55CC03EA1F443F1562BEEC8DF51C75E14A9FCF9A7234A13F198E7969
    4 : 0x042DC91EBD63AECE11CB408341957EECBF2B8CDB11957A86EB9EE4CA48FE0FFD
    7 : 0xD304083B7AB77AB7EB0B9DCBBF23076BF6E8DC1329891EBC643C15CFA4A9B9AC
    14: 0x1DD2C3C78E629AD7ECC3789C06F7B41FEAF3CC9A6D5EE4256E41C64C89910F22
```

#### 9. Requisitos de kernel (lockdown/kexec/LSM/IOMMU)
```bash

echo "=== KERNEL REQUIREMENTS ==="

cat /proc/cmdline

cat /sys/kernel/security/lockdown 2>&1

cat /proc/sys/kernel/kexec_load_disabled 2>&1

cat /sys/kernel/security/lsm 2>&1

echo "=== IOMMU ==="

find /sys/kernel/iommu_groups/ -maxdepth 1 -type d 2>/dev/null | wc -l

```
```
=== KERNEL REQUIREMENTS ===
BOOT_IMAGE=/boot/vmlinuz-6.12.121+deb13-amd64 root=UUID=885ee902-46eb-4cff-a3f3-dc5524d87d5c ro quiet splash lockdown=integrity amd_iommu=on iommu.passthrough=0 sysctl.kernel.kexec_load_disabled=1
none [integrity] confidentiality
1
lockdown,capability,landlock,yama,apparmor,tomoyo,bpf,ipe,ima,evm=== IOMMU ===
26
```

#### 10. Llaves MOK enrolladas
`sudo mokutil --list-enrolled 2>&1`
```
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

---

> Notas finales, si no se ve output, es porque algun package no tengo jejej, capaz hasta sale el "no existe esa madre" como output.
