# OrangeFox Recovery for the Samsung Galaxy A01 (`a01q`)

Unofficial OrangeFox device tree (`fox_12.1` branch) for the
**SM-A015M / SM-A015M/DS**.

> **Not tested on a device yet.** The recovery program reached its main screen
> in an emulator with a simulated 720×1520 display. Touch, USB, brightness and
> writing to partitions can only be tested on the phone.

| | |
|---|---|
| SoC | SDM439 (`msm8937`) |
| Kernel, DTB and DTBO | Unmodified, from the stock `A015MUBS5CWI3` recovery |
| Userspace | arm64, on the stock arm64 4.9 kernel |
| Display | 720×1520 with a center notch |
| Image | Boot header v2, 64 MB partition |

The stock kernel is used because it already has the drivers for every display and
touch variant of this phone.

## Limitations

- **Encrypted `/data` cannot be opened.** There is no decryption support. Internal
  storage is only available after *Format Data*, which erases everything. To
  install ROMs, use an SD card, a USB OTG drive or `adb sideload`.
- Once the ROM boots it encrypts `/data` again, and the recovery can no longer
  see internal storage.
- Dynamic partitions (`system`, `vendor`, `product`, `odm`) are read-only. Write
  to them with a ROM zip or through fastbootd.

## Building

1. Get the OrangeFox `fox_12.1` source with
   [orangefox_sync.sh](https://gitlab.com/OrangeFox/sync).
2. From the top of the source, clone this tree:

   ```bash
   git clone -b fox_12.1 https://github.com/zanfss0/android_device_samsung_a01q-orangefox device/samsung/a01q
   ```

3. Extract the kernel, DTB and DTBO from the stock recovery. Samsung's binaries
   are not included here:

   ```bash
   python3 device/samsung/a01q/tools/extract-stock.py recovery.img
   ```

   `recovery.img` is inside the firmware's `AP_*.tar.md5`. If it is compressed,
   run `lz4 -d recovery.img.lz4` first.
4. Build:

   ```bash
   export FOX_BUILD_DEVICE=a01q
   source build/envsetup.sh
   lunch twrp_a01q-eng
   mka adbd recoveryimage
   ```

The images are written to `out/target/product/a01q/`. After changing
`BoardConfig.mk`, run `mka installclean` before building again, otherwise the
ramdisk may keep old libraries.

The bootloader always loads the ramdisk at `0x83600000`, which limits the
compressed ramdisk to 38,797,312 bytes. The build fails if it is larger.

## Installing

1. Back up your data. Unlocking the bootloader **erases everything** and
   permanently trips Knox.
2. Keep the full official firmware and Odin ready so you can go back.
3. With the bootloader unlocked, use Odin's **AP** slot to flash a tar containing
   `recovery.img` and a `vbmeta.img` with verification disabled. Turn off
   **Auto Reboot**.
4. Leave download mode and boot straight into recovery with **Volume Up + Power**.
   If Android starts first, it may restore the stock recovery.
5. Before anything else, back up EFS, Sec EFS, Modemst1/2 and Persist to an SD
   card. They hold the IMEI and calibration data. Never share them.

If something fails, `/tmp/recovery.log` shows what happened
(`adb pull /tmp/recovery.log`).

## Credits

- OrangeFox and TeamWin
- The OrangeFoxRecovery, Samsung-SDM439, brigudav and Zhenya-3415 trees for
  SDM439/a01q, used as references

---

Made with **Anthropic Claude Opus 5.6**.
