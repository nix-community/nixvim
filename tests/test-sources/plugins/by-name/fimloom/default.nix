let
  # Avoid contacting a backend when FIMLoom's setup probes health.
  mockHealth = ''
    local providers = require("fimloom.providers")
    providers.health = function(_, callback)
      callback({ ok = true, ready = true })
      return { cancel = function() return false end }
    end
    require("fimloom.transport").request = function()
      error("unexpected transport request in FIMLoom test")
    end
  '';
in
{
  disabled = {
    plugins.fimloom.enable = false;
  };

  empty = {
    extraConfigLuaPost = ''
      local ok, err = pcall(function()
        local api = require("fimloom")
        assert(api.is_configured(), "setup did not run")
        assert(vim.fn.executable("curl") == 1, "curl missing")
        vim.cmd("runtime plugin/fimloom.lua")
        assert(vim.fn.exists(":FIMLoom") == 2, "command missing")
      end)
      if not ok then
        io.stderr:write(tostring(err), "\\n")
        vim.cmd("cquit 1")
      end
    '';

    plugins.fimloom.enable = true;
    extraConfigLuaPre = mockHealth;
  };

  example = {
    extraConfigLuaPost = ''
      local ok, err = pcall(function()
        local api = require("fimloom")
        assert(api.is_configured(), "setup did not run")
        assert(vim.fn.executable("curl") == 1, "curl missing")
        vim.cmd("runtime plugin/fimloom.lua")
        assert(vim.fn.exists(":FIMLoom") == 2, "command missing")
        assert(api.get_config().completion.debounce_ms == 321,
          "custom settings not applied")
      end)
      if not ok then
        io.stderr:write(tostring(err), "\\n")
        vim.cmd("cquit 1")
      end
    '';

    plugins.fimloom = {
      enable = true;
      settings = {
        provider = "llamacpp";
        endpoint = "http://127.0.0.1:9012";
        completion.debounce_ms = 321;
        server.auto_start = false;
      };
    };
    extraConfigLuaPre = mockHealth;
  };
}
