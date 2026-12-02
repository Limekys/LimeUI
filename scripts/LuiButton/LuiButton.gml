/// @title LuiButton
/// @category Controls
/// @constructor
/// @func LuiButton([_params])
///@desc It's just a button.
/// Inherits from [LuiBase](foundations-luibase).
///
/// Available parameters:
///
/// - text
/// - color
///@arg {Struct} [_params] Struct with parameters
function LuiButton(_params = {}) : LuiBase(_params) constructor {
	// STATE
	
	self.text = _params[$ "text"] ?? "";
	self.button_color = _params[$ "color"] ?? undefined;
	self.icon = {
		sprite: -1,
		width: -1,
		height: -1,
		scale: 1,
		angle: 0,
		color: c_white,
		alpha: 1,
	}
	
	// PUBLIC API

	/// @method setText(_text)
	///@desc Set button text
	///@arg {string} _text
	///@return {Struct} This element
	static setText = function(_text) {
		self.text = _text;
		self.invalidateCache();
		return self;
	}
	
	/// @method setColor(_color)
	///@desc Set custom button color
	///@arg {any} _color
	///@return {Struct} This element
	static setColor = function(_color) {
		self.button_color = _color;
		self.invalidateCache();
		return self;
	}
	
	/// @method setIcon(_sprite, [_scale], [_angle], [_color], [_alpha])
	///@desc Sets the sprite, scale, rotation, tint and opacity of the button icon.
	///@arg {Asset.GMSprite} _sprite
	///@arg {real} _scale
	///@arg {real} _angle
	///@arg {any} _color
	///@arg {real} _alpha
	///@return {Struct} This element
	static setIcon = function(_sprite, _scale = 1, _angle = 0, _color = c_white, _alpha = 1) {
		self.icon.sprite = _sprite;
		self.icon.scale = _scale;
		self.icon.angle = _angle;
		self.icon.color = _color;
		self.icon.alpha = _alpha;
		if sprite_exists(_sprite) {
			self._calcIconSize();
		}
		self.invalidateCache();
		return self;
	}
	
	// INTERNALS

	/// @pass true
	///@ignore
	/// @pass false
	static _calcIconSize = function() {
		if sprite_exists(self.icon.sprite) {
			var _spr_width = sprite_get_width(self.icon.sprite);
			var _spr_height = sprite_get_height(self.icon.sprite);
			var _scale = min(1, self.height / _spr_height);
			var _base_width = floor(_spr_width * _scale);
			var _base_height = floor(_spr_height * _scale);
			self.icon.width = floor(_base_width * self.icon.scale);
			self.icon.height = floor(_base_height * self.icon.scale);
		}
	}
	
	static _drawIcon = function(_x, _y, _width, _height) {
		if sprite_exists(self.icon.sprite) {
			draw_sprite_stretched_ext(self.icon.sprite, 0, _x, _y, _width, _height, self.icon.color, self.icon.alpha * draw_get_alpha());
		}
	}
	
	/// @pass true
	///@ignore
	/// @pass false
	static _drawIconAndText = function(_text_color, _include_padding = true) {
		if self.text != "" {
			var _style = self.getStyle();
			var _bounds = self._getDrawContentBounds(_style, _include_padding);
			if _bounds.width <= 0 || _bounds.height <= 0 return;

			var _center_x = _bounds.left + _bounds.width / 2;
			var _center_y = _bounds.top + _bounds.height / 2;
			var _alpha = draw_get_alpha();
			if !is_undefined(_style.font_buttons) {
				draw_set_font(_style.font_buttons);
			}
			draw_set_color(_text_color);
			draw_set_alpha(_alpha);
			draw_set_valign(fa_middle);
			
			var _draw_icon = false;
			var _space_width = 0;
			var _text_width = 0;
			var _icon_width = 0;
			var _icon_height = 0;
			if sprite_exists(self.icon.sprite) && self.icon.height > 0 {
				var _scale = min(1, _bounds.height / self.icon.height);
				_icon_width = floor(self.icon.width * _scale);
				_icon_height = floor(self.icon.height * _scale);
				_space_width = string_width(" ");
				_text_width = string_width(self.text);
				_draw_icon = _icon_width > 0 && _icon_height > 0 && _icon_width + _space_width + _text_width <= _bounds.width;
			}
			
			if _draw_icon {
				draw_set_halign(fa_left);
				var _total_width = _icon_width + _space_width + _text_width;
				var _icon_x = floor(_center_x - _total_width / 2);
				var _icon_y = floor(_center_y - _icon_height / 2);
				var _text_x = _icon_x + _icon_width + _space_width;
				self._drawIcon(_icon_x, _icon_y, _icon_width, _icon_height);
				self._drawTruncatedText(_text_x, _center_y, self.text, _bounds.width - _icon_width - _space_width, _bounds);
			} else {
				draw_set_halign(fa_center);
				self._drawTruncatedText(_center_x, _center_y, self.text, _bounds.width, _bounds);
			}
		}
	}
	
	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();
		// Calculate colors
		var _blend_color = self.button_color ?? _style.color_secondary;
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

	self.addEvent(LUI_EV_CREATE, function(_e) {
		if sprite_exists(_e.icon.sprite) {
			_e._calcIconSize();
		}
	});
	
	self.addEvent(LUI_EV_CLICK, function(_e) {
		var _style = _e.getStyle();
		if !is_undefined(_style.sound_click) {
			audio_play_sound(_style.sound_click, 1, false);
		}
	});
	
	self.addEvent(LUI_EV_SIZE_UPDATE, function(_e) {
		if sprite_exists(_e.icon.sprite) {
			_e._calcIconSize();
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
