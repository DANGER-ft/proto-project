txt = {}
local tools = { "file", "porn" }
local toolX = 2
local function toolsPanel()
print("activated")
		setTetColor(hexTo565("#1B1811"))
	for i = 1, #tools do
		drawString(tools[i], toolX, 28)
		toolX = toolX + graph.getSize(tools[i])
		drawLine(toolX, 16, toolX, 27, hexTo565("#1B1811"))
	end
end
function txt.loop() end
function txt.print() end
function txt.printOpen() end

function txt.setup()
	kernel.add_process("babuinopis", "null", "txt.loop()", "txt.print()", true, 128, 140, "txt.printOpen()")
	task.remove_function("txt.setup()")
	toolsPanel()
end
