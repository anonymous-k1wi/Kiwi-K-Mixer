# A Unified Robot Mixer & Setup Tool for EdgeTX Radios (Radiomaster Pocket, TX16, and more)
The Kiwi-K Mixer is an open-source Lua tool designed to make Combat Robotics and RC Robot configuration simple, 
fast, and repeatable on EdgeTX radios.

Originally created by anonymous-k1wi for the compact Radiomaster Pocket, 
this project inspired me to contribute and help expand its capabilities. My goal is to extend the original work to support larger transmitters like the Radiomaster TX16, improving layout, scaling, and usability—while keeping the core idea intact. This version also includes a Companion-friendly preview mode to make development and testing easier.
Purpose of This Project
Combat robots often require:

- Differential drive  
- Mixer adjustments  
- Motor inversion  
- Servo direction calibration  
- Custom switch/weapon assignment  
- Quick robot setup between matches  

But manually configuring mixers on a radio can be:

- Slow  
- Error-prone  
- Different for every transmitter  
- Hard to teach new builders  

**Kiwi-K Mixer solves this problem** by providing:

✔ Guided robot setup  
✔ Automatic mixer creation  
✔ Simple weapon + drive mapping  
✔ A consistent UI across radios  
✔ A standardized configuration experience  
✔ A preview-safe mode for EdgeTX Companion

This allows drivers and builders to focus on the robot — **not on radio programming**.

##  Key Features
###  1. Setup New Robot
Guided setup for:

- Differential drive robots  
- 2WD combat bots  
- Mixed drive + weapon  
- Servo/ESC assignment  

###  2. Update Existing Settings
Modify common settings:

- Motor direction (L/R invert)  
- Straight-line trim  
- Input mapping  
- Weapon channel assignment  

###  3. Motor Mapping
Visually understand which stick controls:

- Left Motor  
- Right Motor

Includes reversible invert logic.

###  4. Mixer Output Generator
Automatically creates:

- Inputs  
- Mixers  
- Custom Functions  
- Channels  

Without needing to navigate the radio’s model editor.

### 5. Summary Page
Shows the complete robot configuration before saving.

##  TX16 Support (Full Version)
The TX16 full version includes:

- 480×272 UI scaling  
- Minimalist, clean layout  
- Proper spacing and alignment  
- Full mixer and model-editing logic  
- All robot setup functionality  

##  EdgeTX Companion (Preview Mode)
Since Companion cannot run tool scripts, Kiwi-K includes a **safe preview-only mode** that:

- Draws static UI screens  
- Never freezes  
- Allows contributors to verify layout visually  
- Prevents all model writes  

This makes development possible **without the transmitter hardware**.

## 🧩 Code Structure
```
SCRIPTS/
 └── KIWIK/
      ├── menu.lua            -- Main menu UI
      ├── define_model.lua    -- Robot creation logic
      ├── update_model.lua    -- Editing existing settings
      └── KiwiKLoader.lua     -- Entry point for Tools menu
```

A universal header handles:

- TX16 scaling  
- Safe drawing wrappers  
- Companion detection  
- Preview rendering  

##  Installation
###  On Radio (TX16 or Pocket)
Copy the folder:

```
SCRIPTS/KIWIK/
```

to your radio’s SD card, then open:

```
Tools → Kiwi-K Mixer
```

###  On EdgeTX Companion
Copy the same folder into the SD simulation directory.

Companion will automatically enter preview mode.

##  How to Contribute
1. Fork this repository  
2. Clone to VS Code  
3. Add your changes  
4. Create a pull request  

You can develop UI changes entirely in Companion using the preview mode.

##  Limitations
### 1. EdgeTX Companion Cannot Run Real Logic  
Companion does **not** send button events to Tool scripts, so:

- Pages cannot switch using PAGE buttons  
- Real mixer logic cannot run  

This is a system limitation, not a script issue.

### 2. Some radios use different resolutions  
The script uses scaling, but extremely small or unusual screens may require layout adjustments.

### 3. LUA memory limits  
Large robots with many channels may hit limits on some radios.

## Challenges During Development
### ✔ UI Scaling  
Pocket uses a tiny screen → TX16 is much larger.  
We built a full scaling system to support both.

### ✔ Companion Freezing  
Companion freezes when a tool script tries to modify model data.  
We added:

- Safe wrappers  
- Non-interactive preview mode  
- Zero model writes in Companion  

Result: No freezing, stable preview mode.

### ✔ Maintaining Script Core  
We preserved **all original logic** while adding layout and safety improvements.

## ❤️ Acknowledgements
- The anonymous-k1wi 
- The open-source EdgeTX community  
- Contributors improving robot radio tooling  
