-- Genuine controller-driven boot, Xemn selection, item-screen exit, all ten adjacent swaps.
-- No RAM writes. Additional fixture tests required for progression and equipment.
local f=0
local mt=emu.memType.nesMemory
local function r(a) return emu.read(a,mt) end
local out=io.open('smoke.tsv','w')
local stats={{18,3,1,16},{20,2,2,24},{20,1,3,32},{26,1,3,32},{18,3,5,8}}
local palettes={{15,15,42,54},{15,12,37,54},{15,12,60,54},{15,6,21,54},{15,6,48,37}}
local errors=0
local function check(ok,msg) if not ok then errors=errors+1;out:write('FAIL '..msg..'\n') end end
local function screenshot(id)
 local p=io.open('char'..id..'.png','wb');if p then p:write(emu.takeScreenshot());p:close() end
end
emu.addEventCallback(function()
 local slot=math.floor((f-760)/20)
 local chord=slot>=0 and slot<10 and (f-760)%20<5
 emu.setInput({start=f<200,up=f>=260 and f<300,left=f>=300 and f<316,a=(f>=320 and f<325) or (chord and slot<5),b=chord and slot>=5,down=f>=700 and f<720,select=chord},0)
end,emu.eventType.inputPolled)
emu.addEventCallback(function()
 f=f+1
 if f==750 then
 out:write('start id='..r(0x40)..' map='..r(0x48)..' life='..r(0x58)..' magic='..r(0x59)..' ladder='..r(0x50)..' jump='..r(0x22)..' block='..r(0x491)..'\n')
 check(r(0x40)==0 and r(0x58)==99,'native start')
 screenshot(0)
 end
 if f>=775 and f<=955 and (f-775)%20==0 then
 local i=(f-775)//20
 local expected=i<5 and (i+1)%5 or (4-(i-5))%5
 local id=r(0x40)
 out:write(string.format('swap %d expected %d actual %d bank %02X HP %d MP %d pos %d/%d/%d map %d/%d latch %d guard %d %d %d\n',i+1,expected,id,r(0x2c),r(0x58),r(0x59),r(0x43),r(0x44),r(0x45),r(0x47),r(0x48),r(0x72),r(0x22),r(0x50),r(0x491)))
 check(id==expected,'character transition '..(i+1));check(r(0x2c)==0x38+expected,'CHR bank')
 for j=1,4 do check(r(0x5b+j)==stats[expected+1][j],'native stats '..j);check(r(0x18f+j)==palettes[expected+1][j],'native palette '..j) end
 check(r(0x58)==99 and r(0x59)==99,'resources')
 if i<4 then screenshot(id) end
 out:flush()
 end
 if f==980 then out:write('errors='..errors..'\n');out:close();emu.stop(errors==0 and 0 or 1) end
end,emu.eventType.endFrame)
