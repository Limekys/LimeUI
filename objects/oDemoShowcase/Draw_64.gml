if array_length(self._showcase_surface_views) > 0 {
	if !surface_exists(self._showcase_surface) {
		self._showcase_surface = surface_create(224, 112);
		if surface_exists(self._showcase_surface) {
			var _alpha = draw_get_alpha();
			var _color = draw_get_color();
			surface_set_target(self._showcase_surface);
			draw_clear(#263449);
			draw_set_alpha(1);
			for (var i = 0; i < 7; i++) {
				draw_set_color(i mod 2 == 0 ? #649BDB : #4E9E94);
				draw_rectangle(i * 32, 0, i * 32 + 24, 112, false);
			}
			draw_set_color(c_white);
			draw_circle(112, 56, 28, false);
			surface_reset_target();
			draw_set_alpha(_alpha);
			draw_set_color(_color);
			for (var i = 0; i < array_length(self._showcase_surface_views); i++) {
				self._showcase_surface_views[i].setSurface(-1);
			}
		}
	}
	if surface_exists(self._showcase_surface) {
		for (var i = 0; i < array_length(self._showcase_surface_views); i++) {
			var _view = self._showcase_surface_views[i];
			if _view.get() != self._showcase_surface {
				_view.setSurface(self._showcase_surface);
			}
		}
	}
}

var _benchmark = self._showcase_benchmark;
if !is_undefined(_benchmark) && _benchmark.running && _benchmark.sample_ready {
	var _start = get_timer();
	self.my_ui.render(_benchmark.metrics);
	_benchmark.metrics.render_us = get_timer() - _start;
} else {
	self.my_ui.render();
}
if !is_undefined(_benchmark) {
	_benchmark.recordFrame();
}
