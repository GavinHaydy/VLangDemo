module main

// fn two_sum(num []int, target int) []int{
// 	mut seen := map[int]int{}
// 	for k,v in num{
// 		println("${k},${v}")
// 		c := target - v
// 		if c in x {
// 			return [seen[c],k]
// 		}
// 		seen[v] = k
// 	}
// 	return []
// }
//
// fn main() {
//
// 	nums := [2,7,11,15]
// 	target := 9
// 	println(two_sum(nums,target))
//
//
// 	for i in 1..10{
// 		for j in 1.. i+1 {
// 			print("${j}*${i}=${i*j}\t")
// 		}
// 		println("")
// 	}
// }
//
import gui

fn main() {
	mut window := gui.window(
		width:   300
		height:  350
		title:   'two panel'
		on_init: fn (mut w gui.Window) {
			w.update_view(main_view)
		}
	)
	window.set_theme(gui.theme_dark_bordered)
	window.run()
}

fn main_view(mut w gui.Window) gui.View {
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
				content:    [
					gui.text(
						text:       'Hello'
						text_style: gui.TextStyle{
							...gui.theme().b2
							color: gui.black
						}
					),
				]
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
