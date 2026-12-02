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
var _check = self._showcase_window_cache;
if !is_undefined(_check) && _check.window.is_destroyed {
	self.my_ui._cache_probe = undefined;
	self._showcase_window_cache = undefined;
	_check = undefined;
}
if !is_undefined(_benchmark) && _benchmark.running && _benchmark.sample_ready {
	var _start = get_timer();
	self.my_ui.render(_benchmark.metrics);
	_benchmark.metrics.render_us = get_timer() - _start;
} else if !is_undefined(_check) {
	self.my_ui.render(_check.metrics);
	var _window = _check.window;
	var _moved = _check.x != _window.x || _check.y != _window.y;
	var _reused = _moved && _check.metrics.bakes == 0 && _window._cache_active;
	var _revision = self.my_ui._layout_revision;
	var _drag_move = _moved && self.my_ui.dragging_element == _window.window_header;
	if _drag_move {
		_check.drag_moves++;
		if _reused {
			_check.drag_reuses++;
		} else {
			var _reason = _check.reason ?? (_check.metrics.surface_recreates > 0 ? "surface recreated" : "no recorded invalidation");
			var _source = _check.source ?? "unknown";
			var _passes = _revision - _check.layout_revision;
			var _detail = $"{_reason} | source {_source} | Flex passes {_passes}";
			if is_undefined(_check.logged_causes[$ _detail]) {
				_check.logged_causes[$ _detail] = true;
				show_debug_message($"[Showcase cached window drag] {_detail}");
			}
		}
	}
	_check.reason = undefined;
	_check.source = undefined;
	_check.layout_revision = _revision;
	_check.x = _window.x;
	_check.y = _window.y;
	if _drag_move || _check.metrics.bakes > 0 {
		_check.first += _check.metrics.first_bakes;
		_check.rebaked += _check.metrics.rebakes;
		_check.recreated += _check.metrics.surface_recreates;
		_check.status.setText($"First bakes {_check.first} | Rebakes {_check.rebaked} | Recreated {_check.recreated} | Drag moves using cache {_check.drag_reuses}/{_check.drag_moves}");
	}
} else {
	self.my_ui.render();
}
if !is_undefined(_benchmark) {
	_benchmark.recordFrame();
}
