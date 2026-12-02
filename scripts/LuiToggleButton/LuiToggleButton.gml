/// @title LuiToggleButton
/// @category Controls
/// @constructor
/// @func LuiToggleButton([_params])
///@desc Works like checkbox or switch, lights with accent color when value true
/// Inherits from [LuiButton](controls-luibutton).
///
/// Available parameters:
///
/// - text
/// - color
/// - value
///@arg {Struct} [_params] Struct with parameters
function LuiToggleButton(_params = {}) : LuiButton(_params) constructor {
	// STATE

	self.value = _params[$ "value"] ?? false;
	
	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();
		
		// Calculate colors
		var _blend_color = self.value == true ? _style.color_accent : (self.button_color ?? _style.color_secondary);
		var _blend_text = _style.color_text;
		if self.deactivated {
			_blend_color = merge_color(_blend_color, c_black, 0.5);
			_blend_text = merge_color(_blend_text, c_black, 0.5);
		} else if self.isMouseHovered() {
			_blend_color = merge_color(_blend_color, _style.color_hover, 0.5);
			if self.is_pressed {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
		}
		
		// Base
		if !is_undefined(_style.sprite_button) {
			draw_sprite_stretched_ext(_style.sprite_button, 0, self.x, self.y, self.width, self.height, _blend_color, _alpha);
		}
		
		// Icon and text
		self._drawIconAndText(_blend_text);
		
		// Border
		if !is_undefined(_style.sprite_button_border) {
			draw_sprite_stretched_ext(_style.sprite_button_border, 0, self.x, self.y, self.width, self.height, _style.color_border, _alpha);
		}
	}
	
	// EVENT HANDLERS

	self.addEvent(LUI_EV_CLICK, function(_e) {
		_e.set(!_e.get());
	});
}
