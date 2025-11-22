local fs = require("@lune/fs")
local runCmd = require("./runCmd")

local function generateTypeDefinitions(dir: string)
	runCmd("wally-package-types", { "--sourcemap", "sourcemap.json", dir })
end

return function()
	runCmd("wally", { "install" })
	runCmd("rojo", { "sourcemap", "default.project.json", "-o", "sourcemap.json" })
	if fs.isDir("Packages") then
		generateTypeDefinitions("Packages")
	end
	if fs.isDir("ServerPackages") then
		generateTypeDefinitions("ServerPackages")
	end
end
