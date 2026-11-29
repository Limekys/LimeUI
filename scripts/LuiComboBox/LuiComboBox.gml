///@desc Selects a value from a popup list.
/// Available parameters:
/// text
/// color
/// placeholder
///@arg {Struct} [_params] Combobox parameters
function LuiComboBox(_params = {}) : LuiPopupList(_params) constructor {
	// STATE

	self._selected_item = undefined;

	// INTERNALS

	///@ignore
	self._activateItem = function(_item) {
		self._selected_item = _item;
		self.setText(_item.text);
		self._closePopup();
	}

	///@ignore
	self._configurePopupPanel = function(_panel) {
		var _list_layout = {padding: 4, gap: 0, margin: 0};
		_panel.setLocalStyle(_list_layout);
		_panel.getContainer().setLocalStyle(_list_layout);
	}

	///@ignore
	self._configurePopupItem = function(_item) {
		_item.setMargin(0);
	}

	///@ignore
	self._onPopupItemRemoved = function(_item) {
		if self._selected_item == _item {
			self._selected_item = undefined;
			self.setText("");
		}
	}

	///@ignore
	self._getPreferredPopupItem = function() {
		return self._selected_item;
	}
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

	///@desc Activates this item in its owning popup.
	static chooseItem = function() {
		if self.is_destroyed || is_undefined(self.combobox_parent) || self.combobox_parent.is_destroyed return;
		self.combobox_parent._activateItem(self);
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
