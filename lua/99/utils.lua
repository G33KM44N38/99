local M = {}
--- TODO: some people change their current working directory as they open new
--- directories.  if this is still the case in neovim land, then we will need
--- to make the _99_state have the project directory.
--- Auto-creates the temp file to ensure it exists before opencode tries to write to it
--- @return string
function M.random_file()
    local tmp_path = string.format(
        "/tmp/99-%d",
        math.floor(math.random() * 10000)
    )
    
    -- Create the temp file so it exists when opencode needs to write to it
    local file = io.open(tmp_path, "w")
    if file then
        file:close()
    end
    
    return tmp_path
end

return M
