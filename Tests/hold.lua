local f=0
local mt=emu.memType.nesMemory
local function r(a) return emu.read(a,mt) end
local out=io.open('hold_test.tsv','w')
local phases={
 {760,940,true,true,false,1,'hold A 180 frames'},
 {940,941,true,false,false,1,'one frame release'},
 {941,1001,true,true,false,1,'bounce A'},
 {1001,1003,true,false,false,1,'two frame release'},
 {1003,1063,true,true,false,1,'bounce A again'},
 {1063,1123,true,false,true,1,'direct A to B without release'},
 {1123,1143,false,false,true,1,'release SELECT with B held'},
 {1143,1203,true,false,true,1,'repress SELECT with B held'},
 {1203,1209,true,false,false,1,'stable release'},
 {1209,1389,true,false,true,0,'hold B 180 frames'},
 {1389,1395,true,false,false,0,'stable release'},
 {1395,1400,true,false,true,4,'previous wrap'},
 {1400,1406,true,false,false,4,'stable release'},
 {1406,1411,true,true,false,0,'next wrap'},
 {1411,1417,true,false,false,0,'stable release'},
 {1417,1422,true,true,true,0,'both buttons ignored'},
 {1422,1428,true,false,false,0,'stable release'},
 {1428,1433,true,true,false,1,'next after both buttons'},
 {1433,1439,true,false,false,1,'stable release'},
 {1439,1444,true,true,false,2,'next with SELECT still held'},
 {1444,1450,true,false,false,2,'stable release'},
 {1450,1455,true,true,false,3,'next with SELECT still held'},
 {1455,1470,false,false,false,3,'release all'},
}
local errors=0
local transitions=0
local last=0
emu.addEventCallback(function()
 local input={start=f<200,up=f>=260 and f<300,left=f>=300 and f<316,a=f>=320 and f<325,down=f>=700 and f<720}
 for _,p in ipairs(phases) do if f>=p[1] and f<p[2] then input.select=p[3];input.a=p[4];input.b=p[5];break end end
 emu.setInput(input,0)
end,emu.eventType.inputPolled)
emu.addEventCallback(function()
 f=f+1
 if f==750 then last=r(0x40); if last~=0 then errors=errors+1 end end
 if f>760 and f<=1470 then
 local id=r(0x40)
 if id~=last then transitions=transitions+1;out:write(string.format('transition frame=%d %d->%d\n',f,last,id));last=id end
 for _,p in ipairs(phases) do if f==p[2] then
 local ok=id==p[6];if not ok then errors=errors+1 end
 out:write(string.format('%s %s expected=%d actual=%d latch=%d\n',ok and 'PASS' or 'FAIL',p[7],p[6],id,r(0x72))) end end
 end
 if f==1490 then if transitions~=7 then errors=errors+1 end;out:write('transitions='..transitions..' errors='..errors..'\n');out:close();emu.stop(errors==0 and 0 or 1) end
end,emu.eventType.endFrame)
