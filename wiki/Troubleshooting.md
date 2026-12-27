# Live chat [matrix](https://matrix.to/#/#dcs-on-linux:matrix.org) community for any and all questions
#### contents:
- [Troubleshooting steps](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#troubleshooting-steps)
- [Troubleshooting resources](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#troubleshooting-resources)
- [Performance tuning](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#performance-tuning)
- [Lutris issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#lutris-install-issues)
- [Wine issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#wine-install-issues)
- [DXVK issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#dxvk-issues)
- [Steam issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#steam-install-issues)
- [Joystick issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#joystick-issues)
- [Headtracking issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#headtracking-issues)
- [SRS issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#srs-issues)
- [Linux issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#linux-issues)
- [DCS issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#dcs-issues)
- [AMD issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#amd-issues)
- [NVidia issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#nvidia-issues)
- [VR issues](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#vr-issues)


# Troubleshooting steps
> [!important]
> - search this page for known issues and their workarounds/resolutions
> - confirm you are within the requirements listed below
> - check your dcs.log (and other log files), it can often be helpful if an issue is 100% repeatable
> - ensure your fstab mount uses ``defaults`` for the drive you are installing to, several issues can be avoided by properly mounting your drive
> - ensure your settings match requirements below: use a known working runner, check for required launch args and required dependencies
> - check this page for issues that seem similar or identical to yours 
> - if your issue isnt listed in this page and you ask for help in the [matrix](https://matrix.to/#/#dcs-on-linux:matrix.org) or git issues, please provide your install method (helper, lutris, steam, etc) and the respective log files with a description of your problem. 


## known working runners:
#### Lutris / Wine
- proton 11.0 for VR and flatscreen via lutris
- Proton 9.27 GE for flatscreen via lutris
- wine 9.0 - 10.2 Stable or Staging
- wine 10.3 - 11.4 Staging
- wine 11.8 - 11.10 Stable or Staging
#### Steam
- Proton Experimental (2025/07/27)

## known broken runners:
- wine 10.3 - 11.4 Stable ([debugger issue](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#20250121-fails-to-launch-the-updater-with-a-debugger-has-been-found-running-in-your-system-please-unload-it-from-memory-and-restart-your-program))
- wine 11.5 - 11.7 Stable and Staging ([debugger issue](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#20250121-fails-to-launch-the-updater-with-a-debugger-has-been-found-running-in-your-system-please-unload-it-from-memory-and-restart-your-program))
- most of proton 10 ([debugger issue](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#20250121-fails-to-launch-the-updater-with-a-debugger-has-been-found-running-in-your-system-please-unload-it-from-memory-and-restart-your-program))


## current required launch arguments
- ``WINE_SIMULATE_WRITECOPY=1`` for F4's ``hbui.exe`` to work correctly
- ``WINEDLLOVERRIDES='wbemprox=n'`` for .. some reason. [ED claims](https://www.digitalcombatsimulator.com/en/support/faq/SteamDeck/) this is required. If you know why, ping a maintainer or open a PR/git issue.

## current required dependencies
- ``corefonts``
- ``tahoma`` for launcher window, thanks [bwRavencl](https://github.com/ValveSoftware/Proton/issues/1722#issuecomment-8108647010)
- ``xact_x64``
- ``d3dcompiler_47``
- ``vcrun2022``
- ``vcrun2015`` for mig-29 FF
- ``dxvk``

## Logs
- dcs: ``drive_c/users/$USERNAME/Saved Games/DCS World/Logs/dcs.log``
- dcs updater: ``drive_c/Program Files/Eagle Dynamics/DCS World/autoupdate_log.txt``
- helper scripts: ``~/.local/state/dcs-on-linux``
- proton: set env vars ``PROTON_LOG=1`` and ``PROTON_LOG_DIR=$path-to-desired-directory/`` to dump to said location

## How to read dcs.log files
- crashes of dcs will almost always be caught in dcs.log, with the exceptions of some mods. uninstall all mods to confirm the crash is not the fault of an un-updated mod and produce clean log files.
- DCS logs have three main ways to troubleshoot the issue:
- 1: stacktrace: after the line ``try to write dump information`` you will be given some information. If it points directly at a .lua file, that is the issue.
- 2: context before the stacktrace: in cases where the stacktrace information is generic, checking what happened right before the crash is helpful. For example, if the last line before the game crashed was something like ``loading "VoiceChat":``, its a safe bet voicechat, or possibly the thing that would load right after it, is at fault
- 3: omissions of typical information: A normal launch of the game is expected to have all the normal log entries. Missing those entires indicates a problem. For example, mounting the dcs drive with ``noatime`` will fail to load options.lua, which later results in concatenating a nil value for render distances, presumably that value from options.lua. In the log file, this manifests as a lack of the options.lua logging entry. Having a working clients log file to check against can be very helpful in this

## required VR registry entries
- ``reg add 'HKEY_CURRENT_USER\Software\Wine\VR' /v openxr_vulkan_device_vid /t REG_DWORD /d "${GPU_VID}" /f`` - note, may not be required at this time
- ``reg add 'HKEY_CURRENT_USER\Software\Wine\VR' /v openxr_vulkan_device_pid /t REG_DWORD /d "${GPU_PID}" /f`` - note, may not be required at this time
- ``reg add 'HKEY_CURRENT_USER\Software\Wine\VR' /v state /t REG_DWORD /d 00000001 /f``
- ``reg add 'HKEY_CURRENT_USER\Software\Wine\VR' /v openxr_vulkan_device_extensions /d "VK_KHR_external_fence VK_KHR_external_memory VK_KHR_external_semaphore VK_KHR_dedicated_allocation VK_KHR_get_memory_requirements2 VK_KHR_external_memory_fd VK_KHR_external_semaphore_fd VK_KHR_external_fence_fd VK_KHR_image_format_list VK_KHR_timeline_semaphore" /f`` (generated by "hello_xr -v -g Vulkan2", extensions following the xrGetVulkanGraphicsDeviceKHR log lines)
- ``reg add 'HKEY_CURRENT_USER\Software\Wine\VR' /v openxr_vulkan_instance_extensions /d "VK_KHR_external_memory_capabilities VK_KHR_get_physical_device_properties2 VK_KHR_external_semaphore_capabilities VK_KHR_external_fence_capabilities" /f`` (generated by "hello_xr -v -g Vulkan2", extensions following the xrCreateVulkanInstanceKHR log lines)



# Troubleshooting resources
### a list of all the recommended information currently available (notify a maintainer or make a PR if you find something useful!)
If something is missing, it is probably deliberately left out.
- live chat [matrix](https://matrix.to/#/#dcs-on-linux:matrix.org) community for questions or help
- Budderpards [guide](https://github.com/budderpard/DCS_Standalone_on_linux/tree/master?tab=readme-ov-file)
- Deleterium's [updated](https://github.com/deleterium/dcs_on_linux) version of zoq2's guide

old resources that contain older, less useful, or duplicate information, but may be of use for extended troubleshooting in edge cases.
- hoggit [wiki](https://wiki.hoggitworld.com/view/DCS_on_linux)
- proton [issues](https://github.com/ValveSoftware/Proton/issues/1722) if you are in a pinch, a pain to search but occasionally useful


# Performance Tuning
#### Runner Performance Tuning
- Use of a modern runner version is strongly recommended. Latest or second to latest major version is suggested. IE: if wine 11 just released, 10 or 11 is suggested.

- high core count cpu's with multi-die architecture (amd threadripper confirmed affected) can see improvements by using the environment variable ``WINE_CPU_TOPOLOGY=number-of-threads:comma-separated-list-of-thread-index-numbers``. ``lstopo`` can be used to view the indexes, and topology of your cpu. your env var should look similar to the following example: ``WINE_CPU_TOPOLOGY=8:0,1,2,3,4,5,6,7``. play around with how many cores you dedicate, see what performs best for you

#### DXVK Performance Tuning
- use the latest version of DXVK
- alternate builds of DXVK may provide additional options for tuning, like Ph42oN/dxvk-gplasync's ``dxvk.enableGraphicsPipelineLibrary=false`` in ``dxvk.conf`` to save vram for severly low vram gpu's, or ``DXVK_ASYNC=1`` environment variable, or ``dxvk.enableAsync=true`` in ``dxvk.conf`` to reduce stuttering due to shaders compiling while playing


# Lutris install issues
> [!important]
> #### (date unknown) **lutris fails to launch game after install when un-checking install files now**
> - unchecking "install files now" during the installation process will require you to manually run the updater, because the lutris installer we provide uses dcs.exe instead of dcs_updater.exe. While we do provide an alt-launcfh config for updating, if the main exe is not there, lutris has a bug where it never offers the alt-launch menu 
> - To fix this: put the dcs.exe file in the right spot. either move a copy of the game files into the prefix, or, click ``DCS World`` in Lutris > ``up arrow to the right of the wine icon`` > ``run EXE inside Wine prefix`` > Choose ``DCS_updater.exe`` in the game directory and run the updater manually. alternatively, delete the prefix/files and resintall via lutris without unchecking the install files button.
> <img width="285" height="208" alt="image" src="https://github.com/user-attachments/assets/934fb4bc-166b-473c-b02c-beea9830f731" />

# Wine install issues


# DXVK issues


# Steam install issues
> [!important]
> #### (date unknown) **permanent crashing after a single crash**
> - If your game crashes in the Steam version, it will permanently fail to start after that. 
> - remove ``prefix/drive_c/system32/lsteamclient.dll``. It was created in the crash, the game should start back up fine after its gone.

> [!important]
> #### (date unknown) **crash on F10 keystroke**
> - the issue is with the F10 keybind specifically. change the keybind.

> [!important]
> #### (date unknown) **crash on opening communication issue**
> - the issue is with the keybind specifically. change the keybind.

> [!important]
> #### (date unknown) **module disabled by user**
> - caused by porting a standalone config to steam. ``$CONFIG_DIR/enabled.lua`` as reported by deleterium, just delete it for steam use.

# Joystick issues
> [!important]
> #### (date unknown) **joysticks report as xinput / only partially work**
> - cause: device is not using dinput (direct input) on wine, it is defaulted to xinput because the PID/VID has not explicitly been recognized. this is an issue in wine, and thus, proton too
> - open Wine Control Panel > Game Controllers > in joystick tab, click the 'override' button to move the devices from 'xinput' to 'connected'. it should now register in the DInput tab. to open this on the steam version ```protontricks -c "wine control" 223750```, on lutris open the ```Wine Control Panel```
> - if this happens to you, please also run ```lsusb``` and give the results for that device as well as the devices name and brand to a maintainer so we can be fix it for you and other users in future versions of Wine.

> [!important]
> #### (date unknown) **pedals dont work**
> - most likely cause: if you have older pedals running on libusb UDEV rules (documentation [here](https://www.man7.org/linux/man-pages/man7/udev.7.html) and guide with examples [here](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#udev-rules)), SDL does not like devices with zero buttons. 
> - workaround: switching your UDEV rule to hidraw if your pedals suport it. Alternatively, using tools like input remapper to add a phantom button to a cloned virtual device (such that all axis and a fake button are seen) if your pedals cant be used as hidraw.
> - possible alternative cause: often times pedals get tagged as a gyroscope or accelerometer because of having 3 axis and no buttons. ensure your udev rule assigns the joystick tag.

> [!important]
> #### (date unknown) **input devices not showing up in DCS, even though it shows in game controller testing applications?**
> - UDEV rules, documentation [here](https://www.man7.org/linux/man-pages/man7/udev.7.html) and guide [here](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#udev-rules)

> [!important]
> #### (date unknown) **input devices not working at all on linux, but functions on other machines**
> - UDEV rules, documentation [here](https://www.man7.org/linux/man-pages/man7/udev.7.html) and guide [here](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#udev-rules)

> [!important]
> #### (date unknown) **input devices drop keystrokes if logical button number is over 80**
> - cause: Linux kernel support for HID's limits to 80 buttons and 8 axis, and is in need of patching to support more. Many distros fix this themselves so it is not always required.
> - workaround: follow a [guide](https://axel.hajslunddamgaard.dk/2026/03/28/128-buttons.html) to increasing the button limit


# Headtracking issues
> [!important]
> #### (date unknown) **Opentrack requires the game be installed to your home-folder drive**
> - opentrack proton appid hooking only works on the home-folder drive. it does **not** check other drives with steam app-manifests.
> - if you intend to use opentrack, you **must** use your home folder drive with steam. (``~/.steam/steam/steamapps/common/``)
> - workaround: symlink the game into your home folder location, as shown above

> [!important]
> #### (date unknown) **Opentrack is not able to communicate with DCS in Proton - TrackIR does not appear in DCS control settings**
> - As described in the Opentrack [troubleshooting guide](https://github.com/opentrack/opentrack/wiki/common-issues#tracking-does-not-work-for-proton-games)
> - Opentrack defaults to installing in /usr which can conflict with the Proton pressure vessel. Install opentrack in /opt instead
> - The below command will get and build Opentrack in the /opt location - use with care
>```bash
> git clone https://github.com/opentrack/opentrack
>  cd opentrack/
>  cmake -B build -G Ninja \
>        -DCMAKE_INSTALL_PREFIX=/opt/opentrack \
>        -DSDK_WINE=ON
>  cmake --build build
>  sudo cmake --install build
>```

# SRS issues
> [!important]
> #### (2025/03/25) **EAM doesnt work**
> - something has changed since 2.1.1.0 that has resulted in this not working. One user reported running in proton fixed it, so it is presumed to be a missing dependency
> - workaround: use srs v2.1.1.0 until this is solved


# Linux issues
> [!important]
> #### (1970/01/01) **[case-folding](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base/#case-folding-case-insensitivity-for-file-systems)**
> - use of a mod manager or case-folding filesystem/directory can help avoid crashes and bugs when you modify your files. Troubleshooting this is next to impossible, so preventative action like use of a mod manager or specialized filesystem is critical. 
> - this can cause bugs or crashes the moment you modify your game files. Windows games expect only one file of a given name to exist, however when you paste files in a directory, sometimes a user didnt use an identical capitalization. This means the game gets both, and can run the wrong file, or, crash. 

> [!important]
> #### (1970/01/01) **applications stored on specific drive will not launch**
> - [fstab](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base/#fstab) mount is missing ``exec`` or ``defaults`` which would enable the exec flag, allowing execution of files on that drive

> [!important]
> #### (1970/01/01) **wine fails to create files or folders with certain characters**
> - [fstab](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base/#fstab) mount is missing something, mounting the drive with ``defaults`` will enable the required permissions


# DCS issues
> [!important]
> #### (date unknown) **noatime drive mount flag resulting in failure to load options.lua, eventually crashing dcs**
> - ``noatime`` drive mounting flag for your game install drive is the cause. The [Arch Wiki](https://wiki.archlinux.org/title/Fstab#atime_options) explains that ``relatime`` would be a better option for programs needing access times
> - btrfs users can create a dcs subvolume and mount it separately to remove the ``noatime`` mounting options to retain the benefits on other games for the same drive.
> - Note, some distros ship with this enabled by default, like CachyOS.

> [!important]
> #### (2026/06/12) **edCefRenderProcess.exe crashes and hbui doesnt work**
> - unclear the cause, but can be fixed by switching to wine staging patchset. wine 10.10/10.11 from kron4ek is affected

> [!important]
> #### (2025/01/21) **fails to launch the updater with "a debugger has been found running in your system. please, unload it from memory and restart your program."**
> - this is an issue using using wine 10.3 to 11.7 stable or 10.5 to 10.7 staging. [according to Alexandre Julliard (wine lead dev)](https://bugs.winehq.org/show_bug.cgi?id=58043) this is due to it using a new code path.
> - switching wine runner will fix this entirely

> [!important]
> #### (date unknown) **most things are green**
> - unsure the cause, ususally only happens when using wineD3D
> - installing and using dxvk instead of wineD3D should fix this

> [!important]
> #### (2024/07/12) **game launches to a white or black window**
> - this is the ED launcher, it doesn't render properly.
> - Workaround: use launch parameter '--no-launcher' or an [options.lua](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base#optionslua) to disable it. options.lua will completely stop this from happening even when the launch parameter is not retained (say, from the updater relaunching the game)
> - Workaround 2: the launcher is an electron app, and seems to be fixed by ``--in-process-gpu --disable-gpu``


> [!important]
> #### (2023/11/29) **voip bug, dcs.log cites voip related stuff, game broken in various ways**
> - this is the native voice chat. fix must be reapplied every time the file(not the game) gets an update. this will unfortunately disable your vanilla voip entirely, but ED's voip is bad and everyone uses SRS instead. If you know how to fix this issue without the workaround provided, **PLEASE notify a maintainer**.
> - If you installed via the ``tools/helper-dcs.sh`` script, just run ``helper-dcs.sh`` > ``troubleshooting`` > ``fix vanilla voip crash`` and you are done now. 
> - If you installed some other way, we have a script in this repo (``tools/vanillavoipfixer.sh``), edit the filepath in the script to your install and execute it. Alternatively you can follow the instructions below to perform the fix manually if you dont want to run scripts.
>
> - These line numbers are not always exact, updates change them. The text itself should be the same and in a similar area of the files. 
> - 0: lua comments are done by adding ``--`` at the beginning of the line
> - 1: comment out ``../drive_c/Program Files/Eagle Dynamics/DCS World/MissionEditor/modules/mul_voicechat.lua`` line 2440 (``voice_chat.onPeerConnect(connectData)``)
> - 2: comment out ``../drive_c/Program Files/Eagle Dynamics/DCS World/MissionEditor/modules/mul_voicechat.lua`` line 2939 (``voice_chat.changeSlot(playerInfo.side, unitId)``)
> - 3: rename or delete ``../drive_c/Program Files/Eagle Dynamics/DCS World/CoreMods/services/VoiceChat/bin/VoiceChat.dll``
> - 4: comment out ``../drive_c/Program Files/Eagle Dynamics/DCS World/Scripts/UI/GameMenu.lua`` line 442 (``sound.updateVoiceChatSettings{ [name] = value }``)
>
>
> - You should be done and working now. *IF* this does *NOT* fix the issue, check your dcs.log as an update may have changed things. Usually the fix is as simple as reading what file crashed the game at which line of code, and commenting that out too. you can also try the following, which have worked in the past but should no longer be required. Some users report issues with the following lines.
> - attempt to comment out ``../drive_c/Program Files/Eagle Dynamics/DCS World/MissionEditor/modules/Options/optionsDb.lua`` lines 119-132 (the entire function, starting at ``local function getVoiceChatDevices``) and line 457 (``sound('voice_chat'):setValue(true):checkbox()``).
> <img alt="voip bug additional 1" src="https://github.com/user-attachments/assets/450e4fe8-4b64-42eb-a099-a117cc646aa6" />
> <img alt="voip bug additional 2" src="https://github.com/user-attachments/assets/2a3fae47-9dfd-415d-8229-3b995a627164" />
>
> - please note this information was derived itteratively with two different bugs on an uncommon issue that cant be intentionally reproduced, some of the steps may be unnessisary for your specific case.
>
> - secondary hacky fix: if you absolutely MUST have vanilla voip working you can change the runner to protonge(possibly also regular proton) and run the client, swapping back to wine will keep the fix. This is very hacky, using the same prefix for major version swaps or wine/proton swaps is not suggested, and may have severe side-effects.
>
> NOTES FOR FIX HUNTING: dll override ``msdmo=n`` has shown to prevent crashes from the dll by not loading it, however any lua calls requiring it will still crash the game. UPDATE 26/08/23: a nobara user has discovered that lutris install on protonGE 9.27 does not have voip bug, while their helper install with wine 11.11 Staging does have the bug. UPDATE 26/08/24: changing the runner (helper install) to protonge and then back to wine retains the fixed functionality of protonge, so something protonge (outside its container with no umu) reconfigures the prefix such that it functions. Presumably a registry/dependency change.

> [!important]
> #### (2024/05/21) **jester ui and other heatblur functions are broken (hbui.exe)**
> - this all uses a separate .exe running an overlay, see [currently required launch args](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#current-required-launch-arguments).

> [!important]
> #### (2025/11/28) **Full fidelity MiG-29 Flanker crashes on startup**
> - Install `vcrun2015`

> [!important]
> #### (date unknown) **error 500 when launching the game**
> - this is caused by system clock being off from what is expected by looking at your IP address. 
> - If you duel-boot, set your bios to use UTC and ensure windows uses offset to UTC instead of the bios clock. (search for "How to Fix Windows and Linux Showing Different Times" if you don't know how to)

> [!important]
> #### (date unknown) **missing textures**
> - see [Fixer Scripts](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#fixer-scripts). some files are saved incorrectly and have off-by-ones in the formats. (256 values for 0-255 fields, as an example), others were not sure why. re-saving them fixes this but breaks [Texture IC](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base#ic-integrity-check). You will need to run the fixer script every time you update/repair the game.

> [!important]
> #### (date unknown) **fx_5_0 error shaders not compiling**
> - d3dcompiler_47.dll is missing. winetricks or protontricks it.

> [!important]
> #### (date unknown) **can log in but have black screen on game start (not launcher)**
> - copy ``$CORE_FILES/bin/webrtc_plugin.dll`` to ``$CORE_FILES/webrtc_plugin.dll`` or create a symlink

> [!important]
> #### (date unknown) **game wont launch**
> - WINEDLLOVERRIDES are needed, specifically ``wbemprox=n`` and in rare cases ``msdmo=n``. see [current required overrides](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#current-required-launch-arguments) for the usual list.

> [!important]
> #### (date unknown) **slotting into AH-64D Apache crashes game**
> - missing font ``seguisym.ttf``, either get a copy from a VM/box/internet (stored in ``C:/Windows/Fonts``) or rename an existing font with the required symbols
> - install the font file to your prefix's ``drive_c/windows/fonts/`` folder

> [!important]
> #### (2026/1/27) **Mirage M-2000C VTB appears black**
> - workaround: go to the mirage special settings page and deactivate ```realistic VTB cone of vision```
> - unknown cause or fix to allow the setting to be used, please notify a maintainer of you figure it out

> [!important]
> #### (2026/3/24) **Camera Freelook can only go so far before stopping**
> - Mouse input is being used (be it joystick bound or actual mouse), the mouse is hitting the edge of the screen. 
> - fix: confine mouse cursor to game window

> [!important]
> #### (2026/3/24) **Wayland scaling breaks HBUI.exe and some icons**
> - possible workaround: run in gamescope

> [!important]
> #### (2024/7/11) **--force-enable-VR and --force-disable-VR clobber --no-launcher**
> - use of either of the vr launch args will break use of the no-launcher argument. 
> - workaround: edit your [options.lua](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base#optionslua) or game settings to disable the launcher. in game: main menu > settings > misc > ``Launcher on start``. for the file, under ``["miscellaneous"] = {`` edit the existing entry for ``["launcher"] = false,`` to be ``false``. if it doesn't exist, add it.

> [!important]
> #### (2026/08/26) **start here popup wont load thus prevents main menu interaction**
> - seems to have several causes - wine stable will crash the component, and wine staging can be severely delayed in the popup sometimes. Both times will result in a black horizontal line on the lower third of the screen.
> - solution: run the ``startherefixer.sh``(``helper`` > ``troubleshooting`` > ``fix starthere breaking main menu``), or, manually edit your [options.lua](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base#optionslua) under ``["miscellaneous"] = {`` edit the existing entry for ``["push_starthere"] = true,`` to be ``false``.


# AMD issues

> [!important]
> #### (date unknown) **screen flashes black every couple of frames**
> - This is a known problem with RDNA3 based AMD GPUs. It can be fixed by adding ``RADV_DEBUG=llvm`` to your launch parameters.

> [!important]
> #### (date unknown) **framerate goes down after opening F10 map**
> - the map loads a bunch of textures, this is probably vram exhaustion you are experiencing. lower your settings or try to run on wined3d to see if it helps. wined3d has its own issues. steam param: ``PROTON_USE_WINED3D=1``


# Nvidia issues

> [!important]
> #### (date unknown) **vram exhaustion issues causing severe FPS drops**
> - there is no known fix for the exhaustion issues, as DCS doesn't respect requests to limit VRAM properly. 
> - mitigation is possible by lowering VRAM requirements with inferior textures. 


# VR issues
[vr on linux, also known as LVRA](https://wiki.vronlinux.org/docs/games/dcs-world/) may be helpful

> [!important]
> #### (date unknown) **VR controllers dont work**
> - fix: go enable options > Special > VRFree > enable. Then enable options > VR > Hand Controllers. This will cycle the hooking and grab it correctly. May be possible to just off-and-on in the VR menu. Appears to only need to be done once ever

other [external resources](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#a-list-of-all-the-recommended-information-currently-available--chaos-or-make-a-pr-if-you-find-something-useful) may prove more helpful until data migration is validated - be warned, much of this information is outdated, though some of it is still very much sound advice
