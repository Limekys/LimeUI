/// @title LuiDropdown, LuiDropdownItem
/// @category Controls
/// @constructor
/// @func LuiDropdown([_params])
///@desc A pop-up menu of action buttons whose label stays the same after activation.
/// Inherits from [LuiPopupList](controls-popup-list-api).
///
/// Available parameters:
///
/// - text
/// - color
/// - placeholder
/// - popup_max_height (default: 512 GUI pixels)
///@arg {Struct} [_params] Dropdown parameters
function LuiDropdown(_params = {}) : LuiPopupList(_params) constructor {
}

/// @constructor
/// @func LuiDropdownItem([_params])
///@desc An action button for LuiDropdown. Register its action with addEvent(LUI_EV_CLICK, callback).
/// Inherits from [LuiPopupListItem](controls-popup-list-api).
///
/// Available parameters:
///
/// - text
/// - color
///@arg {Struct} [_params] Item parameters
function LuiDropdownItem(_params = {}) : LuiPopupListItem(_params) constructor {
	self._draw_item = method(self, self.draw);

	// DRAW

	self.draw = function() {
		self._draw_item();
		var _style = self.getStyle();
		if !is_undefined(_style.sprite_combobox_item_border) {
			draw_sprite_stretched_ext(_style.sprite_combobox_item_border, 0, self.x, self.y,
				self.width, self.height, _style.color_border, draw_get_alpha());
		}
	}
}
