LIME_RESOLUTION.update();

if keyboard_check_pressed(vk_f9) {
	demoCheckSpacingContracts();
}

var _benchmark = self._showcase_benchmark;
if !is_undefined(_benchmark) && _benchmark.prepareFrame() {
	self.my_ui.update(DT, _benchmark.metrics);
} else {
	self.my_ui.update(DT);
}
