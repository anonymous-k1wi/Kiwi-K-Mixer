
-- UNIVERSAL TX16 + COMPANION HEADER (Minimalist A1)
local isCompanion = (not lcd.drawScreenTitle) or (LCD_W==nil) or (LCD_W==0)
local W = LCD_W or 480
local H = LCD_H or 272
local function px(x) return math.floor(x*(W/128)) end
local function py(y) return math.floor(y*(H/64)) end
local function drawTextS(x,y,...) return lcd.drawText(px(x),py(y),...) end
local function drawRectS(x,y,w,h,f) return lcd.drawRectangle(px(x),py(y),px(w),py(h),f) end
local function drawFillRectS(x,y,w,h,f) return lcd.drawFilledRectangle(px(x),py(y),px(w),py(h),f) end
local function drawLineS(x1,y1,x2,y2,p,f) return lcd.drawLine(px(x1),py(y1),px(x2),py(y2),p,f) end
local function drawTitleSafe(t,p,g)
 if lcd.drawScreenTitle then lcd.drawScreenTitle(t,p or 0,g or 0)
 else drawTextS(4,4,t,MIDSIZE) end
end
if isCompanion then
 model={deleteFlightModes=function()end,deleteInputs=function()end,deleteMixes=function()end,
 insertInput=function()end,insertMix=function()end,setCustomFunction=function()end,
 getInput=function()return{} end,getMix=function()return{} end,getCustomFunction=function()return{} end}
end
local function preview(name)
 lcd.clear()
 drawTitleSafe(name.." (Preview)",0,0)
 drawTextS(10,40,"Companion Mode - Layout Preview",0)
 drawTextS(10,70,"TX16 = Full Functionality",0)
end

--	 |  / _)         _)       |  /     \  | _)                 
--	 . <   | \ \  \ / | ____| . <     |\/ |  | \ \ /   -_)   _|
--	_|\_\ _|  \_/\_/ _|      _|\_\   _|  _| _|  _\_\ \___| _|  
---------------------------------------------------------------
-- Kiwi-K Mixer Menu
-- This script builds the main menu before launching
-- the robot mix builder or robot mix editor.

-- selection variable
local page_field = 0	-- page field variable

-- detect and change page_field
local function fieldIncDec(event, value, max)
	-- if event should cause decrease
	if event == EVT_VIRTUAL_DEC or event == EVT_VIRTUAL_DEC_REPT then
		-- lower value (but not below zero)
		if value > 0 then
			value = value - 1
		end
	-- elseif event should cause increase
	elseif event == EVT_VIRTUAL_INC or event == EVT_VIRTUAL_INC_REPT then
		-- raise value (but not above max)
		if value < max then
			value = value + 1
		end
	end
	
	return value
end

-- main run function
local function run(event)
        if isCompanion then
            preview("menu")
            return 0
        end


	-- draw common page elements 
	lcd.clear()
	drawTitleSafe("Kiwi-K Robot Mixer", 0, 0)
	drawTextS( 6, 16, "Setup New Robot", MIDSIZE)
	drawTextS( 6, 40, "Update Settings", MIDSIZE)

	-- draw selection boxes based on page_field
	if page_field == 0 then
	    drawFillRectS(2, 13, 124, 18)
	    drawRectS(2, 37, 124, 18)
	elseif page_field == 1 then
	    drawFillRectS(2, 37, 124, 18)
	    drawRectS(2, 13, 124, 18)
	end	
	
	-- handle user inputs
	if event == EVT_VIRTUAL_ENTER then
	    -- open script based on page_field
	    if page_field == 0 then
	      return "define_model.lua"
	    elseif page_field == 1 then
	      return "update_model.lua"
	    end
	else  
		-- otherwise check for page_field changes
		page_field = fieldIncDec(event, page_field, 1)
	end
	
	return 0
end

return { run=run }