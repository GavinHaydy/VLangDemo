module layouts

import gui
import router

pub fn layout_component(mut w gui.Window) gui.View {
	width, height := w.window_size()

	return gui.row(
		width:   width
		height:  height
		sizing:  gui.fixed_fixed
		content: [
			gui.column(
				fill:       true
				sizing:     gui.fill_fill
				max_width:  150
				max_height: 330
				h_align:    .center
				v_align:    .middle
				color:      gui.rgb(215, 125, 0)
				content:    [router.menu(mut w)]
			),
			gui.column(
				text:      ' Container Title  '
				sizing:    gui.fill_fill
				h_align:   .end
				v_align:   .bottom
				min_width: 150
				color:     gui.theme().text_style.color
				content:   [
					gui.text(
						text:       'There!'
						text_style: gui.TextStyle{
							...gui.theme().b1
							size: gui.theme().size_text_large
						}
					),
				]
			),
		]
	)
}
