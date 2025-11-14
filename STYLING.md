# Styling Guide
When working on a project with other collaborators, establishing a set of styling guidelines that all developers can follow is mandatory in order to maintain a clean codebase.

## Contexts and Directories
Inside the `src/` directory, the project is split into four main folders:
- `src/Shared`
- `src/Client`
- `src/Server`
- `src/Network`

### Shared
- Can be accessed by both the **client** and the **server** contexts, ideal to store common directories.
- Contains `Controllers`, modules required and started by the client

### Client
- Contains a **single-entry point** (`init.client.luau`) (often referred to as Single-Script Architecture), from which `Controllers` are started in a defined order

### Server
- Contains a **single-entry point** (`init.server.luau`) (often referred to as Single-Script Architecture), from which `Services` are started in a defined order
- Holds the `Services` directory, storing modules ran by the server

### Network
- **Not** synced to Roblox.
- Contains Blink files which define network descriptions using the Blink IDL. More information on the [Blink IDL compiler for networking](https://1axen.github.io/blink/)

## File and Directory Naming Conventions
- For file and directory names **inside** `src/`, **PascalCase** should be used
- Aside from `src/Network`, these are the files that sync to Roblox
- In the root directory, **snake_case** should be preferred

### Suffixes
- Suffixes for file names should always be avoided as they are redundant. (e.g. in `src/Controllers`, the Market controller should not be named `MarketController.luau` as it is already clear it is a Controller. Instead, it should be named `Market.luau`)
- When requiring the module it will be clear whether it is a Controller or any other sort of script because of the file path

## Modules
- Modules should be required using [string paths](https://rfcs.luau.org/new-require-by-string-semantics.html) and [aliases](https://rfcs.luau.org/require-by-string-aliases.html) across all the codebase for consistency
- Absolute paths should be preferred to ensure little to no code refactoring is required in case files are moved

### Services and Controllers
- Optional `.start` function ran by the respective single-entry point. This function should initialize the module
- Otherwise, a clean API can be exposed for other **Services** or **Controllers**

## Identifiers
- Identifiers such as function and variable names should use **camelCase**
Exceptions include:
  - Functions returned by **UI components** should use **PascalCase**
  - Variables referencing **Services** or **Controllers** should use **PascalCase**
  - **Type names** should be written in **PascalCase** while their members should use **camelCase**
  - **Constants** should be written in **SCREAMING_SNAKE_CASE** to differentiate them from regular variables
  - Variables that make reference to **Roblox services** should be written in **PascalCase**
  - **Classes**, whether part of a package or not, should be written in **PascalCase**

- **Acronyms** inside names such as HTTP in `HttpService` should remain in **PascalCase** for all exceptions covered except constants and type members
