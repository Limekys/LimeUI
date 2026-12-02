/// @title LuiCheckbox
/// @category Controls
/// @constructor
/// @func LuiCheckbox([_params])
///@desc A button with a boolean value, either marked or unmarked.
/// Inherits from [LuiBase](foundations-luibase).
///
/// Available parameters:
///
/// - value
/// - text
/// - icon_spacing
///@arg {Struct} [_params] Struct with parameters
function LuiCheckbox(_params = {}) : LuiBase(_params) constructor {
	// STATE

	self.value = _params[$ "value"] ?? false;
	self.text = _params[$ "text"] ?? "";
	self.icon_spacing = _params[$ "icon_spacing"] ?? 8;
	
	// PUBLIC API

	/// @method setText(_text)
	///@desc Set display text of checkbox (render right of checkbox)
	///@arg {string} _text
	///@return {Struct} This element
	static setText = function(_text) {
		self.text = _text;
		return self;
	}
	
	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();
		var _bounds = self._getDrawContentBounds(_style);
		var _size = min(_bounds.width, _bounds.height);
		if _size <= 0 return;
		var _center_y = _bounds.top + _bounds.height / 2;
		var _icon_y = _center_y - _size / 2;
		// Base
		if !is_undefined(_style.sprite_checkbox) {
			var _blend_color = _style.color_back;
			if self.deactivated {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
			draw_sprite_stretched_ext(_style.sprite_checkbox, 0, _bounds.left, _icon_y, _size, _size, _blend_color, _alpha);
		}
		// Pin
		if !is_undefined(_style.sprite_checkbox_pin) {
			var _blend_color = self.value ? _style.color_accent : _style.color_primary;
			if !self.deactivated {
				if self.isMouseHovered() {
					_blend_color = merge_color(_blend_color, _style.color_hover, 0.5);
				}
			} else {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
			draw_sprite_stretched_ext(_style.sprite_checkbox_pin, 0, _bounds.left, _icon_y, _size, _size, _blend_color, _alpha);
		}
		// Text
		if self.text != "" {
			if !self.deactivated {
				draw_set_color(_style.color_text);
			} else {
				draw_set_color(merge_color(_style.color_text, c_black, 0.5));
			}
			draw_set_alpha(_alpha);
			draw_set_halign(fa_left);
			draw_set_valign(fa_middle);
			if !is_undefined(_style.font_default) {
				draw_set_font(_style.font_default);
			}
			var _text_width = max(0, _bounds.width - _size - self.icon_spacing);
			self._drawTruncatedText(_bounds.left + _size + self.icon_spacing, _center_y, self.text, _text_width, _bounds);
		}
		// Border
		if !is_undefined(_style.sprite_checkbox_border) {
			draw_sprite_stretched_ext(_style.sprite_checkbox_border, 0, _bounds.left, _icon_y, _size, _size, _style.color_border, _alpha);
		}
	}
	
	// EVENT HANDLERS

	self.addEvent(LUI_EV_CLICK, function(_e) {
		_e.set(!_e.get());
		var _style = _e.getStyle();
		if !is_undefined(_style.sound_click) {
			audio_play_sound(_style.sound_click, 1, false);
		}
	});
	
	self.addEvent(LUI_EV_MOUSE_ENTER, function(_e) {
		_e.invalidateCache();
	});
	
	self.addEvent(LUI_EV_MOUSE_LEAVE, function(_e) {
		_e.invalidateCache();
	});
	
	self.addEvent(LUI_EV_MOUSE_LEFT_PRESSED, function(_e) {
		_e.invalidateCache();
	});
	
	self.addEvent(LUI_EV_MOUSE_LEFT_RELEASED, function(_e) {
		_e.invalidateCache();
	});
}
