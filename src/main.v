module main

import vweb

struct App {
	vweb.Context
}

fn main() {
	vweb.run(&App{}, 8080)
}

@['/']
fn (mut app App) index() vweb.Result {
	return app.json({
		'name': 'Gavin'
	})
}
