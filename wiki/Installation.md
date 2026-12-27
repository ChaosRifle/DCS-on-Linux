# If you encounter issues please check the [troubleshooting area](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting)

> [!note]
> you can always add wine to lutris/steam to launch it there if you like, this refers to how it runs under the hood

# Select an installation method:
- [Wine](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#Wine) [ **recommended**, more maintainable than lutris ]
- [Lutris](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#Lutris) [ ]
- [Steam](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#Steam) [ **NOT** recommended, clunky ]




# Wine
- 1: Download this repo's ``tools`` folder (can be done with ``git clone https://github.com/ChaosRifle/DCS-on-Linux.git``), you may rename the ``tools`` folder and place it anywhere, but keep all the scripts in the same folder
- 2: ``chmod +x`` all of the scripts in the ``tools`` folder
- 3: run ``helper-dcs.sh`` to begin a mostly automated installation, select ``install dcs``. please read the prompts carefully, they are important
- 4: to launch dcs, just run ``launch-dcs.sh`` after installing. running ``launch-dcs.sh -h`` can give more info on available options
- 4.5: if you want to launch without VR through steam or lutris, simply add the ``launch-dcs.sh`` file with the deisred launch args. playtime tracking,etc will work normally
- 5: if you do ***NOT*** need VR, go to [Finalizing install](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#finalizing-install). you are now nearly done!


- 6vr: if you need VR support, you will need to install ``lutris``(preferably native from your package manager), and follow along with the [guide](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#Lutris) and modify its instructions: At step 4 of the lutris guide, UNCHECK the download files option in the installer, and return here.
- 7vr: run ``helper-dcs.sh``, select ``troubleshooting`` > ``symlink helper-install to lutris``, and provide the install path you gave to lutris. 
- 7.5vr: Your lutris files are now slaved to the helper's install, you may mod/update from either, but is preffered to use the helper files. Lutris launch will now function as proton, and ``launch-dcs.sh`` will function as wine. 

> [!note]
> we know this VR implementation is suboptimal, work is being done to get an openxr wine component working to avoid lutris/umu/heroic entirely. If you are talented at wine patches or openxr, please come help!

- 8vr: go to [Finalizing install](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#finalizing-install). you are now nearly done!




# Lutris
> [!note]
> for non-VR users, we strongly recommend you use the [helper script](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#Wine) in this repo instead, you can add the launch command to lutris and have all the advantages of lutris with none of the drawbacks

- 1: you ***MUST*** select a lutris default [runner](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base#runner) before installation. the default 8.26 has several issues and degraded or broken functionality/performance. Open 'Lutris Settings' [1] > ``preferences`` [2] > ``Runners`` [3] > ``Wine Options`` [4] > set ``wine version`` to a [known working runner](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#known-working-runners) [5] (For VR, you ***MUST*** use proton) > ``save`` [6]. Unfortunately, lutris' YAML will not allow us to do this for you because the versions included in their API are not suitable for DCS.
<img alt="lutris runner swap" src="https://github.com/user-attachments/assets/0388f8be-028b-4881-90cb-f6fe54a4a8ca" />

> [!note]
> - If you do not have runners you like, use Steam (just search proton in your games library), [Proton Plus](https://github.com/Vysp3r/protonplus) or [ProtonUp-QT](https://davidotek.github.io/protonup-qt/) to install and manage runners easily. Steam or Proton Plus is our primary recommendations. 
> - Alternatively, drop runners in ``~/.local/share/lutris/runners/`` if you know what you are doing

> [!caution]
> - Once the runner is selected and install has begun, do not change major versions because it can (but not always) corrupt the prefix on lutris (ie, wine to proton, or 9.x to 10.x). Minor version changes are fine.
> - You will need to reinstall to change major versions (you can copy the games files to skip the download).

- 2: using the [website](https://lutris.net/games/dcs-world/) or lutris app, browse for adding a game, ``DCS World``, then select the ``DoL Community Choice (Latest)`` version and press install.
<img alt="lutris install game instructions" src="https://github.com/user-attachments/assets/e6a76fbe-7c05-4651-9099-20636fa3fb8a" />

- 3: set your desired filepath for dcs in the lutris menu, you may want to change the prefix name from ``/dcs-world`` to ``/dcs-world-lutris`` if you are using a shared game drive and will symlink later.
<img alt="image" src="https://github.com/user-attachments/assets/85ab9027-ec4f-4738-8063-4e04500553c1" />

> [!caution]
> The DCS installer will ask if you want to change filepath, you will leave the value as default (``C:\Program Files\Eagle Dynamics\DCS World``). Changing it will break things.

- 4: follow installer prompts carefully. do NOT change the default filepath here. You may opt to disable the desktop icon, or change the terrain modules to install.

> [!note]
> If the installer is not appearing by the end of install, or the game is not launching to main menu once it is complete, restart from step 1 and check your runner is known to work, or proceed to [Troubleshooting](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting)

- 5: if planning to use VR, we highly recommend you disable the launcher fully. launch the game in non-vr mode and go to settings, misc, and disable ``Launcher on start``. there is a [bug](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#2024711---force-enable-vr-and---force-disable-vr-clobber---no-launcher) in the launch args for vr that make this mandatory, as the [launcher doesnt work well](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#20240712-game-launches-to-a-white-window) on linux.

- 6: close your game client and go to [Finalizing install](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#finalizing-install), you are now nearly done!




# Steam


#### choose an install method:
- [standalone via steam](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#standalone-via-steam-add-non-steam-game) (add non-steam game) [ recommend using lutris or wine via helper instead, only benefit is proton for vr support ]
- [dcs world steam edition](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#dcs-world-steam-edition-the-actual-steam-game) (the actual steam game) [incomplete]



## standalone via steam (add non-steam game)
> [!note]
> this segment is a stub, less support is offered for this method, and it is far more manually involved than other methods. please only choose this if you are okay with this, as support for this method is limited

- 1: manually download the game installer
- 2: in steam, click 'Add a Game' in the bottom left corner > 'Add non-steam game' > select your installer.exe. use a [known working runner](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#known-working-runners)
- 3: once it is done install, close it.
- 4: run [protontricks](https://github.com/Matoking/protontricks) to install ``d3dcompiler_47.dll`` to the prefix, or copy one from a windows box manually (vm's work for this)
- 5: if using wine staging 10.14+, inside winecfg, in the `Staging` tab, check `Hide Wine version from application` to fix the [debugger detected](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#20250121-fails-to-launch-the-updater-with-a-debugger-has-been-found-running-in-your-system-please-unload-it-from-memory-and-restart-your-program) error
- 6: in steam, set the working directory to the ``bin`` folder and edit the exe to use dcs.exe over dcs_updater.exe. The C drive will be found inside your primary storage `compatdata` folder (`/home/your_username/.local/share/Steam/steamapps/compatdata/2526263394/pfx/drive_c/Program Files/Eagle Dynamics/DCS World/`)

> [!note]
> you can change the DCS installation folder (proton prefix) with `STEAM_COMPAT_DATA_PATH=path/to/the/folder`.
> This allow you to install DCS on another drive.

> [!important]
> you must wrap both paths in double quotes, as they contain spaces

- 6: set your launch argument to ``WINE_SIMULATE_WRITECOPY=1 WINEDLLOVERRIDES='wbemprox=n' %command%``. Check [here](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#current-required-launch-arguments) for the latest info. you may also append `` --no-launcher`` to this command to skip the mostly useless launcher that may or may not even function (this can also be done via options.lua or options menu)
- 7: optionally repeat the add steam game and point it to the dcs_updater.exe with argument ``update``, and again for argument ``repair``
- 8: go to [Finalizing install](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#finalizing-install), you are now nearly done!



## dcs world steam edition (the actual steam game)
> [!note]
> this segment is incomplete

> [!warning]
> Latest versions of proton have broken the client. Using anything newer than ~ 10.17 appears to not work for most users.

> [!important]
> (date unknown) **Opentrack requires the game be installed to your home-folder drive**
> - opentrack proton appid hooking only works on the home-folder drive. it does **not** check other drives with steam app-manifests.
- X: right click the game in steam > ``Properties`` > ``General`` and set your launch options to ``WINE_SIMULATE_WRITECOPY=1 WINEDLLOVERRIDES='wbemprox=n' %command% --no-launcher``
- X: go to [Finalizing install](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#finalizing-install), you are now nearly done!




# Finalizing install
(highly recommended but not technically required to run the game)
#### contents:
- [Mod Manager](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#mod-manager)
- [Fixer scripts](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#Fixer-scripts)
- [SRS](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#srs)
- [Headtracking](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#Headtracking)
- [UDEV rules](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#UDEV-rules)

> [!caution]
> - It is ***highly*** recommended you use a mod manager if you will be modding the game ***at all***, due to both core DCS, and linux case-folding, issues. This is more serious than on windows - I(Chaos) would not recommend modding the game in any way, even saved-games, without a mod manager due to these problems. In some cases, troubleshooting can become near impossible.
> - Use of a mod manager will aid in installing other software, such as SRS hooks, make running of tools more convenient / easier to remember, and allow a clean install for each update to mitigate issues of DCS when patched.


## Mod Manager
We recommend [Limo](https://github.com/limo-app/limo). The flatpak will work just fine and has no known regressions over native. Limo is arguably the future of modding games on linux, and has a ton of functionality not used in this guide. For additional information, see their [wiki](https://github.com/limo-app/limo/wiki).

- 1: create a New Application [1]
<img alt="limo1" src="https://github.com/user-attachments/assets/4a652c54-57a9-4bf7-9489-959bf9e0966c" />

- 2: fill in the red mandatory fields - you want a Name[2] (your pick), and a Staging Directory[3]. Your staging directory will be where the mods are stored and limo holds its data to be able to cleanly un-mod your games. This should be unique per-game. you may want it on the same drive as your game if you intend to use hardlinks. Mine is ``../modding - limo/dcs staging`` for example, on the same drive as dcs is installed. Command[4] is optional and is used to launch the game. shown in the screenshot is the command to launch lutris and run the game. your number will be different, you can in-lutris, create a desktop icon and edit it to get the values. For steam installs, you would use the steam appid launch if you wanted this.
<img alt="limo2-3-4" src="https://github.com/user-attachments/assets/378e891a-8ab3-4a06-933b-22cd193ddb0c" />

- 3: select your ``Deployers`` tab [5], and then create a New Deployer[6]. This is how and where a mod gets put into the games files, effectively the directory to "copy" them to and method of doing so. We will make two of them, in steps 4 and 5. Deployers have types. For our purposes, ``Case Matching`` or ``Simple`` is of note. ``Case Matching`` solves the [case-folding](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#19700101-case-folding) problems, where simple treats it like you just copied the files in raw. If you use a case-folded game install (ext4 users, you would know if you have done this), it is safe to use simple to slightly speed up mod deployment - otherwise you should use Case-Matching. Deployment type can be Symlink, Hardlink, or Copy. Copy just copies the files over and increases file footprint, however if the files in the game dir are mistakenly modified (ex: you updated the game without uninstalling mods), copy will protect your mods from being mangled.
<img alt="limo 5-6" src="https://github.com/user-attachments/assets/a0893b39-e214-4753-b0be-bd743dbea84f" />

- 4: create a Saved Games deployer. name it how you like. Case matching unless case-folded FS. any Deployment Method here is acceptable, as accidental overwrite of the file is unlikely. I personally use Hard Link. This points to the DCS Saved Games root folder (in user), the screenshot shows the open beta version Saved Games folder.
<img alt="limo 6 5" src="https://github.com/user-attachments/assets/d1848d5d-0025-42a5-88f6-52fc3f408718" />

- 5: create a Core Files deployer. name it how you like. Case matching unless case-folded FS. I strongly recommend Copy deployment method as accidental overwrite is a very real possibility by updating the game without un-modding it. File sizes for core files mods are usually pretty small (texture packs, sound packs, small tweaks). This points to the DCS core game files root folder (in program files), the screenshot shows the open beta version Saved Games folder.
<img alt="limo 6 6" src="https://github.com/user-attachments/assets/72eeccfa-2705-444b-a45a-e7b565fd5954" />

> [!note]
> srs hooks mod contains an Export.lua, if you plan to use a custom one, you should edit that now before installing it in the next step example. If you dont know what that is, ignore this.

> [!note]
> You should install SRS hooks now if you intend to play multiplayer and use/hear voip, and are not going to put srs in your dcs prefix. The preferred way to install srs is to have its own prefix (not the dcs prefix).

- 6: installing mods can be done by drag and dropping the files into the Limo ``Mods`` or ``Deployers`` tab. When installing a mod, you will be able to choose the display-name [7] in limo, version [8], Root Level [9], Deployers [10] to add it to, and confirm [11]. Root Level [9] is a depth index, for how many folders deep to remove off the top (like lua's table.unpack()), effectively choosing which depth of sub-folder to "copy" to your deployment folder. With a deployer targeting /savedGames/dcs/ and a mod whos root folder is Liveries, this is the similar to copy pasting the Liveries folder to the /savedgames/dcs/. Red text in the folder tree UI means those files/folders will be stripped off the top, and the green will be used ("copied"). This is for mods that wrap themselves in a self-named folder that must be removed before placement in the game files. For SavedGames mods, the root level should corrospond such that the first green folder name would be a folder in /savedgames/dcs/, like ``Mods``, ``Scripts``, ``Liveries``, ``Kneeboard``, etc. For Core Files mods, this should be something like ``CoreMods``, ``Data``, ``API``, ``bin``, ``Mods``, ``Scripts``, etc. 
> We will use the SRS hooks mod supplied in this repo's code (``mods/srs hooks``) as a demo. First, drag and drop the entire ``srs hooks`` directory into the ``Mods`` or ``Deployers`` tab in Limo. Now fill in the details: choose any name you want ("srs hooks" in this example), version: ``2.1.1.0``, root level: ``0``, deployer is only: ``Savedgames``(or whatever you named it). Click "OK" to save it and move on to step 7. Note that the picture data is correct apart from version number, which may change in the future
<img alt="limo 7-11" src="https://github.com/user-attachments/assets/7cda1920-6729-4c5a-b9c2-e811689fcf16" />

> [!note]
> optionally, due to DCS [IC](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Knowledge-Base#ic-integrity-check), you may want multiple modlists if a mod denotes its breaks IC, and which IC it breaks. These are called Profiles in limo, at the top center of the main window. When you add a mod to a Deployer, you are doing that action on a per-Profile basis. Profiles allow you to have any permutation of IC pass or fail, or multiple modlists for playing with different groups. To add a new Profile, click the plus icon to the right of the Profile selection dropdown. To change Profiles, use the Profile select dropdown.

 - 7: enabling or disabling mods can be done by switching to the Deployers [12] tab and clicking ``Deploy`` or ``Undeploy`` [13]. Best practice is to undeploy before running a game update, **especially** if you have Core Files mods, and then deploy it once patched. DCS updates can corrupt mods, or modify them in ways that a mod manager wont expect. Typically savedgames mods are fine, however have been corrupted by updates rarely in the past.
<img alt="limo 12-13" src="https://github.com/user-attachments/assets/136bdddd-c8d1-4da5-a766-5286ced1d432" />

> creating a Limo mod: Limo mods are just a containing folder to name them, and within are the files & folders that are laid out such that copying the files & folders inside the mod naming folder to the install directory will function properly. so if ``modded file`` goes in ``/game/mods/somefolder`` then you would make ``myfirstmod/somefolder/modded file`` as the limo mod if your deployer pointed at the ``/game/mods`` folder, as limo would create/place files into the ``somefolder``.

## Fixer scripts
> [!note]
> if you would like to know more about the scripts, they have documentation inside them. Best practice is to read scripts you download before executing them

> [!note]
> if using the ``helper-dcs.sh`` script from this repo, execution of all scripts can be done by entering the ``troubleshooting`` menu, skipping steps 1 & 2 if executed from that menu

- 1: Under this repo's /tools folder, you will find the above scripts/fonts. download them or git clone the repo
- 2: ***edit the scripts*** to use your game paths
- 3: if using a tool like [Limo](https://github.com/limo-app/limo), you may opt to add these scripts to your App > Tools section to make remembering/launching them easier when you update the game.
- 4: run ``texturefixer.sh`` This breaks texture [IC](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Terminology#ic-integrity-check) when flying those aircraft.
- 5: AH-64 users [crashfix](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#date-unknown-slotting-into-ah-64d-apache-crashes-game): rename the included [note: not currently included. must find one we are allowed to] font file to ``seguisym.ttf`` or grab a copy of the real font from the internet, or a windows box in ``C:/Windows/Fonts``
- 6: AH-64 users [crashfix](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#date-unknown-slotting-into-ah-64d-apache-crashes-game): install the font file to your prefix's ``drive_c/windows/fonts/`` folder
> [!note]
> **you must run the texture fixer every time you update/repair the game**


## SRS

> [!note]
> SRS v2.5.0.0 is broken, please use 2.4.1.0 for now. if you find a solution for 2.5.0.0 freezing itself and pausing DCS loading on slot-in, please report it to a maintainer. 
> Last known working EAM version is 2.1.1.0. If you require EAM (you would know if you do) then also install a copy of that for your EAM nights.

### SRS automated
- 1: Download this repo's ``tools`` folder (can be done with ``git clone https://github.com/ChaosRifle/DCS-on-Linux.git``), you may rename the ``tools`` folder and place it anywhere, but keep all the scripts in the same folder
- 2: ``chmod +x`` all of the scripts in the ``tools`` folder
- 3: run ``helper-dcs.sh`` to begin a mostly automated installation, select ``Simple Radio Standalone``, then one of the ``Install SRS`` options. please read the prompts carefully, they are important
- 4: to launch srs, just run ``launch-dcs.sh -s`` after installing. running ``launch-dcs.sh -h`` can give more info on available options


### SRS manual
> [!note]
> Assuming you've installed Wine Staging 10.20+ on your system, follow the below steps:

- 1: Create a new wine prefix (e.g. dcs-srs)
- 2: Download the appropriate .NET version, currently 2.4.1.0 uses [.NET Desktop Runtime v 10.X](https://dotnet.microsoft.com/en-us/download/dotnet/10.0) - As of January 2026, 9.0.12 is the latest 9.X version.
- 3: Install the downloaded .NET Desktop Runtime
```bash 
WINEPREFIX=/path/to/new-prefix/dcs-srs wine /path/to/winedesktop-runtime-x.x.x-win-x64.exe
```
- 4: Download [SRS vx.x.x.x installer](https://github.com/ciribob/DCS-SimpleRadioStandalone/releases) and extract it
- 5: Install SRS
```bash
WINEPREFIX=/path/to/new-prefix/dcs-srs wine /path/to/DCS-SimpleRadioStandalone-x.x.x.x/Installer.exe
```
- **UNCHECK the ``Install DCS Client Scripts`` box**
- 6: Open the ``prefix configuration`` [1] and go to ``Libraries`` [2]
```bash
WINEPREFIX=/path/to/new-prefix/dcs-srs winecfg
```
<img alt="srs-prefix-config" src="https://github.com/user-attachments/assets/9a3bb6f9-6c17-4904-9c9d-03491a84de93" />

- 7: From the ``New Override for Library`` [3],``add`` [4] the following libraries: ``icu``, ``icuin``, and ``icuuc`` [5].
- 8: For each ``library`` [6], ``edit`` [7] it, and make them  ``Native (Windows)`` [8-9]
<img alt="srs-set-libraries-native" src="https://github.com/user-attachments/assets/1f7504d1-8757-4a3d-9a92-52232ad6bf75" />

- 9: All the libraries should now show ``(native)`` [10], ``apply`` [11] the changes and ``ok`` [12] it.
<img alt="srs-all-library-overrides" src="https://github.com/user-attachments/assets/73117fb5-f3d0-4b60-a50a-977156f22c68" />

- 10: Install the hook files to your DCS "Saved Games" folder, preferably with a mod manager. If you have done so in the mod manager guides previously, skip this step.
- 11: Run SRS as normal either as normal wine program or add it to Lutris as a "Locally Installed Game". If using Lutris, set the runner as Wine, select the appropriate prefix from previous step and use "10.20 (Staging)" as Runner Options: Wine Version.
[you are now done with SRS, handy link to next section](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#Headtracking)

### SRS v2.1.1.0
> [!warning]
> to get SRS v2.1.1.0 or earlier to run, Wine-GE-8.26 is known to work extremely reliably. Versions 9.x and 10.x have been very problematic for many users

- 1: download SRS's installer.exe from the SRS [releases](https://github.com/ciribob/DCS-SimpleRadioStandalone/releases/tag/2.1.1.0)
- 2: choose to either use lutris to install it (remembering to set lutris' default wine runner), or wine standalone, and run the installer noting to UNCHECK the ``install dcs client scripts`` box if using a standalone prefix. This checkbox will work for same prefix, and if that is your method, you will want to keep it enabled
- 3: use the readme from srs to manually craft the hooks, or, download the ``mods/srs hooks`` folder from this repo
> [!note]
> use of a custom export.lua file will be overwritten by this. if you use a custom one, put those changes into this scripts/export.lua file now
- 4: if using a standalone prefix, install the hook files to your DCS 'saved games' folder, preferably with a mod manager. if you have done so in the mod manager guides previously, skip this step.
> [!caution]
> manual installation (no mod manager) is NOT recommended due to casefolding issues, and the rare dcs oddity. Please use a [mod manager](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#mod-manager).


## Headtracking
#### Choose your headtracker:
- [opentrack linux](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#opentrack-linux) [ recommended for NON-trackIR5 users ]
- [opentrack windows](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#opentrack-windows-inside-dcs-prefix) inside dcs prefix [ highly sub-optimal, incomplete! ]
- [linuxtrack](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#linuxtrack) [ recommended for trackIR5 users ]
- other: the star-citizen Linux User Group maintains an excellent wiki on headtrackers, more info can be found on their wiki, [here](https://github.com/starcitizen-lug/knowledge-base/wiki/Head-Tracking)

### opentrack linux
- install opentrack from [its repo](https://github.com/opentrack/opentrack/wiki/Building-on-Linux), the AUR, or the [SC-LuG version](https://github.com/Priton-CE/opentrack-StarCitizen/blob/master/README.md) that has extra features/fixes (mainly umu). Follow the instructions provided at those links for the installation process, and continue here for setup

> [!note]
> the images provided in the next segment are using a build from SC-LuG, if your UI looks slightly different, that is why.

#### select how your game was installed:
- [wine](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#wine-runner) runner
- [umu](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#umu-proton-runner) runner
- [steam](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#steam-runner) runner

#### wine runner
- 1: select your input method[1] (how you detect your head)
- 2: select output method of ``Wine -- Windows layer for Unix``[2]
- 3: open the output method configuration menu[3]
- 4: select the identical version of wine[4] your game install uses. For installs using the helper, select ``custom path to Wine executable`` and set the wine path manually. The runner is stored in your ``../dcs-world/runners/$RUNNER_NAME/bin/wine``
- 5: point opentrack to your game prefix[5]
- 6: set esync and fsync[6] to be identical to your game installs configuration (usually both enabled)
- 7: select the output protocol[7] that your game should see. (usually this is ``Both``)
<img alt="opentrack wine" src="https://github.com/user-attachments/assets/63b2e1ef-6506-4cda-b41a-cfcc312384a9" />

> [!note]
> Browse Wine path can be unreliable. Opentrack itself may detect your input, but it may not work in-game. 

[you are now done with headtracking, handy link to next section](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#udev-rules)


#### umu proton runner
- 1: select your input method[1] (how you detect your head)
- 2: select output method of``Wine -- Windows layer for Unix``[2]
- 3: open the output method configuration menu[3]
- 4: select the identical version of proton[4] your game install uses.
- 5: point opentrack to your game prefix[5]
- 6: set esync and fsync[6] to be identical to your game install's configuration (usually both enabled)
- 7: select the output protocol[7] that your game should see. (usually this is ``Both``)
- 8: set your game client launch parameters to have the umu PROTON_VERB environment variable ``PROTON_VERB=runinprefix`` ``GAMEID=umu-dcs``
<img src="https://github.com/user-attachments/assets/8aa92951-fb5e-4637-9c4c-13ac34e7afa9" />

[you are now done with headtracking, handy link to next section](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#udev-rules)


#### steam runner
> [!caution]
> opentrack appid hooking is flawed, see [troubleshooting](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#date-unknown-opentrack-requires-the-game-be-installed-to-your-home-folder-drive)

- 1: select your input method[1] (how you detect your head)
- 2: select output method of``Wine -- Windows layer for Unix``[2]
- 3: open the output method configuration menu[3]
- 4: select the identical version of proton[4] your game install uses.
- 5: set the steamapp id for dcs[5] (223750)
- 6: set esync and fsync[6] to be identical to your game install's configuration (usually both enabled)
- 7: select the output protocol[7] that your game should see. (usually this is ``Both``)
<img alt="opentrack steam" src="https://github.com/user-attachments/assets/d764df23-3327-4ecb-bec3-d644ca35a2a1" />

[you are now done with headtracking, handy link to next section](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#udev-rules)


### opentrack windows inside dcs prefix
> [!note]
> this segment is incomplete

> [!tip]
> this method has significant overhead compared to native, especially for cpu heavy stuff like ai-track.
> if you *must* use this because native is somehow broken *and* you want to use cpu-heavy features, running both native and windows in prefix by using UDP input on windows and UDP output on native will actually be lighter weight overall and thus your game will run with higher fps. we recommend avoiding in-prefix windows opentrack where possible but acknowledge native does break, necessitating this

- 1: download windows opentrack installer from the [releases](https://github.com/opentrack/opentrack/releases)
- 2: run the installer exe inside the prefix of your game install
- 3: [ incomplete ]

[you are now done with headtracking, handy link to next section](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#udev-rules)


### linuxtrack
- 1: download or build the appimage of fwfa123's fork of uglydwarf's linuxtrack [here](https://gitlab.com/fwfa123/linuxtrackx-ir/-/releases)
- 2: edit the properties of the appimage file with ```alt+enter``` or ```chmod``` and make the file ```executable```
- 3: run the appimage. You will be prompted if you have your trackir5 plugged in to authorize it to automatically create udev rules for the device if you currently lack them, and ask you to enter your sudo password. If you are not comfortable with this, Linuxtrack should provide information on doing this manually as well. Please remeber to reload udev rules and re-plug your device, or, restart your system, when modifing udev. the changes will not take effect until you do.
- 4: under the ```gaming``` tab, you will see the ```prerequisites``` section with [trackir firmware](https://www.trackir.com/downloads/) and [mfc42 libraries](https://download.microsoft.com/download/vc60pro/Update/2/W9XNT4/EN-US/VC6RedistSetup_deu.exe), you will need both. go through the install proccess for these.
- 5: in the ```Gaming``` tab, select ```Custom Prefix``` and point to your game prefix. Alternatively, the ```Steam```(dcs steam edition only) or ```Lutris``` buttons are an easier option if installed with that respective method.
- 6: Configure linuxtrack with your respective hardware under ```device setup``` and ```model setup```, ensuring to save changes at the bottom right.
- 7: Configure profiles in the ``Tracking Setup`` tab. be warned linuxtrack creates new profiles per game, so you will want to edit the default and then remember to ``copy from default`` on that game profile later when you run the game, or your changes here will be ignored.
> [!tip]
> if you are having tracking issues, adjust the settings in device setup, lowering blob size minimum to ~30 helps immensely
> if you are having connetivity issues to the game, try launching and starting linuxtrack before the game is running. Some games only hook headtrackers at launch.

[you are now done with headtracking, handy link to next section](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation#udev-rules)


## UDEV rules
udev rules are used to set permissions and operation mode of a device. There is two methods: ``libusb`` and ``hidraw``. Many joysticks will use ``hidraw`` however some may still require ``libusb``. You should attempt to use ``hidraw`` first, and fall back to ``libusb`` if it does not work.
> [!tip]
> the repo contains pre-made rules in the repo's ``udev`` folder for common devices!

- 1: use a premade udev rule, or, create a new file named ``##-ruleNameHere.rules`` (where ``##`` is replaced with the load order number. for ``hidraw`` use ``40`` and for ``libusb`` set it to ``97``, ex: ``40-virpil.rules``)
- 2: edit the rule to work for your device if needed (please let us know if pre-made rules do not work on your hardware), where idVendor & idProduct are your $VID & $PID. documentation for udev [here](https://www.man7.org/linux/man-pages/man7/udev.7.html). If you need help, join the [matrix](https://matrix.to/#/#dcs-on-linux:matrix.org) server. your file contents should look similar one of the following:

```
# hidraw rule example
KERNEL=="hidraw*", ATTRS{idVendor}=="3344", ATTRS{idProduct}=="*", MODE="0664", TAG+="uaccess"
```
or
```
# libusb rule example

# Virpil
ACTION=="add", \
  ATTRS{idVendor}=="3344", ATTRS{idProduct}=="*", \
  MODE="0660", ENV{ID_INPUT_JOYSTICK}="1", TAG+="uaccess", \
  RUN+="/usr/bin/evdev-joystick --e %E{DEVNAME} --d 0"
```

> [!tip]
> to identify your stick/throttle/pedals VID:PID, run ``lsusb`` in terminal. the output will look like the following: ``Bus ### Device ###: ID $VID:$PID $DeviceName``

- 3: move the file into ``/etc/udev/rules.d/``
- 4: reload your rules by running ``sudo udevadm control --reload && sudo udevadm trigger`` in terminal. you will also need to re-plug your devices afterward. Alternatively, restart your system.

> [!tip]
> If you experience further issues with input devices, check [joystick troubleshooting](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#joystick-issues) for more info

# You are now done, enjoy your flights! You may opt to check out [Optional Extras](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#optional-extras)




# Optional Extras
#### contents:
- [Voice activation](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#voice-activation) [ incomplete ]
- [joystick utilities](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#joystick-utilities) [ incomplete ]
- [VR](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#vr) [ incomplete ]

## Voice Activation
> [!note]
> this segment is incomplete

#### Choose your voice input software:
- [LinVAM](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#LinVAM) [ incomplete ]
- [VoiceAttack with modified speech model](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#VoiceAttack-with-modified-speech-model) [ partially incomplete ]

#### LinVAM
linVAM is a community project, housed [here](https://github.com/stele95/LinVAM)

#### [VoiceAttack](https://voiceattack.com/) with modified speech model
> [!tip]
> VA is not free, nor is it made for linux. if you want to go this route, please use the trial to ensure you are satisfied with the results.

- until someone has time to make a proper writeup here, vsTerminus has a great writeup on this [here](https://gist.github.com/vsTerminus/bf4f0247d75b7c0b747ab04bb34a0999)

## Joystick Utilities
> [!note]
> this segment is incomplete

## VR
> [!warning]
> this segment is incomplete and a stub. Here be dragons. Please report and successes or failures to maintainers via a git issue or [matrix](https://matrix.to/#/#dcs-on-linux:matrix.org) server ping. If you would like to help work on, or wholely take over this section, please refer to the [issue](https://github.com/ChaosRifle/DCS-on-Linux/issues/2) for vr data.

#### contents:
- [VR on Steam game install](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#vr-on-steam-game-install)
- [VR on Standalone game install](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Installation/#vr-on-standalone-game-install)


#### VR on Steam game install
- 1: Consult the [VR on Linux](https://wiki.vronlinux.org/#quickstart) site for your [specific headset](https://wiki.vronlinux.org/docs/hardware/#xr-devices) and install the suggested software to interface with ``OpenXR``. This is likely ``SteamVR``, ``Envision`` or ``WiVRn``
- 2: set steam launch options `WINEJOYSTICK=0 WINEDLLOVERRIDES='wbemprox=n' PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1  %command% --no-launcher --force_enable_VR --force_OpenXR` [(needs verification)](https://github.com/ChaosRifle/DCS-on-Linux/blob/main/CONTRIBUTING.md#needs-verification-tag)
- 2.5: wivrn users will need to add the wivrn parameter that looks like (but may have a different filepath) ``PRESSURE_VESSEL_FILESYSTEMS_RW=/var/lib/flatpak/app/io.github.wivrn.wivrn`` into the list from step 2
- 3: if VR is not working already, you may need to edit your registry entries [as listed here](https://github.com/ChaosRifle/DCS-on-Linux/wiki/Troubleshooting#required-vr-registry-entries)


#### VR on Standalone game install
- 1: Consult the [VR on Linux](https://wiki.vronlinux.org/#quickstart) site for your [specific headset](https://wiki.vronlinux.org/docs/hardware/#xr-devices) and install the suggested software to interface with ``OpenXR``. This is likely ``SteamVR``, ``Envision`` or ``WiVRn``
- 2: launch the game with the arguments needed to enable vr ``--force_enable_VR --force_OpenXR``, and for proton, add the env var ``PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES: 1``. all automated setups should have done this for you. get your headset connected. On Wine helper or lutris: just hit ``play`` in lutris and select ``DCS VR``. 
- 2.5: wivrn users will need to add the wivrn parameter that looks like (but may have a different filepath) ``PRESSURE_VESSEL_FILESYSTEMS_RW=/var/lib/flatpak/app/io.github.wivrn.wivrn`` into their Environment Variables on lutris


> [!note]
> helper/wine: currently depenedent on proton(and thus lutris). fix in the works, help wanted debugging.
