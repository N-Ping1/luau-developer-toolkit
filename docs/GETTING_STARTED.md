
# Luau Developer Toolkit

An open-source collection of reusable Luau utilities, modules, and development resources for Roblox developers.

## About

Luau Developer Toolkit is a modular collection of helper functions designed to simplify common development tasks in Roblox Studio.

The project focuses on reusable code, straightforward implementation, and accessible documentation.

## Features

### Table Utilities
- Shallow table copying
- Deep table copying
- Duplicate removal
- Table merging
- Entry counting
- Value searching

### Math Utilities
- Value clamping
- Linear interpolation
- Number rounding
- Range conversion
- Percentage calculations
- Degree and radian conversion

### Player Utilities
- Character retrieval
- Humanoid retrieval
- Root part retrieval
- Player health checks
- Player searching
- Connected player counting

### Data Utilities
- Number validation
- Array validation
- Type checking
- Required key validation
- String validation
- Custom validation functions

## Repository Structure

```text
src/
├── Utilities/
├── Math/
├── Player/
└── Data/

examples/
docs/
```

## Installation

1. Download or clone this repository.
2. Open Roblox Studio.
3. Create a folder named `LuauDeveloperToolkit` inside ReplicatedStorage.
4. Recreate the folders from the `src` directory inside it.
5. Add each Lua source file as a ModuleScript.
6. Require the modules in your scripts.

Example:

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Toolkit = ReplicatedStorage:WaitForChild("LuauDeveloperToolkit")

local MathUtils = require(Toolkit.Math.MathUtils)

print(MathUtils.lerp(0, 100, 0.5))
```

## Examples

Working usage examples are available in the `examples` directory.

## Documentation

Additional documentation and installation information can be found in the `docs` directory.

## Project Status

Initial development.

Features are being added, tested, and documented as the project grows.

## Contributing

Contributions, suggestions, and bug reports are welcome.

Please open an issue before submitting major changes.

## License

This project is licensed under the MIT License.
See the LICENSE file for details.

