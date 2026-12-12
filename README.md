**English | [Русский](README_ru.md)**

# Iron Nest: Create Edition

A public and free reproduction of Iron Nest from the [famous game](https://store.steampowered.com/app/2950790/IRON_NEST_Heavy_Turret_Simulator) in Minecraft
using [Create: Aeronautics](https://modrinth.com/mod/create-aeronautics) and a bunch of other mods. The contraption has two working guns, a turning turret and
a spacious hull with basic Survival tools and the pilot's cab. It is powered by a Survival-friendly passive steam engine.

This repository currently contains no code, but I will add some in the future for features powered by CC:Tweaked and/or Synaxis.
The contraption itself is provided as an NBT file for [Sable Photomancy](https://modrinth.com/mod/sable-schematic-tool). It is **NOT** compatible with the Schematic
Table from Create.

## Deployment Guide
1. Grab Sable Blueprint Tool from Sable Photomancy
2. Press Tab and select the Iron Nest schematics
3. Click RMB on your desired surface
4. ???
5. ~~PROFIT~~
6. Check up the "FAQ and Known Issues" section as you might have issues with a 90%+ probability

## Mod List
**Recommended game version:** 1.21.1 with NeoForge

### Required mods
- **Sable Photomancy** - use it to summon the contraption
- **Create**
- **Sable**
- **Create: Copycats+**
- **Create: Aeronautics**
- **Create: Crafts & Additions**
- **Create: Transmissions & Linkage** - each leg must have two hydraulic rods in the Free mode, but Sable Photomancy cannot copy them properly for some reason
- **Let it walk**
- **Create: Big Cannons**
- **Create Deco**
- **Design'n'Decor**
- **Create: Interiors**
- **Create: Steel Armor Blocks**
- **Dashpanel**
- **Dashpanel: Extra**
- **Dashpanel: Expanded**
- **Create: Smoke Stacks**
- **Spotlights or Something** (Searchlights)
- **Create: Bits 'n' Bobs**

### Required but currently not used
- **CC: Tweaked** - might be required due to the pre-placed Monitor blocks

### Required fixes
- **Aeronautics: Deployer Direction Fix** - fixes bugs related to Powder Charge orientation
- **Create: Phantom Stress Fix** - fixes phantom stress which causes engine stalling from overstress

### Recommended mods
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
1. The top trapdoor which can be activated from the either side by pressing the nearby button, even when the engine is stopped
2. The docking door which can be opened from inside while the engine is running
3. The emergency exit in the pilot's cab; accessible from the ground if the Walker Core is parked, but it can be opened only from inside

### The top trapdoor does not function. How do I fix it?
There are two issues, both on the behalf of the used mods:
1. The trapdoor is actually powered by two arrays of water wheels hidden in the side lights. Sable Photomancy might have copied them and
   the water around them with a broken state. Just put a block in the water around them and then destroy it to remove the broken state and
   restore the standby power.
2. Servo Motors from Create: CAA sometimes lose connection to the attached blocks. Try to rotate one with a Wrench for 4 times to unfreeze them.

### The ladder doesn't move up when the trapdoor is closed / The gun loading chute doesn't get unfolded
This might be the same issue with the Servo Motor as I described before. Only a Wrench can fix it without block deconstruction.

### I can see glitched wires all around / Some electrical connectors aren't properly connected
These are issues related to compatibility between Sable and Create: CAA wires. Sometimes, (re-)assembly of a simulated contraption may cause
positioning errors in rendering of CAA wires or even their breakage. The only solution is to destroy connectors with problematic wires and
re-wire new ones. They usual appear in the subordinate sub-levels or are connected to the ones located there.

### OK, I got everything working. How do I shoot the turret?
Unlike many other reproductions of Iron Nest, mine repeats the original loading algorithm as close as possible. The only difference is that
you need to manually control assembly and disassembly of the gun with the lever on the gun elevation panel. Assemble it before evelation
and disassemble after you fire it.

Currently, the automation opportunities are limited because no programming is used to implement the gun behavior.
The same goes for manual loading of shells into the revolver magazine, raising of the levers on the fire control console and other things which
the original game does on the background while Minecraft simply doesn't let happen without custom mods or cumbersome workarounds.
