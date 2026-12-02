/// @title LuiToggleSwitch
/// @category Controls
/// @constructor
/// @func LuiToggleSwitch([_params])
///@desc A switch in the form of a small slider that can be in the on and off position
/// Inherits from [LuiBase](foundations-luibase).
///
/// Available parameters:
///
/// - text
/// - value
/// - icon_spacing
///@arg {Struct} [_params] Struct with parameters
function LuiToggleSwitch(_params = {}) : LuiBase(_params) constructor {
	// STATE

	self.value = _params[$ "value"] ?? false;
	self.text = _params[$ "text"] ?? "";
	self.icon_spacing = _params[$ "icon_spacing"] ?? 8;
	
	self.knob_size = 32;
	self.knob_xoffset = 0;
	self.slider_color_value = 0;
	self.draw_width = 0;
	self.draw_height = 0;
	
	// PUBLIC API

	/// @method setText(_text)
	///@desc Set display text (render right of element)
	///@arg {string} _text
	///@return {Struct} This element
	static setText = function(_text) {
		self.text = _text;
		return self;
	}
	
	// INTERNALS

	/// @pass true
	///@ignore
	/// @pass false
	static _updateSlider = function() {
		var _style = self.getStyle();
		var _sprite_height = is_undefined(_style.sprite_toggleswitch) ? self.height : sprite_get_height(_style.sprite_toggleswitch);
		var _bounds = self._getDrawContentBounds(_style);
		self.draw_height = floor(min(_bounds.height, _bounds.width / 2, _sprite_height));
		self.draw_width = self.draw_height * 2;
		self.knob_size = self.draw_height;
		if self.value == false {
			self.slider_color_value = 0;
			self.knob_xoffset = 0;
		} else {
			self.slider_color_value = 1;
			self.knob_xoffset = self.draw_width - self.knob_size;
		}
	}
	
	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();
		var _bounds = self._getDrawContentBounds(_style);
		if _bounds.width <= 0 || _bounds.height <= 0 return;
		var _center_y = _bounds.top + _bounds.height / 2;
		
		// Align slider position
		// Keep the track and knob on the same pixel grid.
		var _slider_x = floor(_bounds.left);
		var _slider_y = floor(_center_y - self.draw_height / 2);
		var _knob_x = _slider_x + round(clamp(self.knob_xoffset, 0, self.draw_width - self.knob_size));
		
		// Base
		if !is_undefined(_style.sprite_toggleswitch) {
			var _blend_color = merge_color(_style.color_back, _style.color_accent, self.slider_color_value);
			if self.deactivated {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
			draw_sprite_stretched_ext(_style.sprite_toggleswitch, 0, _slider_x, _slider_y, self.draw_width, self.draw_height, _blend_color, _alpha);
		}
		// Knob
		if !is_undefined(_style.sprite_toggleswitch_slider) {
			var _blend_color = _style.color_primary;
			if !self.deactivated {
				if self.isMouseHovered() {
					_blend_color = merge_color(_blend_color, _style.color_hover, 0.5);
				}
			} else {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
			draw_sprite_stretched_ext(_style.sprite_toggleswitch_slider, 0, _knob_x, _slider_y, self.knob_size, self.knob_size, _blend_color, _alpha);
		}
		// Knob border
		if !is_undefined(_style.sprite_toggleswitch_slider_border) {
			draw_sprite_stretched_ext(_style.sprite_toggleswitch_slider_border, 0, _knob_x, _slider_y, self.knob_size, self.knob_size, _style.color_border, _alpha);
		}
		// Border
		if !is_undefined(_style.sprite_toggleswitch_border) {
			draw_sprite_stretched_ext(_style.sprite_toggleswitch_border, 0, _slider_x, _slider_y, self.draw_width, self.draw_height, _style.color_border, _alpha);
		}
		// Text
		var _text_width = _bounds.width - self.draw_width - self.icon_spacing;
		if self.text != "" && _text_width > 0 {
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
			var _text_x = _slider_x + self.draw_width + self.icon_spacing;
			self._drawTruncatedText(_text_x, _center_y, self.text, _text_width, _bounds);
		}
	}
	
	// EVENT HANDLERS

	self.addEvent(LUI_EV_CREATE, function(_e) {
		_e._updateSlider();
	});
	
	self.addEvent(LUI_EV_CLICK, function(_e) {
		_e.set(!_e.get());
		var _style = _e.getStyle();
		if _style.sound_click != undefined {
			audio_play_sound(_style.sound_click, 1, false);
		}
	});
	
	self.addEvent(LUI_EV_SIZE_UPDATE, function(_e) {
		_e._updateSlider();
	});

	self.addEvent(LUI_EV_STYLE_UPDATE, function(_e) {
		_e._updateSlider();
	});
	
	self.addEvent(LUI_EV_VALUE_UPDATE, function(_e) {
		var _anim_time = 0.2;
		// Slider animation
		var _target_knob_xoffset = _e.value == false ? 0 : _e.draw_width - _e.knob_size;
		_e.main_ui.animate(_e, "knob_xoffset", _target_knob_xoffset, _anim_time);
		// Slider back color animation
		var _target_color_value = _e.value == true ? 1 : 0;
		_e.main_ui.animate(_e, "slider_color_value", _target_color_value, _anim_time);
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
