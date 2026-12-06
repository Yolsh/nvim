require("mini.cursorword").setup()

local indents = require("mini.indentscope")

indents.setup({
	symbol = "│",
	draw = {
		delay = 10,
		animation = indents.gen_animation.linear({
			duration = 15,
			unit = "step",
			easing = "out",
		}),
	},
})

local hipatterns = require("mini.hipatterns")

hipatterns.setup({
	highlighters = {
		hex_color = hipatterns.gen_highlighter.hex_color(),
	},
})
