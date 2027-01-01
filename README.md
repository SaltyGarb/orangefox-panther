# OrangeFox device tree for Meta Quest 3S (`panther`) — WIP

Host: `orangefox_panther/device/oculus/panther/`

Everything in `BoardConfig.mk`, `recovery.fstab`, `init.recovery.panther.rc`, and
`modules.load.recovery` is derived from the **physical** device
(`4183210031400610`, Android 14, kernel `5.10.252-ge3ce31dc3774`, VNDK 34).

## Architecture (critical)
- Panther has **no dedicated `recovery` partition**. It uses recovery-as-boot:
  - `boot_a` (96 MiB, header v4) = kernel + generic ramdisk → **OrangeFox `recovery.img` flashes here**
  - `vendor_boot_a` (96 MiB, header v4) = DTB + vendor ramdisk (`msm_drm.ko`, `modules.load.recovery`, `adb_debug.prop`, `fstab.panther`) → **stay stock**
- OrangeFox `recovery.img` must include the kernel (or reference prebuilt kernel from `boot_a_stock.img`), unlike GKI devices with `BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE=true`.
- FBE: `fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized+wrappedkey_v0`, `keydirectory=/metadata/vold/metadata_encryption`; `/vision` uses `/metadata/vold/vision_encryption`.
- AIDL KeyMint / VNDK 34 → use OrangeFox `fox_14.1` branch (`orangefox_sync.sh --branch 14.1`).

## Proven building blocks (RECOVERY_ROOT_ACHIEVED.md)
- `recovery/root/sepolicy` = stock recovery sepolicy + AOSP `recovery_only`
  `adbd` rules + `shell/su` transitions + `permissive shell`, `permissive su`
  (generated with `/data/adb/magisk/magiskpolicy`).
- `recovery/root/system/bin/su` = static `minisu3` (NDK r30, `6755` setuid root).
- Working recovery-lite image: `backup_20261231/boot_recovery_permissive.img`
  (`04a5339e…`): `adb reboot recovery` → `adb shell su -c id` = `uid=0(root)`,
  raw block `dd` works.

## Next steps to a working OrangeFox GUI
1. Sync `fox_14.1` (~85 GB disk, hours; needs `repo`).
2. Build `twrp_panther-eng` with this device tree; resolve Soong/board flags.
3. Bring up OrangeFox `minuitwrp`/GUI on `msm_drm.ko` + `fb`/DRM (our stock recovery already sets `/sys/class/backlight/panel0-backlight/brightness 127`).
4. Add FBE decryption via `/vendor/bin/hw/android.hardware.security.keymint-service-qti` + `keystore2` from stock `system`/`vendor` (avoid blocking `waitForService`).
5. Validate backup/restore of `metadata`, `userdata`, `vision`, and dynamic partitions.

## Safety
Only flash `boot_a` with unlocked bootloader (`0x6017`, count `0`). Never flash
`xbl`/`abl`/`tz`/`hyp`/`devinfo`; never relock while running custom recovery.
Known-good restore: `fastboot flash boot_a backup_20261231/by-name/boot_a.img`.
