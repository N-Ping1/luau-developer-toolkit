
# Getting Started

## Requirements

- Roblox Studio
- Basic knowledge of Luau
- A Roblox experience for testing the modules

## Installing the Toolkit

### Step 1: Download the repository

Download the repository using GitHub's Code button or clone it using Git.

### Step 2: Open Roblox Studio

Open your Roblox experience.

### Step 3: Create the toolkit folder

Inside ReplicatedStorage, create a Folder named:

LuauDeveloperToolkit

### Step 4: Create the module folders

Inside LuauDeveloperToolkit, create:

- Utilities
- Math
- Player
- Data

### Step 5: Add the modules

Create a ModuleScript for each source file and paste its corresponding code.

Make sure the ModuleScript names match the original filenames without `.lua`.

### Step 6: Require the modules

Example:

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Toolkit = ReplicatedStorage:WaitForChild("LuauDeveloperToolkit")

local TableUtils = require(Toolkit.Utilities.TableUtils)
local MathUtils = require(Toolkit.Math.MathUtils)
local PlayerUtils = require(Toolkit.Player.PlayerUtils)
local DataUtils = require(Toolkit.Data.DataUtils)
```

## Testing

Test the modules inside Roblox Studio before using them in production experiences.

Use Studio's Output window to identify errors.

## Support

Report bugs and suggest improvements through the repository's GitHub Issues section.
