-- File browser beside the focused pane, like a code editor's sidebar.
local terminal = "com.superlogical.terminal"

local function pane_folder(block_id)
  local r = rex.block.call(terminal, "pwd", { block_id = block_id })
  if r and r.path then return r.path end
  if r and r.url then return (r.url:gsub("^file://[^/]*", "")) end
  local p = rex.block.call(terminal, "process", { block_id = block_id })
  if p and p.foreground and p.foreground.cwd then return p.foreground.cwd end
  return nil
end

rex.action{
  name = "files",
  title = "Open File Browser",
  description = "Open yazi in a sidebar to the left of the focused pane, in its folder.",
  keywords = "files explorer tree sidebar yazi",
  run = function(ctx, args)
    local cwd = ctx.block_id and pane_folder(ctx.block_id) or nil
    local _, err = rex.session.new_split{
      anchor_id = ctx.block_id,
      direction = "horizontal",
      side = "before",
      ratio = 0.25,
      focus = true,
      layout = rex.layout.block{
        flavor = terminal .. ".shell",
        options = { command = { "yazi" }, cwd = cwd },
      },
    }
    if err ~= nil then error(err, 0) end
  end,
}

rex.bind("shift+cmd+e", "files")
