**English | [Русский](README_ru.md)**

# Iron Nest: Create Edition

A public and free reproduction of Iron Nest from the [famous game](https://store.steampowered.com/app/2950790/IRON_NEST_Heavy_Turret_Simulator) in Minecraft
using [Create: Aeronautics](https://modrinth.com/mod/create-aeronautics) and a bunch of other mods. The contraption has two working guns, a turning turret and
a spacious hull with basic Survival tools and the pilot's cab. It is powered by a Survival-friendly passive steam engine.

This repository currently contains no code, but I will add some in the future for features powered by CC:Tweaked and/or Synaxis.
The contraption itself is provided as an NBT file for [Sable Photomancy](https://modrinth.com/mod/sable-schematic-tool). It is **NOT** compatible with the Schematic
Table from Create.

## AI Disclosure
This project itself currently does not contain any AI-assisted assets, but it heavily relies on some Minecraft mods that are known to be vibecoded and/or containing
AI-generated assets. If you are not fine with adding anything related to AI in your Minecraft modpack, please refrain from downloading this schematic.

This disclaimer also implies that, unless my view on using AI suddenly changes, some AI-assisted assets may appear in future updates without prior notice.
I have a life after all, and I dislike people who fanatically try to cancel AI everywhere. You were warned!

## Deployment Guide
1. Grab Sable Blueprint Tool from Sable Photomancy
2. Press Tab and select the Iron Nest schematics
3. Click RMB on your desired surface
4. Follow instructions on Synaxis motors and CC: Tweaked computers. This includes moving other files from this repository in your save folder or
downloading them right in the game with `wget`.
5. If you have problems, check up the "FAQ and Known Issues"

## Mod List
**Recommended game version:** 1.21.1 with NeoForge

### Required mods
- **Sable Photomancy** - use it to summon the contraption
- **Create**
- **Sable**
- **Create: Copycats+**
- **Create: Aeronautics**
- **Create: Transmissions & Linkage** - each leg must have two hydraulic rods in the Free mode, but Sable Photomancy cannot copy them properly for some reason
- **Let it walk**
- **Create: Big Cannons**
- **Create Deco**
- **Design'n'Decor**
- **Create: Interiors**
- **Create: Steel Armor Blocks**
- **Dashpanel** - as a dependency of Let It Walk!
- **Create: Smoke Stacks**
- **Spotlights or Something** (Searchlights)
- **Create Bits 'n' Bobs**
- **Drive-By-Sable**
- **CC: Tweaked**
- **CC: Sable**
- **CC: Wireless Peripheral Sable**
- **Synaxis**
- **Synaxis: Control Engineering**
- **\[Let it walk\] Control Addition**
- **Create:Artillery**
- **Create: Horns n' Whistles**

### Required fixes
- **Aeronautics: Deployer Direction Fix** - fixes bugs related to Powder Charge orientation
- **Create: Phantom Stress Fix** - fixes phantom stress which causes engine stalling from overstress

### Recommended mods
- **Computer Craft: ReCreated** (resourcepack)
- **Sodium**
- **Distant Horizons** or **Voxy**
- **Separate Sable Render Distance** - prevents fading-out of the Iron Nest in third person and far away
- **Aeronautics Camera Sync**
- **Open Together** or any similar mod
- **Lever Drugster**
- **CBC: Enhanced Shells** and/or **CBC: Advanced Technologies**
- **Contraction Lights**
- **Create: Visible Clipboard**
- **Create: Clipboard Toolkit** - for clipboard overwrite protection
- **Wall Clock and Watches** - provides authentic watches
- **Create: Gunsmithing** or **TaCZ** - lets you protect the Iron Nest from close-range attacks

### Incompatible mods
- **Lithium** - causes frequent sub-level re-assembly which breaks many game mechanics

### Recommended mod configs
- In Create: Big Cannons, disable All Cannon Failures

## FAQ and Known Issues
### How do I get in the Iron Nest?
There are three ways you can get in the Iron Nest:
1. The top trapdoor which can be activated by turning the valve handle on it or by pressing from inside, even when the engine is stopped
2. The docking door which can be opened from inside while the engine is running
3. The emergency exit in the pilot's cab; accessible from the ground if the Walker Core is parked, but it can be opened only from inside

### The top trapdoor does not function. How do I fix it?
It might be a problem on the Drive-by-Sable side. Take Cable and check if the comparator inside the trapdoor is connected to the Synaxis
input port on the other side. The other side now should always work fine.

### Why do I need some manual preparations before I can use my Iron Nest?
These preparations are not critically important for the Iron Nest to function, but you will not get most control feedback until you
complete them. The reason is that CC: Tweaked stores computer filesystems in a seperate sub-directory of the save folder rather than in
NBT data, thus I cannot pack the required software into the contraption schematic. You need to install it manually. Plus, another
CC-related mod, CC Synaxis Connector, has a [critical bug](https://github.com/MIKOALOPEX/CCSynaxisConnector/issues/4) during loading
multiple copies of the same schematic. In order to protect your worlds from crashing and corruption, you also have to manully restore 
some missing Synaxis components and connections.

### Some mechanisms are not working/responsing
This schematic uses a Network Archor to restore the Drive-By-Sable connections. The function is marked as WIP and may have some bugs.
It might also remove all connections from blocks that are not currently on their place as they were moved away as parts of a contraption.
It occurs because Drive-By-Sable links a cable to the block position rather than the block itself, so the Network Anchor might has taken
the empty positions as invalid/outdated outputs and ignored them.


### OK, I got everything working. How do I shoot the turret?
Unlike many other reproductions of Iron Nest, mine repeats the original loading algorithm as close as possible. The only difference is that
you need to manually control assembly and disassembly of the gun with the lever on the gun elevation panel. Assemble it before evelation
and disassemble after you fire it.

Currently, the automation opportunities are limited because no programming is used to implement the gun behavior.
The same goes for manual loading of shells into the revolver magazine, raising of the levers on the fire control console and other things which
the original game does on the background while Minecraft simply doesn't let happen without custom mods or cumbersome workarounds.
