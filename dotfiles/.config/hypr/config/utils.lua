-- Read the current machine's hostname
local function get_hostname()
  local handle = io.popen("uname -n")
  if not handle then
    return "default"
  end
  local host = handle:read("*l")
  handle:close()
  return (host and host ~= "") and host or "default"
end

return {
    get_hostname = get_hostname
}
