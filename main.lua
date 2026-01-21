function initUi()
  app.registerUi({["menu"] = "Previous pen color", ["callback"] = "pen_prev", ["accelerator"] = "<Alt>bracketleft"});
  app.registerUi({["menu"] = "Next pen color", ["callback"] = "pen_next", ["accelerator"] = "<Alt>bracketright"});
  app.registerUi({["menu"] = "Previous highlighter color", ["callback"] = "highlight_prev", ["accelerator"] = "<Alt>braceleft"});
  app.registerUi({["menu"] = "Next highlighter color", ["callback"] = "highlight_next", ["accelerator"] = "<Alt>braceright"});
end

-- format: {color = 0xffffff, name = "white" }
local palette = {}

local last_pen_index = 7

function get_color_index(color_val)
  if(#palette == 0) then
    palette = app.getColorPalette()
  end

  for i, v in pairs(palette) do
    if v["color"] == color_val then
      return i
    end
  end
end

function pen_prev()
  curr_color = get_color_index(app.getToolInfo("pen")["color"])

  if(curr_color == -1) then
    return
  end

  if(curr_color > last_pen_index or curr_color == 1) then
    curr_color = last_pen_index
  else
    curr_color = curr_color - 1
  end

  app.changeToolColor({["color"] = palette[curr_color]["color"], ["tool"] = "pen"})
end

function pen_next()
  curr_color = get_color_index(app.getToolInfo("pen")["color"])

  if(curr_color == -1) then
    return
  end

  if(curr_color < last_pen_index) then
    curr_color = curr_color + 1
  else
    curr_color = 1
  end

  app.changeToolColor({["color"] = palette[curr_color]["color"], ["tool"] = "pen"})
end

function highlight_prev()
  curr_color = get_color_index(app.getToolInfo("highlighter")["color"])

  if(curr_color == -1) then
    return
  end

  if(curr_color > last_pen_index + 1) then
    curr_color = curr_color - 1
  else
    curr_color = #palette
  end

  app.changeToolColor({["color"] = palette[curr_color]["color"], ["tool"] = "highlighter"})
end

function highlight_next()
  curr_color = get_color_index(app.getToolInfo("highlighter")["color"])

  if(curr_color == -1) then
    return
  end

  if(curr_color == #palette or curr_color < last_pen_index) then
    curr_color = last_pen_index + 1
  else
    curr_color = curr_color + 1
  end

  app.changeToolColor({["color"] = palette[curr_color]["color"], ["tool"] = "highlighter"})
end