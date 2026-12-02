/// @title LuiBox
/// @category Containers
/// @constructor
/// @func LuiBox([_params])
/// @desc Colored and may be transparent rectangle area.
/// Inherits from [LuiBase](foundations-luibase).
///
/// Available parameters:
///
/// - color
/// - alpha
/// - corner_radius - corner radius in GUI pixels, defaults to 0
/// @arg {Struct} [_params] Struct with parameters
function LuiBox(_params = {}) : LuiBase(_params) constructor {
	// STATE

	self.color = _params[$ "color"] ?? c_black;
	self.alpha = _params[$ "alpha"] ?? 0.5;
	self.corner_radius = max(0, _params[$ "corner_radius"] ?? 0);
	
	// PUBLIC API

	/// @method setColor(_color)
	/// @desc Set color for block area (default is c_black)
	/// @arg {any} _color
	///@return {Struct} This element
	static setColor = function(_color) {
		self.color = _color;
		return self;
	}
	
	/// @method setAlpha(_alpha)
	/// @desc Set alpha for block area (default is 0.5)
	/// @arg {real} _alpha
	///@return {Struct} This element
	static setAlpha = function(_alpha) {
		self.alpha = _alpha;
		return self;
	}

	// DRAW

	self.draw = function() {
		var _alpha = draw_get_alpha();
		var _radius = min(self.corner_radius, min(self.width, self.height) * 0.5);
		draw_set_alpha(self.alpha * _alpha);
		draw_set_color(self.color);
		if _radius > 0 {
			draw_roundrect_ext(self.x, self.y, self.x + self.width, self.y + self.height, _radius, _radius, false);
		} else {
			draw_rectangle(self.x, self.y, self.x + self.width, self.y + self.height, false);
		}
		draw_set_alpha(_alpha);
	}
}
