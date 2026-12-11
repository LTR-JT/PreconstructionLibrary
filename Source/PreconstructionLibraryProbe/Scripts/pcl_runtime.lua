-- Legacy entrypoint retained; all game integration is framework-owned.
local scripts=assert(debug.getinfo(1,'S').source:match('^@(.*[\\/])'))
local root=scripts..'../../shared/BladesongFramework/'
local F=assert(loadfile(root..'api.lua'))(root)
assert(F.BindMod('PreconstructionLibraryProbe'))
local ok,why=F.StartIntegration('pcl.library')
if not ok then print('[PCL] '..tostring(why)..'\n')end
