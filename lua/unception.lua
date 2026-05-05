unception_pipe_path_host_env_var = "NVIM_UNCEPTION_PIPE_PATH_HOST"
local in_terminal_buffer = (os.getenv(unception_pipe_path_host_env_var) ~= nil)

local success, _ = pcall(vim.fn.sockconnect, "pipe", os.getenv(unception_pipe_path_host_env_var), { rpc = true })
if not success then
    in_terminal_buffer = false
end

if in_terminal_buffer then
    require("client.client")
else
    require("server.server")
end

