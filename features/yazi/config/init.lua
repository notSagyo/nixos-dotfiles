Header:children_add(function()
	if ya.target_family() ~= "unix" then
		return ui.Line({})
	end
	return ui.Span(ya.user_name() .. "@" .. ya.host_name() .. ":"):fg("magenta")
end, 500, Header.LEFT)

th.git = th.git or {}

th.git.added_sign = "A"
th.git.untracked_sign = "U"
th.git.untracked = ui.Style():fg("green")
th.git.updated_sign = "S"
th.git.modified_sign = "M"
th.git.deleted_sign = "D"

require("git"):setup()

-- ~/.config/yazi/init.lua
require("bookmarks"):setup({
	persist = "all",
	file_pick_mode = "parent",
	show_keys = true,
	notify = {
		enable = true,
		timeout = 1,
		message = {
			new = "New bookmark '<key>' -> '<folder>'",
			delete = "Deleted bookmark in '<key>'",
			delete_all = "Deleted all bookmarks",
		},
	},
})
