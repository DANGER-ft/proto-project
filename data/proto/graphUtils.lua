graph = {}
local inputLabel = ""
local color = ""
local btnColor = ""
local text = ""
local textColor = ""
--отсюда текст получать
graph.exitText = ""
--ВСЕ ФУНКЦИИ (если появится больше)
--[[
###################################

1. graph.input(что вводим, цвет фона, цвет кнопок, цвет текста ) <---- поле ввода прерывающее все процессы
вводить ни один из аргументов не обязательно, все опцианальны, если он не последний и после него что то есть то ставьте nil. т.е.
graph.input("jopa", nil, "#3b82f6")   <----- мы не ставим 2 и 4 аргументы и они будут стандартными

###################################





]]

--маин процесс для обработки ввода
function graph.inputTick()
	if #text == 0 then
		drawString(inputLabel, 26, 57)
	else
		drawString(text:sub(-12) .. "_", 26, 57)
	end
	if kernel.pressedKey == "ESC" then
		print("exit")
		kernel.pressedKey = "-1"
		graph.exitText = ""
		task.remove_function("graph.inputTick()")
	end
	if kernel.pressedKey == "ENTER" then
		print("return")
		kernel.pressedKey = "-1"
		graph.exitText = text
		task.remove_function("graph.inputTick()")
	end
	if kernel.pressedKey == "BACKSPACE" then
		print("/b")
		if #text > 0 then
			text = text:sub(1, -2)
		end
		fillRect(25, 56, 78, 9, hexTo565(color))
		kernel.pressedKey = "-1"
	end
	if kernel.pressedKey == "SPACE" then
		text = text .. " "
		fillRect(25, 56, 78, 9, hexTo565(color))
		kernel.pressedKey = "-1"
	end
	if kernel.pressedKey ~= "-1" then
		text = text .. kernel.pressedKey
		fillRect(25, 56, 78, 9, hexTo565(color))
		kernel.pressedKey = "-1"
	end
end
--инициализация
function graph.input(label, col, btnCol, textCol)
	print("input activate")
	--либо ставим юзера либо стандартные если он ничего не вставил
	if label then
		inputLabel = label
	else
		inputLabel = "print..."
	end

	if col then
		color = col
	else
		color = "#556677"
	end

	if btnCol then
		btnColor = btnCol
	else
		btnColor = "#38444f"
	end

	if textCol then
		textColor = textCol
	else
		textColor = "#0e1013"
	end
	setTextColor(hexTo565(textColor))
	text = ""
	fillRect(14, 50, 100, 40, hexTo565(color))
	drawRect(14, 50, 100, 40, hexTo565(kernel.windowOutlineColor))
	drawRect(24, 55, 80, 12, hexTo565(kernel.windowOutlineColor))
	drawString(inputLabel, 26, 57)
	fillRect(24, 75, 30, 11, hexTo565(btnColor))
	fillRect(73, 75, 30, 11, hexTo565(btnColor))
	drawRect(24, 75, 30, 11, hexTo565(kernel.windowOutlineColor))
	drawRect(73, 75, 30, 11, hexTo565(kernel.windowOutlineColor))
	drawString("ESC", 31, 77)
	drawString("ENT", 80, 77)
	--Теперь лучше, раньше был while true
	task.add_function(2, "loop", "graph.inputTick()")
end
function graph.getSize(line)
	return #line * 8
end
