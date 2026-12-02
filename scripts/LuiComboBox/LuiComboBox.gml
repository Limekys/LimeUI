/// @title LuiComboBox, LuiComboBoxItem
/// @category Controls
/// @constructor
/// @func LuiComboBox([_params])
///@desc Selects a value from a popup list.
/// Inherits from [LuiPopupList](controls-popup-list-api).
///
/// Available parameters:
///
/// - text
/// - color
/// - placeholder
/// - popup_max_height (default: 512 GUI pixels)
///@arg {Struct} [_params] Combobox parameters
function LuiComboBox(_params = {}) : LuiPopupList(_params) constructor {
	// STATE

	self._selected_item = undefined;

	// INTERNALS

	/// @pass true
	///@ignore
	/// @pass false
	self._activateItem = function(_item) {
		self._selected_item = _item;
		self.setText(_item.text);
		self._closePopup();
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._configurePopupPanel = function(_panel) {
		var _list_layout = {padding: 4, gap: 0, margin: 0};
		_panel.setLocalStyle(_list_layout);
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._configurePopupItem = function(_item) {
		_item.setMargin(0);
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._onPopupItemRemoved = function(_item) {
		if self._selected_item == _item {
			self._selected_item = undefined;
			self.setText("");
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._getPreferredPopupItem = function() {
		return self._selected_item;
	}
}

/// @constructor
/// @func LuiComboBoxItem([_params])
///@desc A selectable item for LuiComboBox.
/// Inherits from [LuiPopupListItem](controls-popup-list-api).
///
/// Available parameters:
///
/// - text
/// - color
///@arg {Struct} [_params] Item parameters
function LuiComboBoxItem(_params = {}) : LuiPopupListItem(_params) constructor {
}
