local fs = require("@lune/fs")

local assetFileTypes = {
	".rbxmx",
	".rbxm",
	".model.json"
}

local function isValidAssetFileType(file: string): boolean
	for _, fileType in assetFileTypes do
		if string.sub(file, -#fileType) == fileType then
			return true
		end
	end
	return false
end

function traverseFileDirectory(path: string)
	for _, file in fs.readDir(path) do
		local currentPath = `{path}/{file}`
		if fs.isDir(currentPath) then
			traverseFileDirectory(currentPath)
		elseif fs.isFile(currentPath) and isValidAssetFileType(file) then
			local destinationPath = string.gsub(path, "^src/", "dist/")
			if not fs.isDir(destinationPath) then
				fs.writeDir(destinationPath)
			end
			fs.writeFile(`{destinationPath}/{file}`, fs.readFile(currentPath))
		end
	end
end

return function()
	traverseFileDirectory("src")
end
