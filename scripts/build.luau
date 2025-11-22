local fs = require("@lune/fs")
local runCmd = require("./lib/runCmd")
local processAssets = require("./lib/processAssets")
local installPackages = require("./lib/installPackages")

local packagesInstalled = fs.isDir("Packages") or fs.isDir("ServerPackages")
if not packagesInstalled then
	installPackages()
else
	runCmd("rojo", { "sourcemap", "default.project.json", "-o", "sourcemap.json" })
end

runCmd("darklua", { "process", "--config", ".darklua.json", "src/", "dist/" })
processAssets()
runCmd("rojo", { "build", "-o", "dist/Build.rbxlx" })
