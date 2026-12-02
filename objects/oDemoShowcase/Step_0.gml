LIME_RESOLUTION.update();

if keyboard_check_pressed(vk_f9) {
	demoCheckSpacingContracts();
}

var _benchmark = self._showcase_benchmark;
if !is_undefined(_benchmark) && _benchmark.prepareFrame() {
	var _start = get_timer();
	self.my_ui.update(DT, _benchmark.metrics);
	_benchmark.metrics.update_us = get_timer() - _start;
} else {
	self.my_ui.update(DT);
}
