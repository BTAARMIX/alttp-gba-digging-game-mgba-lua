# ALTTP (GBA) - Automated Digging Game Heart Piece (mGBA Lua Script)

A frame-calibrated **Lua script** built and tested specifically for the **[mGBA emulator](https://github.com/mgba-emu/mgba)** (`v0.10+`). It automates the Dark World Digging Game in *The Legend of Zelda: A Link to the Past* (Game Boy Advance version) to easily unlock the **Piece of Heart**.

## Why this script?
- **Built for mGBA:** Works seamlessly with the native Lua scripting engine of the official [mGBA project](https://github.com/mgba-emu/mgba).
- **Console triggers (`go()` / `stop()`):** Intentionally uses Lua console commands rather than gamepad/keyboard hotkeys so it never interferes with your controller mapping or triggers accidentally while playing.
- **37 clean holes in one 30-second run:** Maximizes the 20–30 hole RNG window without wasting frames on skulls, flowers, or fences.
- **TAS-style grid realignment:** Uses intentional 10-frame bumps against obstacles and fences to reset sub-pixel drift and keep Link centered on the 16x16 grid.
- **Turn delay compensation:** Adjusts movement duration on axis changes (`16f` horizontal / `14f` up vs. `11f` straight).

## How to Use (Step-by-Step)

1. **Equip the Shovel** on the `A` button (default item slot).
2. **Open the mGBA Scripting Console:**
   - In the top menu bar of mGBA, go to **`Tools` > `Scripting...`**
   - In the Scripting window that opens, go to **`File` > `Load script...`** and select `digging_game_alttp_gba.lua`. *(The script will wait idle until you trigger it).*
3. **Set the Exact Starting Position:**
   - Stand **outside** the digging field entrance and push Link **all the way to the left against the attendant** (wedged right between the attendant on your left and the wooden fence below you).
4. *(Recommended)* Create a Save State (**`File` > `Quick save`** or **`Shift + F1`**) right before confirming the **80 Rupees** payment so you can easily re-roll the RNG if needed.
5. **Start the Run:**
   - Talk to the attendant (facing left), pay the **80 Rupees**, and **do not move Link** once the dialogue closes.
   - Click the text input bar at the bottom of the mGBA **Scripting** window, type **`go()`**, and press **Enter**.
6. **Collect the Heart Piece:**
   - The script automatically stops at hole #37. If the **Piece of Heart** pops out earlier, type **`stop()`** + **Enter** (or click **`Reset`** in the Scripting window) to regain control and pick it up!
