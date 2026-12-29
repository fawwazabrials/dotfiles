-- Git marks in mini.files: M modified, A added, R renamed, D deleted,
-- U conflict, ? untracked, and a dot on folders that contain changes.
local ns = vim.api.nvim_create_namespace("files_git")
local colors = { M = "Change", R = "Change", ["•"] = "Change", A = "Add", ["?"] = "Add", D = "Delete", U = "Delete" }
local cache = {} -- one entry per repo: { marks = nil until git answers, waiting = buffers }

-- Git gives two letters per file: staged state, then unstaged state
local function to_mark(xy)
  if xy:find("U") or xy == "AA" or xy == "DD" then
    return "U"
  end
  return xy:match("[?DRA]") or (xy:find("C") and "A") or "M"
end

-- Turn the output of git status into a table of full path -> mark
local function parse(root, output)
  local marks = {}
  local function add(path, mark)
    path = root .. "/" .. path:gsub("/$", "")
    marks[path] = mark or marks[path]
    for dir in vim.fs.parents(path) do
      if #dir <= #root then
        break
      end
      marks[dir] = marks[dir] or "•"
    end
  end

  local fields = vim.split(output, "\0", { plain = true, trimempty = true })
  local i = 1
  while i <= #fields do
    local xy, path = fields[i]:sub(1, 2), fields[i]:sub(4)
    add(path, to_mark(xy))
    if xy:find("[RC]") then -- the old name is in the next field
      i = i + 1
      add(fields[i])
    end
    i = i + 1
  end
  return marks
end

local function draw(buf, dir, marks)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
  for line = 1, vim.api.nvim_buf_line_count(buf) do
    -- pcall: the explorer may have closed while git was running
    local ok, entry = pcall(MiniFiles.get_fs_entry, buf, line)
    local mark = ok and entry and marks[dir .. "/" .. entry.name]
    if mark then
      vim.api.nvim_buf_set_extmark(buf, ns, line - 1, 0, {
        virt_text = { { mark, "GitSigns" .. colors[mark] } }, -- shown after the name
      })
    end
  end
end

local function update(buf)
  -- The real path, so folders linked by stow lead to the dotfiles repo
  local path = vim.api.nvim_buf_get_name(buf):match("^minifiles://%d+/(.*)$")
  local dir = path and vim.uv.fs_realpath(path)
  local root = dir and vim.fn.isdirectory(dir) == 1 and vim.fs.root(dir, ".git")
  if not root then
    return
  end

  local repo = cache[root]
  if repo and repo.marks then
    return draw(buf, dir, repo.marks)
  elseif repo then
    repo.waiting[buf] = dir
    return
  end

  repo = { waiting = { [buf] = dir } }
  cache[root] = repo
  local cmd = { "git", "status", "--porcelain=v1", "-z", "--untracked-files=all" }
  vim.system(cmd, { cwd = root }, function(result)
    vim.schedule(function()
      repo.marks = result.code == 0 and parse(root, result.stdout) or {}
      for b, d in pairs(repo.waiting) do
        draw(b, d, repo.marks)
      end
    end)
  end)
end

vim.api.nvim_create_autocmd("User", {
  pattern = "MiniFilesBufferUpdate",
  callback = function(ev)
    update(ev.data.buf_id)
  end,
})

-- Ask git again the next time the explorer opens, and after changing files in it
vim.api.nvim_create_autocmd("User", {
  pattern = { "MiniFilesExplorerClose", "MiniFilesAction*" },
  callback = function()
    cache = {}
  end,
})
