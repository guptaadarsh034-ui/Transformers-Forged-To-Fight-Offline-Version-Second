# Rise of Cybertron — Godot Android Prototype

This folder is a self-contained Godot 4.3+ 3D gameplay prototype using only generated primitive meshes and built-in materials. It is a separate prototype; it does not patch or replace the proprietary Transformers: Forged to Fight APK.

## Prototype features
- Procedurally built industrial arena with collision.
- Third-person player capsule, directional movement, melee strike.
- Three enemy bots that pursue and attack the player.
- A simple drivable vehicle interaction.
- On-screen mobile movement and action buttons.
- Mobile-friendly Compatibility renderer and no external asset dependencies.

## Open and run
Open this folder in Godot 4.3 or newer and run scenes/main.tscn. Keyboard test controls: WASD to move, Space to strike, E to enter/exit the nearby vehicle. Android touch controls are built into the scene.

## Android export
Install the matching Godot export templates, configure Android SDK/JDK paths in Editor Settings, add Android export presets, and export an APK. This repository does not contain a signing key. Use your own keystore for release signing.

## Limitations
This is a gameplay foundation, not a finished open-world campaign. It uses placeholder primitive geometry, has no transformer animation or vehicle-to-robot transformation, and has not been profiled on an OPPO F29. A 60 FPS target is a performance goal, not a measured result.
