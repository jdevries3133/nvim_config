local oc = require("oc-snack")
local shortcuts = require("shortcuts").my_custom_shortcuts
local apply_shortcut = require("shortcuts").apply_shortcut

-- Optional: configure the plugin. All fields have sensible defaults.
oc.setup({
  session = {
    scope = "directory",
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
