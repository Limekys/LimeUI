/// @title LuiInput
/// @category Controls
enum LUI_INPUT_MODE {
	text,          // All characters
	password,      // Letters, digits, specific symbols (!?@#$%&_); no spaces
	numbers,       // 0-9
	sint,          // 0-9, "-", no leading zeros, no -0
	letters,       // A-Z, a-z
	alphanumeric   // A-Z, a-z, 0-9
}

/// @constructor
/// @func LuiInput([_params])
///@desc A field for entering text.
/// Inherits from [LuiBase](foundations-luibase).
///
/// Available parameters:
///
/// - value
/// - placeholder
/// - is_masked (bool, default: false, masks text with dots)
/// - max_length
/// - input_mode (LUI_INPUT_MODE: text, password, numbers, sint, letters, alphanumeric)
/// - excluded_chars (string of forbidden chars, e.g. "!@#")
/// - allowed_chars (string of allowed chars, e.g. "!@", takes priority over excluded_chars)
///@arg {Struct} [_params] Struct with parameters
function LuiInput(_params = {}) : LuiBase(_params) constructor {
	// STATE

	self._blocks_keyboard_shortcuts = true;

	self.value = string(_params[$ "value"] ?? "");
	self.placeholder = _params[$ "placeholder"] ?? "";
	self.is_masked = _params[$ "is_masked"] ?? false;
	self.max_length = _params[$ "max_length"] ?? 255;
	self.input_mode = _params[$ "input_mode"] ?? LUI_INPUT_MODE.text;
	self.excluded_chars = _params[$ "excluded_chars"] ?? "";
	self.allowed_chars = _params[$ "allowed_chars"] ?? "";
    
	self.is_incorrect = false;
	self._caret_text = "";
	self.cursor_timer = time_source_create(time_source_game, 0.5, time_source_units_seconds, function() {
		if self._caret_text == "" {
			self._caret_text = self.getStyle().input_cursor;
		} else {
			self._caret_text = "";
		}
		self.invalidateCache();
	}, [], -1);
    
	// PUBLIC API

	/// @method setText(_text)
	///@desc Set text
	///@arg {string} _text
	///@return {Struct} This element
	static setText = function(_text) {
		self.set(_text);
		return self;
	}
    
	/// @method setPlaceholder(_placeholder)
	///@desc Set placeholder text
	///@arg {string} _placeholder
	///@return {Struct} This element
	static setPlaceholder = function(_placeholder) {
		self.placeholder = _placeholder;
		return self;
	}
    
	/// @method setMasked(_is_masked)
	///@desc Set whether text is masked (displayed as dots)
	///@arg {bool} _is_masked Enable masked mode (true) or show text (false)
	///@return {Struct} This element
	static setMasked = function(_is_masked) {
		self.is_masked = _is_masked;
		return self;
	}
    
	/// @method setMaxLength(_max_length)
	///@desc Set text max length
	///@arg {real} _max_length
	///@return {Struct} This element
	static setMaxLength = function(_max_length) {
		self.max_length = _max_length;
		return self;
	}
    
	/// @method setInputMode(_mode)
	///@desc Set input mode
	///@arg {real} _mode LUI_INPUT_MODE
	///@return {Struct} This element
	static setInputMode = function(_mode) {
		self.input_mode = _mode;
		return self;
	}
    
	/// @method setExcludedChars(_chars)
	///@desc Set excluded characters (string)
	///@arg {string} _chars Forbidden chars, e.g. "!@#"
	///@return {Struct} This element
	static setExcludedChars = function(_chars) {
		self.excluded_chars = _chars;
		return self;
	}
    
	/// @method setAllowedChars(_chars)
	///@desc Set allowed characters (string)
	///@arg {string} _chars Allowed chars, e.g. "!@", takes priority over excluded_chars
	///@return {Struct} This element
	static setAllowedChars = function(_chars) {
		self.allowed_chars = _chars;
		return self;
	}
    
	/// @method setIncorrect(_is_incorrect)
	///@desc Set whether input is marked as incorrect (affects border, background, and placeholder color)
	///@arg {bool} _is_incorrect Mark input as incorrect (true) or not (false)
	///@return {Struct} This element
	static setIncorrect = function(_is_incorrect) {
		self.is_incorrect = _is_incorrect;
		return self;
	}
    
	/// @method getReal([_default_value])
	///@desc Return real number or _default_value
	///@arg {real} [_default_value] Value to return if string is not a valid number, default is 0
	///@return {real}
	static getReal = function(_default_value = 0) {
		var _v = self.get();
		var _n = string_length(string_digits(_v));
		var _is_real = _n > 0 && _n == string_length(_v) - (string_ord_at(_v, 1) == ord("-")) - (string_pos(".", _v) != 0);
		return _is_real ? real(_v) : _default_value;
	}
    
	// INTERNALS

	/// @pass true
	///@ignore
	/// @pass false
	static _limit_value = function(_string) {
		return string_copy(_string, 1, self.max_length);
	}
    
	/// @pass true
	///@ignore
	/// @pass false
	static _filter_input = function(_input) {
		var _filtered = "";
		var _len = string_length(_input);
		for (var i = 1; i <= _len; i++) {
			var _char = string_char_at(_input, i);
			if self._is_char_allowed(_char, i == 1) {
				_filtered += _char;
			}
		}
		// Normalize sint: remove leading zeros, handle -0
		if self.input_mode == LUI_INPUT_MODE.sint {
			var _is_negative = string_char_at(_filtered, 1) == "-";
			// Remove minus temporarily
			_filtered = string_replace_all(_filtered, "-", "");
			// Remove leading zeros
			while (string_length(_filtered) > 1 && string_char_at(_filtered, 1) == "0") {
				_filtered = string_delete(_filtered, 1, 1);
			}
			// Restore minus if negative and not zero
			if _is_negative && _filtered != "0" {
				_filtered = "-" + _filtered;
			}
			// Handle -0
			if _filtered == "-0" {
				_filtered = "0";
			}
		}
		return _filtered;
	}
    
	/// @pass true
	///@ignore
	/// @pass false
	static _is_char_allowed = function(_char, _is_first) {
		// Allow chars in allowed_chars, overriding excluded_chars
		if string_pos(_char, self.allowed_chars) > 0 return true;
        
		// Check excluded chars
		if string_pos(_char, self.excluded_chars) > 0 return false;
        
		// Mode checks
		switch (self.input_mode) {
			case LUI_INPUT_MODE.numbers:
				return string_digits(_char) != "";
			case LUI_INPUT_MODE.sint:
				if _char == "-" && _is_first return true;
				return string_digits(_char) != "";
			case LUI_INPUT_MODE.letters:
				return string_letters(_char) != "";
			case LUI_INPUT_MODE.alphanumeric:
				return string_lettersdigits(_char) != "";
			case LUI_INPUT_MODE.password:
				// Allow letters, digits, and specific symbols (!?@#$%&_); no spaces
				if _char == " " return false;
				return string_lettersdigits(_char) != "" || string_pos(_char, "!?@#$%&_") > 0;
			case LUI_INPUT_MODE.text:
				return true;  // All allowed except excluded
		}
		return false;
	}
    
	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();
		//Base
		if !is_undefined(_style.sprite_input) {
			var _blend_color = _style.color_back;
			if !self.deactivated {
				if !self.has_focus && self.isMouseHovered() {
					_blend_color = merge_color(_style.color_back, _style.color_hover, 0.5);
				}
				if self.is_incorrect {
					_blend_color = merge_color(_blend_color, _style.color_semantic_error, 0.5);
				}
			} else {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
			draw_sprite_stretched_ext(_style.sprite_input, 0, self.x, self.y, self.width, self.height, _blend_color, _alpha);
		}
        
		//Set text properties
		if !is_undefined(_style.font_default) {
			draw_set_font(_style.font_default);
		}
		if !self.deactivated {
			draw_set_color(_style.color_text);
		} else {
			draw_set_color(merge_color(_style.color_text, c_black, 0.5));
		}
		var _prev_alpha = draw_get_alpha();
		draw_set_alpha(_alpha);
		draw_set_halign(fa_left);
		draw_set_valign(fa_middle);
        
		//Get text
		var _bounds = self._getDrawContentBounds(_style);
		var _txt_y = _bounds.top + _bounds.height / 2;
		var _display_text = self.value;
		var _caret = self._caret_text;
		if string_width(_caret) > _bounds.width {
			_caret = "";
		}
        
		//Masked text (dots)
		if self.is_masked {
			_display_text = string_repeat(_style.input_password, string_length(self.value));
		}
        
		//Placeholder
		if self.value == "" && !self.has_focus {
			_display_text = self.placeholder;
			draw_set_alpha(_alpha * 0.5);
			if self.is_incorrect {
				draw_set_color(merge_color(_style.color_text_hint, _style.color_semantic_error, 0.5));
			} else {
				draw_set_color(_style.color_text_hint);
			}
		}
        
		//Cut
		if _bounds.width > 0 && _bounds.height > 0 {
			var _available_width = _bounds.width - string_width(_caret);
			while _display_text != "" && string_width(_display_text) > _available_width {
				_display_text = string_delete(_display_text, 1, 1);
			}
			if _display_text != "" || _caret != "" {
				_luiDrawContentText(_bounds.left, _txt_y, _display_text + _caret, _bounds);
			}
		}
        
		draw_set_alpha(_prev_alpha);
        
		//Border
		if !is_undefined(_style.sprite_input_border) {
			var _border_color = _style.color_border;
			if self.has_focus {
				_border_color = _style.color_accent;
			}
			if self.is_incorrect {
				_border_color = _style.color_semantic_error;
			}
			draw_sprite_stretched_ext(_style.sprite_input_border, 0, self.x, self.y, self.width, self.height, _border_color, _alpha);
		}
	}
    
	// EVENT HANDLERS

	self.addEvent(LUI_EV_CREATE, function(_e) {
		_e.set(_e._limit_value(_e._filter_input(_e.get())));
	});
    
	self.addEvent(LUI_EV_FOCUS_SET, function(_e) {
		time_source_start(_e.cursor_timer);
		_e._caret_text = _e.getStyle().input_cursor;
		keyboard_string = get();
		_e.main_ui._text_input_active = true;
		//Touch compatibility
		if os_type == os_android || os_type == os_ios {
			keyboard_virtual_show(kbv_type_default, kbv_returnkey_default, kbv_autocapitalize_none, false);
		}
		_e.invalidateCache();
	});
    
	self.addEvent(LUI_EV_FOCUS_REMOVE, function(_e) {
		time_source_stop(_e.cursor_timer);
		_e._caret_text = "";
		_e.main_ui._text_input_active = false;
		//Touch compatibility
		if os_type == os_android || os_type == os_ios {
			keyboard_virtual_hide();
		}
		_e.invalidateCache();
	});
    
	self.addEvent(LUI_EV_KEYBOARD_INPUT, function(_e) {
		var _new_input = _e._limit_value(_e._filter_input(keyboard_string));
		_e.set(_new_input);
		keyboard_string = _e.get();
		if keyboard_check(vk_lcontrol) && keyboard_check_pressed(ord("V")) && clipboard_has_text() {
			var _paste = _e._filter_input(clipboard_get_text());
			_e.set(_e._limit_value(_e.get() + _paste));
			keyboard_string = _e.get();
		}
		_e.invalidateCache();
	});
    
	if LUI_ALLOW_CHANGE_CURSOR {
		self.addEvent(LUI_EV_MOUSE_ENTER, function() {
			window_set_cursor(cr_beam);
		});
		self.addEvent(LUI_EV_MOUSE_LEAVE, function() {
			window_set_cursor(cr_default);
		});
	}
	
	self.addEvent(LUI_EV_MOUSE_ENTER, function(_e) {
		_e.invalidateCache();
	});
	
	self.addEvent(LUI_EV_MOUSE_LEAVE, function(_e) {
		_e.invalidateCache();
	});
	
	self.addEvent(LUI_EV_MOUSE_LEFT_PRESSED, function(_e) {
		_e.invalidateCache();
	});
	
	self.addEvent(LUI_EV_DESTROY, function(_e) {
		if time_source_exists(_e.cursor_timer) {
			time_source_destroy(_e.cursor_timer);
		}
	});
}
