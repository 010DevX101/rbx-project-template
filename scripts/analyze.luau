local fs = require("@lune/fs")
local runCmd = require("./lib/runCmd")
local installPackages = require("./lib/installPackages")

local TYPE_DEFS = "https://raw.githubusercontent.com/JohnnyMorganz/luau-lsp/main/scripts/globalTypes.d.lua"

local packagesInstalled = fs.isDir("Packages") or fs.isDir("ServerPackages")
if not packagesInstalled then
	installPackages()
else
	runCmd("rojo", { "sourcemap", "default.project.json", "-o", "sourcemap.json" })
end

runCmd("curl", { "-O", TYPE_DEFS })
runCmd("luau-lsp", { "analyze", "--definitions=globalTypes.d.lua", "--base-luaurc=.luaurc",
    "--sourcemap=sourcemap.json", "--settings=.vscode/settings.json",
    "--no-strict-dm-types", "--ignore", "Packages/**/*.lua", "--ignore", "Packages/**/*.luau",
    "src/"
})
