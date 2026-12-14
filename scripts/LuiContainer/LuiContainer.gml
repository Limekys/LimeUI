/// @title LuiContainer, LuiRow, LuiColumn, LuiAbsoluteContainer
/// @category Containers
/// @constructor
/// @func LuiContainer([_params])
///@desc An empty, invisible container for elements with padding on the sides for elements with column stacking
/// Inherits from [LuiBase](foundations-luibase).
///
/// Available parameters:
///
/// No additional parameters.
///@arg {Struct} [_params] Struct with parameters
function LuiContainer(_params = {}) : LuiBase(_params) constructor {
	
	self.ignore_mouse = true;
}

/// @constructor
/// @func LuiRow([_params])
///@desc An empty, invisible container with no padding on the sides for elements with row stacking
/// Inherits from [LuiContainer](containers-luicontainer,-luirow,-luicolumn,-luiabsolutecontainer).
///
/// Available parameters:
///
/// No additional parameters.
///@arg {Struct} [_params] Struct with parameters
function LuiRow(_params = {}) : LuiContainer(_params) constructor {
	
	self.addEvent(LUI_EV_CREATE, function(_e) {
		_e.setPadding(0).setFlexDirection(flexpanel_flex_direction.row);
	});
}

/// @constructor
/// @func LuiColumn([_params])
///@desc An empty, invisible container with no padding on the sides for elements with column stacking
/// Inherits from [LuiContainer](containers-luicontainer,-luirow,-luicolumn,-luiabsolutecontainer).
///
/// Available parameters:
///
/// No additional parameters.
///@arg {Struct} [_params] Struct with parameters
function LuiColumn(_params = {}) : LuiContainer(_params) constructor {
	
	self.addEvent(LUI_EV_CREATE, function(_e) {
		_e.setPadding(0).setFlexDirection(flexpanel_flex_direction.column);
	});
}

/// @constructor
/// @func LuiAbsoluteContainer([_params])
///@desc An empty, invisible container with absolute position on the screen for elements
/// Inherits from [LuiContainer](containers-luicontainer,-luirow,-luicolumn,-luiabsolutecontainer).
///
/// Available parameters:
///
/// No additional parameters.
///@arg {Struct} [_params] Struct with parameters
function LuiAbsoluteContainer(_params = {}) : LuiContainer(_params) constructor {
	
	self.addEvent(LUI_EV_CREATE, function(_e) {
		_e.setPositionAbsolute();
	});
}