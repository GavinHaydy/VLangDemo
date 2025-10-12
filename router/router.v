module router

import gui

// Tree View
// =============================

@[heap]
pub struct ListBoxApp {
pub mut:
	multiple_select bool
	selected_values []string
}

// fn on_select(id string, mut w gui.Window) {
// 	mut app := w.state[ListBoxApp]()
// 	app.selected_id = id
// }

pub fn menu(mut window gui.Window) gui.View {
	// w, h := window.window_size()
	app := window.state[ListBoxApp]()

	return gui.row(
		width:   60
		height:  350
		sizing:  gui.fixed_fixed
		content: [
			gui.list_box(
				id_scroll: 1
				multiple:  app.multiple_select
				selected:  app.selected_values
				sizing:    gui.fit_fill
				data:      [
					gui.list_box_option('---States', ' '),
					gui.list_box_option('Alabama', 'AL'),
					gui.list_box_option('Alaska', 'AK'),
					gui.list_box_option('Arizona', 'AZ'),
					gui.list_box_option('Arkansas', 'AR'),
				]
				on_select: fn (value []string, mut e gui.Event, mut w gui.Window) {
					mut app := w.state[ListBoxApp]()
					app.selected_values = value
					e.is_handled = true
				}
			),
		]
	)
}
