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
