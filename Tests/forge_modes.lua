-- Engine-side Forge mode behavior is tested with the framework integration.
-- PCL owns only the stable bootstrap and must not start on an unknown game.
local root=(os.getenv('PCL_TEST_ROOT')or '.')..'/Source/PreconstructionLibraryProbe/Scripts/'
local original=loadfile
for _,compatible in ipairs({false,true})do
 local bound,started,ready=0,0,0
 local F={}
 function F.Ready(fn)ready=ready+1;fn()end
 function F.BindMod(id)assert(id=='PreconstructionLibraryProbe');bound=bound+1;return true end
 function F.CheckGameCompatibility(id)assert(id=='PreconstructionLibraryProbe');return compatible,'fixture mismatch' end
 function F.StartIntegration(name)assert(name=='pcl.library');started=started+1;return true end
 loadfile=function(path,...)
  if path:match('api%.lua$')then return function()return F end end
  return original(path,...)
 end
 PCL15181_BOOT=nil
 assert(original(root..'main.lua'))()
 assert(ready==1 and started==(compatible and 1 or 0))
 assert(bound==(compatible and 2 or 1))
 assert(original(root..'main.lua'))()
 assert(ready==1,'duplicate startup must not reinitialize the library')
end
loadfile=original
print('PASS: PCL bootstrap delegates to framework, gates incompatible games and prevents duplicate startup')
