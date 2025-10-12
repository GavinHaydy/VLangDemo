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
import router
import layouts

fn main() {
	mut window := gui.window(
		width:   1980
		height:  1280
		title:   'two panel'
		on_init: fn (mut w gui.Window) {
			w.update_view(layouts.layout_component)
		}
		state:   unsafe { voidptr(&router.ListBoxApp{}) }
	)
	window.set_theme(gui.theme_dark_bordered)
	window.run()
}
