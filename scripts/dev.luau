local fs = require("@lune/fs")
local task = require("@lune/task")
local runCmd = require("./lib/runCmd")
local installPackages = require("./lib/installPackages")

if not fs.isDir("Packages") or not fs.isDir("ServerPackages") then
	installPackages()
end

if not fs.isDir("dist") then
	runCmd("lune", { "run", "scripts/build" })
end

task.spawn(runCmd, "rojo", { "sourcemap", "default.project.json", "-o", "sourcemap.json", "--watch" })
task.spawn(runCmd, "darklua", { "process", "--config", ".darklua.json", "--watch", "src/", "dist/" })
