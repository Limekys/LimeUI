/// @title Popup list API
/// @category Controls
/// @constructor
/// @func LuiPopupList([_params])
///@desc Shared implementation and public methods inherited by LuiComboBox and LuiDropdown.
/// Inherits from [LuiButton](controls-luibutton).
///
/// Available parameters:
///
/// - placeholder
/// - popup_max_height (default: 512 GUI pixels)
///@arg {Struct} [_params] Struct with parameters
function LuiPopupList(_params = {}) : LuiButton(_params) constructor {
	// STATE

	self.placeholder = _params[$ "placeholder"] ?? "";
	self.popup_max_height = max(1, _params[$ "popup_max_height"] ?? 512);

	self.items = [];
	self.is_open = false;
	self._popup_panel = undefined;
	self._popup_row_height = undefined;

	// PUBLIC API

	/// @method setPlaceholder(_placeholder)
	///@desc Set placeholder text
	///@arg {string} _placeholder
	///@return {Struct} This element
	static setPlaceholder = function(_placeholder) {
		self.placeholder = _placeholder;
		return self;
	}

	/// @method toggle()
	///@desc Opens or closes the popup list.
	///@return {Struct} This element
	static toggle = function() {
		if self.is_open {
			self._closePopup();
			return self;
		}
		if array_length(self.items) == 0 || is_undefined(self.main_ui) || !self.main_ui.isInputAllowed(self) return self;

		if is_undefined(self._popup_panel) || self._popup_panel.is_destroyed {
			self._initPopupPanel();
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

	/// @method addItem(_item)
	///@desc Appends an unattached item to the list.
	///@arg {Struct} _item Popup item instance
	///@return {Struct} This popup list
	static addItem = function(_item) {
		if self.is_destroyed || !is_struct(_item) || !is_instanceof(_item, LuiPopupListItem) return self;
		if _item.is_destroyed || _item.is_adding || !is_undefined(_item._popup_owner) || !is_undefined(_item.main_ui) return self;

		_item._popup_owner = self;
		array_push(self.items, _item);
		if !is_undefined(self._popup_panel) && !self._popup_panel.is_destroyed {
			self._attachItem(_item);
		}
		if self.is_open {
			self._placePopup();
		}
		return self;
	}

	/// @method addItems(_items)
	///@desc Appends one or more items to the list.
	///@arg {Struct|Array} _items Item or array of popup item instances
	///@return {Struct} This popup list
	static addItems = function(_items) {
		if !is_array(_items) return self.addItem(_items);
		for (var i = 0, _count = array_length(_items); i < _count; i++) {
			self.addItem(_items[i]);
		}
		return self;
	}

	/// @method getItem(_name)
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

	/// @method removeItem(index)
	///@desc Removes and destroys an item.
	///@arg {Real|String|Struct} index Zero-based index, element name, or item instance
	///@return {Struct} This popup list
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

	/// @pass true
	///@ignore
	/// @pass false
	self._activateItem = function(_item) {
		self._closePopup();
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._configurePopupPanel = function(_panel) {
		_panel.setPadding(4).setGap(0);
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._configurePopupItem = function(_item) {
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._onPopupItemRemoved = function(_item) {
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._getPreferredPopupItem = function() {
		return undefined;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _initPopupPanel = function() {
		var _host = self.main_ui._activeModal() ?? self.main_ui;
		self._popup_panel = new LuiPanel({x: 0, y: 0, width: 1, height: 1, min_width: 1, min_height: 1, scroll_y: true})
			.setPositionAbsolute()
			.hide().allowVisibilityChanges(false);
		self._configurePopupPanel(self._popup_panel);
		_host.addContentDirect(self._popup_panel);
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _initItems = function() {
		self._popup_row_height = max(self.min_height, self.height);
		for (var i = 0; i < array_length(self.items); i++) {
			self._attachItem(self.items[i]);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _attachItem = function(_item) {
		_item.setHeight(self._popup_row_height).setFlexShrink(0);
		self._configurePopupItem(_item);
		self._popup_panel.addContent(_item);
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _dropItem = function(_item) {
		if self.is_destroyed return;
		var _index = array_get_index(self.items, _item);
		if _index < 0 return;
		array_delete(self.items, _index, 1);
		self._onPopupItemRemoved(_item);
		if self.is_destroyed return;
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

	/// @pass true
	///@ignore
	/// @pass false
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
		var _content_style = _panel.getStyle();
		var _count = array_length(self.items);
		var _padding = _luiSpacingEdges(_content_style.padding);
		var _desired_height = _count * _row_height + max(0, _count - 1) * _content_style.gap
			+ _padding.top + _padding.bottom + _luiSpacingEdge(_panel._getLayoutBorder(_content_style), 0)
			+ _panel._getScrollInsets().bottom;
		var _height = min(_desired_height, self.popup_max_height, _ui.height);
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

	/// @pass true
	///@ignore
	/// @pass false
	static _focusPopupItem = function() {
		var _ui = self.main_ui;
		var _panel = self._popup_panel;
		var _items = self.items;
		var _preferred = self._getPreferredPopupItem();
		var _item = _preferred;
		if is_undefined(_item) || !array_contains(_items, _item)
			|| !_ui.isInputAllowed(_item) || !_ui._isKeyboardFocusable(_item) {
			_item = undefined;
			_panel.scrollTo(undefined, 0, true);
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
		if self.is_open && _item == _preferred && _ui.element_in_focus == _item {
			_panel._queueFocusReveal(_item);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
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

		var _bounds = self._getDrawContentBounds(_style);
		var _txt_y = _bounds.top + _bounds.height / 2;
		var _text_draw_width = _bounds.width;

		// Arrow
		if !is_undefined(_style.sprite_combobox_arrow) && _bounds.width > 0 && _bounds.height > 0 {
			var _sprite_width = sprite_get_width(_style.sprite_combobox_arrow);
			var _sprite_height = sprite_get_height(_style.sprite_combobox_arrow);
			var _scale = min(1, _bounds.width / (2 * _sprite_width), _bounds.height / _sprite_height);
			var _x_offset = _sprite_width * _scale;
			var _blend_color = _style.color_border;
			if self.deactivated {
				_blend_color = merge_color(_blend_color, c_black, 0.5);
			}
			draw_sprite_ext(_style.sprite_combobox_arrow, 0, _bounds.left + _bounds.width - _x_offset, _txt_y,
				_scale, self.is_open ? -_scale : _scale, 0, _blend_color, _alpha);
			_text_draw_width -= _x_offset * 3;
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
		var _txt_x = _bounds.left + _bounds.width / 2;
		draw_set_alpha(_alpha);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		if _text_draw_width > 0 && _bounds.height > 0 {
			if is_undefined(self.text) || self.text == "" {
				draw_set_alpha(_alpha * 0.5);
				self._drawTruncatedText(_txt_x, _txt_y, self.placeholder, _text_draw_width, _bounds);
				draw_set_alpha(_alpha);
			} else {
				self._drawTruncatedText(_txt_x, _txt_y, string(self.text), _text_draw_width, _bounds);
			}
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

/// @constructor
/// @func LuiPopupListItem([_params])
///@desc Shared item implementation inherited by LuiComboBoxItem and LuiDropdownItem.
/// Inherits from [LuiButton](controls-luibutton).
///
/// Available parameters:
///
/// No additional parameters.
///@arg {Struct} [_params] Struct with parameters
function LuiPopupListItem(_params = {}) : LuiButton(_params) constructor {
	// STATE

	self._popup_owner = undefined;

	// PUBLIC API

	/// @method chooseItem()
	///@desc Activates this item in its owning popup.
	static chooseItem = function() {
		if self.is_destroyed || is_undefined(self._popup_owner) || self._popup_owner.is_destroyed return;
		self._popup_owner._activateItem(self);
	}

	// DRAW

	self.draw = function() {
		var _style = self.getStyle();
		var _alpha = draw_get_alpha();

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
		self._drawIconAndText(_style.color_text);
	}

	// EVENT HANDLERS

	self.addEvent(LUI_EV_CLICK, function(_e) {
		_e.chooseItem();
	});

	self.addEvent(LUI_EV_DESTROY, function(_e) {
		var _owner = _e._popup_owner;
		_e._popup_owner = undefined;
		if !is_undefined(_owner) {
			_owner._dropItem(_e);
		}
	});
}
