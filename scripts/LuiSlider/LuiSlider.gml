/// @title LuiSlider
/// @category Controls
/// @constructor
/// @func LuiSlider([_params])
///@desc Slider with a limited value from and to, e.g. to change the volume.
/// Inherits from [LuiProgressBar](display-luiprogressbar).
///
/// Available parameters:
///
/// - value
/// - min_value
/// - max_value
/// - rounding
/// - display_value
/// - bar_height
/// - color - custom bar accent color
///@arg {Struct} [_params] Struct with parameters
function LuiSlider(_params = {}) : LuiProgressBar(_params) constructor {
	// STATE

	self.can_drag = true;
	
	self.knob_width = 0;
	self.knob_extender = 0;
	
	// Calculate knob width in constructor
	// INTERNALS

	static _initKnobWidth = function() {
		var _style = self.getStyle();
		if !is_undefined(_style.sprite_slider_knob) {
			var _slider_knob_nineslice = sprite_get_nineslice(_style.sprite_slider_knob);
			var _nineslice_left_right = _slider_knob_nineslice.left + _slider_knob_nineslice.right;
			self.knob_width = _nineslice_left_right == 0 ? sprite_get_width(_style.sprite_slider_knob) : _nineslice_left_right;
		}
	}
	
	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();
		// Calculate colors based on state
		var _blend_back = _style.color_back;
		var _blend_accent = !is_undefined(self.bar_color) ? self.bar_color : _style.color_accent;
		var _blend_secondary = _style.color_secondary;
		var _blend_text = _style.color_text;
		var _blend_border = _style.color_border;
		if self.deactivated {
			_blend_back = merge_color(_blend_back, c_black, 0.5);
			_blend_accent = merge_color(_blend_accent, c_black, 0.5);
			_blend_secondary = merge_color(_blend_secondary, c_black, 0.5);
			_blend_text = merge_color(_blend_text, c_black, 0.5);
		} else if self.isMouseHovered() {
			_blend_secondary = merge_color(_blend_secondary, _style.color_hover, 0.5);
		}
		
		// Calculate bar position and size
		var _bar_height = self.bar_height == -1 ? self.height : self.bar_height;
		var _bar_x = self.x;
		var _bar_y = self.y + (self.height - _bar_height) div 2;
		var _bar_w = self.width;
		var _bar_h = _bar_height;
		
		// Base
		if !is_undefined(_style.sprite_progress_bar) {
			draw_sprite_stretched_ext(_style.sprite_progress_bar, 0, _bar_x, _bar_y, _bar_w, _bar_h, _blend_back, _alpha);
		}
		
		// Bar value
		if !is_undefined(_style.sprite_progress_bar_value) {
			draw_sprite_stretched_ext(_style.sprite_progress_bar_value, 0, _bar_x, _bar_y, _bar_w * self.bar_value, _bar_h, _blend_accent, _alpha);
		}
		
		// Border
		if !is_undefined(_style.sprite_progress_bar_border) {
			draw_sprite_stretched_ext(_style.sprite_progress_bar_border, 0, _bar_x, _bar_y, _bar_w, _bar_h, _blend_border, _alpha);
		}
		
		// Text
		if !is_undefined(_style.font_default) {
			draw_set_font(_style.font_default);
		}
		draw_set_color(_blend_text);
		draw_set_alpha(_alpha);
		draw_set_halign(fa_center);
		draw_set_valign(self.is_dragging ? fa_bottom : fa_middle);
		if self.is_dragging {
			draw_text(self.x + self.width * self.bar_value, self.y - 4, self.value);
		} else {
			var _bounds = self._getDrawContentBounds(_style);
			self._drawTruncatedText(_bounds.left + _bounds.width / 2, _bounds.top + _bounds.height / 2,
				string(self.value), _bounds.width, _bounds);
		}
		
		// Slider knob
		var _knob_x = clamp(floor(self.x + self.width * self.bar_value - self.knob_width / 2), self.x, self.x + self.width - self.knob_width);
		var _spr_x1 = _knob_x - self.knob_extender;
		var _spr_y1 = self.y - self.knob_extender;
		var _spr_w = self.knob_width + self.knob_extender*2;
		var _spr_h = self.height + self.knob_extender*2;
		if !is_undefined(_style.sprite_slider_knob) {
			draw_sprite_stretched_ext(_style.sprite_slider_knob, 0, _spr_x1, _spr_y1, _spr_w, _spr_h, _blend_secondary, _alpha);
		}
		
		// Knob border
		if !is_undefined(_style.sprite_slider_knob_border) {
			draw_sprite_stretched_ext(_style.sprite_slider_knob_border, 0, _spr_x1, _spr_y1, _spr_w, _spr_h, _blend_border, _alpha);
		}
	}
	
	// EVENT HANDLERS

	self.addEvent(LUI_EV_CREATE, function(_e) {
		_e._initKnobWidth();
	});
	
	self.addEvent(LUI_EV_POINTER_WHEEL, function(_e, _data) {
		_data.stop_propagation = true;
		if !_e.main_ui.isInputAllowed(_e) return;
		var _wheel_step = max(_e.rounding, (_e.max_value - _e.min_value) * 0.02);
		var _new_value = clamp(_e.value + _data.delta * _wheel_step, _e.min_value, _e.max_value);
		_new_value = _e._calculateValue(_new_value);
		_e.set(_new_value);
	});
	
	self.addEvent(LUI_EV_KEYBOARD_ADJUST, function(_e, _direction) {
		var _step = _e.rounding > 0 ? _e.rounding : (_e.max_value - _e.min_value) * 0.02;
		_e.set(_e._calculateValue(_e.get() + _direction * _step));
	});

	self.addEvent(LUI_EV_DRAGGING, function(_e, _data) {
		var x1 = _e.x;
		var x2 = x1 + _e.width;
		var _new_value = _e._calculateValue((_data.mouse_x - x1) / (x2 - x1) * (_e.max_value - _e.min_value) + _e.min_value);
		_e.set(_new_value);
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
