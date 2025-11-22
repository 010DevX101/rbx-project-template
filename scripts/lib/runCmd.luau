local process = require("@lune/process")
return function(cmd: string, args: {string}?)
	args = args or {}
	local result = process.exec(cmd, args)
	print(result.stdout, result.stderr)
	if result.code ~= 0 then
		error(`Command failed with code {result.code}: {result.stderr}`)
	end
end
