///@desc A cached layer: an invisible absolute container whose content is flattened into a texture.
/// Put HUD / windows / popups into separate layers so a change in one doesn't redraw the others.
/// Custom drawing that depends on screen position must invalidate the cache when its appearance changes.
function LuiLayer(_params = {}) : LuiAbsoluteContainer(_params) constructor {
	self._cache_bake_clip = {x1: 0, y1: 0, x2: 0, y2: 0};

	self.addEvent(LUI_EV_CREATE, function(_e) {
		_e.setCacheAsSurface(true);
	});
}
