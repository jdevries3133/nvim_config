local oc = require("oc-snack")
local shortcuts = require("shortcuts").my_custom_shortcuts
local apply_shortcut = require("shortcuts").apply_shortcut

-- Optional: configure the plugin. All fields have sensible defaults.
oc.setup({
  session = {
    scope = "directory",
  },
  hooks = {
    after_zoing = function(ctx)
      local function tmux_slug(value)
        return (tostring(value or ""):lower():gsub("[^a-z]+", "-"):gsub("^%-+", ""):gsub("%-+$", ""))
      end

      local tmux_name = tmux_slug(ctx.title)
      if tmux_name == "" then
        tmux_name = "zoing-" .. tmux_slug(ctx.session_id):sub(-6)
        tmux_name = tmux_name:gsub("%-+$", "")
        if tmux_name == "zoing-" or tmux_name == "zoing" then
          tmux_name = "zoing"
        end
      end
      local bind_cmd = string.format(
        "lua local oc = require('oc-snack'); oc.set_current_session({ id = %s }); oc.view()",
        vim.json.encode(ctx.session_id)
      )
      local shell = vim.env.SHELL or vim.o.shell
      local nvim_cmd = string.format("nvim -c %s", vim.fn.shellescape(bind_cmd))
      -- Keep an interactive shell in the session after nvim exits.
      local tmux_cmd = string.format("%s; exec %s -i", nvim_cmd, vim.fn.shellescape(shell))

      vim.system({
        "tmux",
        "new-session",
        "-d",
        "-s",
        tmux_name,
        "-c",
        ctx.directory,
        tmux_cmd,
      }, { text = true }, function(result)
        vim.schedule(function()
          if result.code ~= 0 then
            vim.notify(
              "zoing tmux failed: " .. tostring(result.stderr or ""),
              vim.log.levels.ERROR
            )
            return
          end
          vim.notify(
            ("zoing in %s (tmux attach -t %s)"):format(ctx.directory, tmux_name)
          )
        end)
      end)
    end,
  },
})

-- Keymaps are intentionally not installed by the plugin; set them yourself.
apply_shortcut("n", shortcuts.opencode_submit_prompt, function()
  oc.prompt()
end, { desc = "OpenCode: submit prompt" })

apply_shortcut("x", shortcuts.opencode_submit_prompt, function()
  oc.prompt_visual()
end, { desc = "OpenCode: submit prompt with selection" })

apply_shortcut("n", shortcuts.opencode_select_session, function()
  oc.select_session()
end, { desc = "OpenCode: select session" })

apply_shortcut("n", shortcuts.opencode_new_session, function()
  oc.new_session()
end, { desc = "OpenCode: new session" })

apply_shortcut("n", shortcuts.opencode_open_web, function()
  oc.open_web()
end, { desc = "OpenCode: open web client" })

apply_shortcut("n", shortcuts.opencode_view, function()
  oc.view()
end, { desc = "OpenCode: view session timeline" })

apply_shortcut("n", shortcuts.opencode_zoing, function()
  oc.zoing()
end, { desc = "OpenCode: zoing (new worktree session)" })
