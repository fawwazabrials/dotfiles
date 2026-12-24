-- Parameters for each row, such as count(label?: string).
-- Servers often leave them out of the list, so ask for them and redraw the menu.
local signatures = setmetatable({}, { __mode = "k" })
local redraw_queued = false

local function redraw()
  if redraw_queued then
    return
  end
  redraw_queued = true
  vim.defer_fn(function()
    redraw_queued = false
    local menu = require("blink.cmp.completion.windows.menu")
    if menu.win:is_open() then
      menu.open_with_items(menu.context, menu.items)
    end
  end, 20)
end

local function find_signature(item)
  local docs = type(item.documentation) == "table" and item.documentation.value or item.documentation
  local name = vim.pesc(item.label)
  for _, text in ipairs({ item.detail or "", docs or "" }) do
    local found = text:match(name .. "(%b())") or text:match(name .. "%b<>(%b())") or text:match("^func(%b())")
    if found then
      return (found:gsub("%s+", " "))
    end
  end
  return ""
end

return function(ctx)
  local callable = ctx.kind == "Function" or ctx.kind == "Method" or ctx.kind == "Constructor"
  if not callable or ctx.source_id ~= "lsp" or ctx.label_detail ~= "" or ctx.label:find("(", 1, true) then
    return ""
  end

  local item = ctx.item
  if not signatures[item] then
    signatures[item] = find_signature(item)
    if signatures[item] == "" then
      local context = require("blink.cmp.completion.windows.menu").context
      require("blink.cmp.sources.lib").resolve(context, item):map(function(resolved)
        signatures[item] = find_signature(resolved)
        if signatures[item] ~= "" then
          redraw()
        end
      end)
    end
  end
  return signatures[item]
end
