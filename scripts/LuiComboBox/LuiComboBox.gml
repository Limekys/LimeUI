///@desc Drop-down list.
/// Available parameters:
/// placeholder
///@arg {Struct} [_params] Struct with parameters
function LuiComboBox(_params = {}) : LuiButton(_params) constructor {
	// STATE

	self.placeholder = _params[$ "placeholder"] ?? "";

	self.items = [];
	self._selected_item = undefined;
	self.is_open = false;
	self._popup_panel = undefined;
	self._popup_row_height = undefined;

	// PUBLIC API

	///@desc Set placeholder text
	///@arg {string} _placeholder
	static setPlaceholder = function(_placeholder) {
		self.placeholder = _placeholder;
		return self;
	}

	///@desc Toggle combobox open/close
	static toggle = function() {
		if self.is_open {
			self._closePopup();
			return self;
		}
		if array_length(self.items) == 0 || is_undefined(self.main_ui) || !self.main_ui.isInputAllowed(self) return self;

		if is_undefined(self._popup_panel) || self._popup_panel.is_destroyed {
			self._initComboBoxPanel();
			self._initItems();
		}

		self.is_open = true;
		self._placePopup();
		if !self.is_open return self;

		self._popup_panel.allowVisibilityChanges(true).show().bringToFront().allowVisibilityChanges(false);
		self.main_ui._registerPopup(self, self._popup_panel, method(self, self._closePopup), method(self, self._placePopup));
		self._focusPopupItem();
		self.invalidateCache();
		return self;
	}

	///@desc Appends an unattached item to the list.
	///@arg {Struct} _item LuiComboBoxItem instance
	///@return {Struct} This combobox
	static addItem = function(_item) {
		if self.is_destroyed || !is_struct(_item) || !is_instanceof(_item, LuiComboBoxItem) return self;
		if _item.is_destroyed || _item.is_adding || !is_undefined(_item.combobox_parent) || !is_undefined(_item.main_ui) return self;

		_item.combobox_parent = self;
		array_push(self.items, _item);
		if !is_undefined(self._popup_panel) && !self._popup_panel.is_destroyed {
			self._attachItem(_item);
		}
		if self.is_open {
			self._placePopup();
		}
		return self;
	}

	///@desc Appends one or more items to the list.
	///@arg {Struct|Array} _items Item or array of LuiComboBoxItem instances
	///@return {Struct} This combobox
	static addItems = function(_items) {
		if !is_array(_items) return self.addItem(_items);
		for (var i = 0, _count = array_length(_items); i < _count; i++) {
			self.addItem(_items[i]);
		}
		return self;
	}

	///@desc Finds an item by its element name.
	///@arg {String} _name Element name
	///@return {Struct|Undefined} Matching item, or undefined if absent
	static getItem = function(_name) {
		if self.is_destroyed || _name == LUI_AUTO_NAME return undefined;
		for (var i = 0, _count = array_length(self.items); i < _count; i++) {
			var _item = self.items[i];
			if !_item.is_destroyed && _item.name == _name return _item;
		}
		return undefined;
	}

	///@desc Removes and destroys an item, clearing the selection if needed.
	///@arg {Real|String|Struct} index Zero-based index, element name, or item instance
	///@return {Struct} This combobox
	static removeItem = function(index) {
		if self.is_destroyed return self;
		var _item = index;
		if is_string(index) {
			_item = self.getItem(index);
		} else if is_real(index) {
			if index < 0 || index != floor(index) || index >= array_length(self.items) return self;
			_item = self.items[index];
		}
		if is_struct(_item) && array_contains(self.items, _item) {
			_item.destroy();
		}
		return self;
	}

	// INTERNALS

	///@ignore
	static _initComboBoxPanel = function() {
		var _host = self.main_ui._activeModal() ?? self.main_ui;
		self._popup_panel = new LuiScrollPanel({x: 0, y: 0, width: 1, height: 1, min_width: 1, min_height: 1})
			.setPositionAbsolute().setPadding(4).setGap(0).hide().allowVisibilityChanges(false);
		_host.addContentDirect(self._popup_panel);
	}

	///@ignore
	static _initItems = function() {
		self._popup_row_height = max(self.min_height, self.height);
		for (var i = 0; i < array_length(self.items); i++) {
			self._attachItem(self.items[i]);
		}
	}

	///@ignore
	static _attachItem = function(_item) {
		_item.setHeight(self._popup_row_height).setFlexShrink(0);
		self._popup_panel.addContent(_item);
	}

	///@ignore
	static _dropItem = function(_item) {
		if self.is_destroyed return;
		var _index = array_get_index(self.items, _item);
		if _index < 0 return;
		array_delete(self.items, _index, 1);
		if self._selected_item == _item {
			self._selected_item = undefined;
			self.setText("");
		}
		if !self.is_open || self._popup_panel.is_destroyed return;
		if array_length(self.items) == 0 {
			self._closePopup();
			if is_undefined(self.main_ui.element_in_focus) && self.main_ui.isInputAllowed(self) && self._intersects_clip_region {
				self.main_ui.element_in_focus = self;
				self.setFocus();
			}
		} else {
			self._placePopup();
			if self.is_open && is_undefined(self.main_ui.element_in_focus) {
				self._focusPopupItem();
			}
		}
	}

	///@ignore
	static _placePopup = function() {
		var _ui = self.main_ui;
		var _panel = self._popup_panel;
		var _style = self.getMainStyle();
		if _panel.getMainStyle() != _style {
			_panel.setStyle(_style);
		}

		var _width = min(_ui.width, max(1, self.width));
		var _top = clamp(self.y, 0, _ui.height);
		var _bottom = clamp(self.y + self.height, 0, _ui.height);
		var _below = _ui.height - _bottom;
		var _row_height = max(self.min_height, self.height);
		if _row_height != self._popup_row_height {
			for (var i = 0; i < array_length(self.items); i++) {
				self.items[i].setHeight(_row_height);
			}
			self._popup_row_height = _row_height;
		}
		var _content_style = _panel.getContainer().getStyle();
		var _count = array_length(self.items);
		var _desired_height = _count * _row_height + max(0, _count - 1) * _content_style.gap
			+ 2 * (_content_style.padding + _content_style.border) + _panel._getScrollInsets().bottom;
		var _height = min(_desired_height, _ui.height);
		var _open_above = _height > _below && _top > _below;
		if _width < 1 || _height < 1 {
			self._closePopup();
			return;
		}

		var _host = _panel.parent;
		var _x = clamp(self.x, 0, _ui.width - _width);
		// Shift the popup into the viewport when neither side can fit it.
		var _y = clamp(_open_above ? _top - _height : _bottom, 0, _ui.height - _height);
		_panel.setSize(_width, _height).setPosition(_x - _host.x, _y - _host.y);
	}

	///@ignore
	static _focusPopupItem = function() {
		var _ui = self.main_ui;
		var _panel = self._popup_panel;
		var _items = self.items;
		var _item = self._selected_item;
		if is_undefined(_item) || !array_contains(_items, _item)
			|| !_ui.isInputAllowed(_item) || !_ui._isKeyboardFocusable(_item) {
			_item = undefined;
			_panel.scroll_target_offset_y = 0;
			if _panel.scroll_offset_y != 0 {
				_panel.scroll_offset_y = 0;
				_panel._requestScrollUpdate();
			}
			for (var i = 0, n = array_length(_items); i < n; i++) {
				var _candidate = _items[i];
				if !_ui.isInputAllowed(_candidate) || !_ui._isKeyboardFocusable(_candidate) continue;
				_item = _candidate;
				break;
			}
		}
		var _previous = _ui.element_in_focus;
		if is_undefined(_item) return;
		if _previous != _item {
			if !is_undefined(_previous) && !_previous.is_destroyed {
				_previous.removeFocus();
			}
			if !self.is_open || !_ui.isInputAllowed(_item) return;
			_ui.element_in_focus = _item;
			_item.setFocus();
		}
		if self.is_open && _item == self._selected_item && _ui.element_in_focus == _item {
			_panel._queueFocusReveal(_item);
		}
	}

	///@ignore
	static _closePopup = function() {
		if !self.is_open return;
		self.is_open = false;
		var _ui = self.main_ui;
		_ui._unregisterPopup(self._popup_panel);
		var _focused = _ui.element_in_focus;
		if _ui._isInSubtree(_focused, self._popup_panel) {
			_ui.element_in_focus = undefined;
			if !_focused.is_destroyed {
				_focused.removeFocus();
			}
			if _ui.isInputAllowed(self) && self._intersects_clip_region {
				_ui.element_in_focus = self;
				self.setFocus();
			}
		}
		if !self._popup_panel.is_destroyed {
			self._popup_panel.allowVisibilityChanges(true).hide().allowVisibilityChanges(false);
		}
		self.invalidateCache();
	}

	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();
		//Base
		if !is_undefined(_style.sprite_combobox) {
			var _blend_color = _style.color_secondary;
			if !self.deactivated {
				if self.isMouseHovered() {
					_blend_color = merge_color(_style.color_secondary, _style.color_hover, 0.5);
					if self.is_pressed == true {
						_blend_color = merge_color(_style.color_secondary, c_black, 0.5);
					}
				}
			} else {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
			draw_sprite_stretched_ext(_style.sprite_combobox, 0, self.x, self.y, self.width, self.height, _blend_color, _alpha);
		}

		//Arrow
		if !is_undefined(_style.sprite_combobox_arrow) {
			var _x_offset = sprite_get_width(_style.sprite_combobox_arrow);
			var _blend_color = _style.color_border;
			if self.deactivated {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
			draw_sprite_ext(_style.sprite_combobox_arrow, 0, self.x + self.width - _x_offset, self.y + self.height div 2, 1, self.is_open ? -1 : 1, 0, _blend_color, _alpha);
		}

		//Text
		if !is_undefined(_style.font_buttons) {
			draw_set_font(_style.font_buttons);
		}
		if !self.deactivated {
			draw_set_color(_style.color_text);
		} else {
			draw_set_color(merge_color(_style.color_text, c_black, 0.5));
		}
		var _text_draw_width = self.width;
		if !is_undefined(_style.sprite_combobox_arrow) {
			_text_draw_width -= sprite_get_width(_style.sprite_combobox_arrow)*3;
		}
		var _txt_x = self.x + self.width / 2;
		var _txt_y = self.y + self.height / 2;
		draw_set_alpha(_alpha);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		if is_undefined(self.text) || self.text == "" {
			draw_set_alpha(_alpha * 0.5);
			self._drawTruncatedText(_txt_x, _txt_y, self.placeholder, _text_draw_width);
			draw_set_alpha(_alpha);
		} else {
			self._drawTruncatedText(_txt_x, _txt_y, string(self.text), _text_draw_width);
		}

		//Border
		if !is_undefined(_style.sprite_combobox_border) {
			draw_sprite_stretched_ext(_style.sprite_combobox_border, 0, self.x, self.y, self.width, self.height, _style.color_border, _alpha);
		}
	}

	// EVENT HANDLERS

	self.addEvent(LUI_EV_CLICK, function(_e) {
		_e.toggle();
	});

	self.addEvent(LUI_EV_HIDE, function(_e) {
		_e._closePopup();
	});

	self.addEvent(LUI_EV_DESTROY, function(_e) {
		_e._closePopup();
		if !is_undefined(_e._popup_panel) {
			_e._popup_panel.destroy();
		}
		var _items = _e.items;
		for (var i = 0, _count = array_length(_items); i < _count; i++) {
			_items[i].destroy();
		}
		_e.items = [];
	});
}

///@desc An element for a drop-down list.
/// Available parameters:
/// text
/// color
///@arg {Struct} [_params] Struct with parameters
function LuiComboBoxItem(_params = {}) : LuiButton(_params) constructor {
	// STATE

	self.combobox_parent = undefined;

	// PUBLIC API

	///@desc Set new combobox text and close combobox
	static chooseItem = function() {
		if self.is_destroyed || is_undefined(self.combobox_parent) || self.combobox_parent.is_destroyed return;
		self.combobox_parent._selected_item = self;
		self.combobox_parent.setText(self.text);
		self.combobox_parent._closePopup();
	}

	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();

		// Calculate positions
		var _center_x = self.x + self.width / 2;
		var _center_y = self.y + self.height / 2;

		//Base
		if !is_undefined(_style.sprite_combobox_item) {
			var _blend_color = _style.color_secondary;
			if !self.deactivated && self.isMouseHovered() {
				_blend_color = merge_color(_style.color_secondary, _style.color_hover, 0.5);
				if self.is_pressed == true {
					_blend_color = merge_color(_style.color_secondary, c_black, 0.5);
				}
			}
			draw_sprite_stretched_ext(_style.sprite_combobox_item, 0, self.x, self.y, self.width, self.height, _blend_color, _alpha);
		}

		// Icon and text
		self._drawIconAndText(_center_x, _center_y, self.width, _style.color_text);

		//Border
		if !is_undefined(_style.sprite_combobox_item_border) {
			draw_sprite_stretched_ext(_style.sprite_combobox_item_border, 0, self.x, self.y, self.width, self.height, _style.color_border, _alpha);
		}
	}

	// EVENT HANDLERS

	self.addEvent(LUI_EV_CLICK, function(_e) {
		_e.chooseItem();
	});

	self.addEvent(LUI_EV_DESTROY, function(_e) {
		var _owner = _e.combobox_parent;
		_e.combobox_parent = undefined;
		if !is_undefined(_owner) {
			_owner._dropItem(_e);
		}
	});
}
