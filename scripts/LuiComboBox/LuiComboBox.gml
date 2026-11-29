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

///@desc A selectable item for LuiComboBox.
/// Available parameters:
/// text
/// color
///@arg {Struct} [_params] Item parameters
function LuiComboBoxItem(_params = {}) : LuiPopupListItem(_params) constructor {
}
