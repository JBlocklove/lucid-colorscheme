-- Generates extras/ and docs/colors-*.tex from lua/lucid/palette/.

local root = (arg and arg[0] or ""):match("^(.*)[/\\][^/\\]*$") or "."
package.path = root .. "/lua/?.lua;" .. root .. "/lua/?/init.lua;" .. package.path

local ok, err = pcall(require("lucid.extra").build, root)
if not ok then
	io.stderr:write("build.lua: " .. tostring(err) .. "\n")
	os.exit(1)
end
