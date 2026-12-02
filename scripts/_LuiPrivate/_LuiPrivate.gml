///@ignore
function _luiSpacingEdge(_value, _index, _allow_negative = false) {
	if is_array(_value) {
		if array_length(_value) != 4 return 0;
		_value = _value[_index];
	}
	if !is_real(_value) return 0;
	return _allow_negative ? _value : max(0, _value);
}

///@ignore
function _luiSpacingEdges(_value, _allow_negative = false) {
	return {
		top: _luiSpacingEdge(_value, 0, _allow_negative),
		right: _luiSpacingEdge(_value, 1, _allow_negative),
		bottom: _luiSpacingEdge(_value, 2, _allow_negative),
		left: _luiSpacingEdge(_value, 3, _allow_negative)
	};
}

///@ignore
function _luiWarnInvalidSpacing(_property, _value) {
	if is_real(_value) return;
	if is_array(_value) && array_length(_value) == 4
		&& is_real(_value[0]) && is_real(_value[1]) && is_real(_value[2]) && is_real(_value[3]) return;

	_luiPrintWarning($"Invalid {_property}. Expected a number or an array of four numbers [top, right, bottom, left].");
}

///@ignore
function _luiApplyFlexSpacing(_node, _set_edge, _value, _allow_negative = false) {
	var _edges = _luiSpacingEdges(_value, _allow_negative);
	_set_edge(_node, flexpanel_edge.all_edges, is_array(_value) ? 0 : _edges.top);
	_set_edge(_node, flexpanel_edge.top, _edges.top);
	_set_edge(_node, flexpanel_edge.right, _edges.right);
	_set_edge(_node, flexpanel_edge.bottom, _edges.bottom);
	_set_edge(_node, flexpanel_edge.left, _edges.left);
}

///@ignore
function _luiPrintError(_text) {
	if LUI_LOG_ERROR_MODE >= 1 {
		var _element_name = self[$ "name"];
		print($"LIME_UI.ERROR.{_element_name}.{instanceof(self)}: " + _text);
	}
}

///@ignore
function _luiPrintWarning(_text) {
	if LUI_LOG_ERROR_MODE >= 2 {
		var _element_name = self[$ "name"];
		print($"LIME_UI.WARNING.{_element_name}.{instanceof(self)}: " + _text);
	}
}

///@ignore
function _luiGetConstructorKeys(_class) {
	static _base_keys = ["x", "y", "r", "b", "min_width", "min_height", "max_width", "max_height", "width", "w", "height", "h", "name"];
	static _widget_keys = {
		LuiBase: [],
		LuiAbsoluteContainer: [],
		LuiBox: ["color", "alpha", "corner_radius"],
		LuiButton: ["text", "color"],
		LuiCheckbox: ["value", "text", "icon_spacing"],
		LuiColumn: [],
		LuiComboBox: ["text", "color", "placeholder", "popup_max_height"],
		LuiComboBoxItem: ["text", "color"],
		LuiContainer: [],
		LuiDropdown: ["text", "color", "placeholder", "popup_max_height"],
		LuiDropdownItem: ["text", "color"],
		LuiImage: ["value", "subimg", "color", "alpha", "maintain_aspect"],
		LuiImageButton: ["value", "subimg", "color", "alpha", "maintain_aspect"],
		LuiInput: ["value", "placeholder", "is_masked", "max_length", "input_mode", "excluded_chars", "allowed_chars"],
		LuiLayer: [],
		LuiMessage: ["color", "alpha", "text", "content", "backdrop_blur", "button_text"],
		LuiPanel: ["scroll_x", "scroll_y"],
		LuiProgressBar: ["value", "min_value", "max_value", "rounding", "display_value", "bar_height", "color"],
		LuiProgressRing: ["value", "min_value", "max_value", "rounding", "display_value", "bar_height", "color"],
		LuiRow: [],
		LuiScrollArea: ["scroll_x", "scroll_y"],
		LuiScrollBar: ["area", "horizontal"],
		LuiSlider: ["value", "min_value", "max_value", "rounding", "display_value", "bar_height", "color"],
		LuiSurface: ["value", "color", "alpha", "maintain_aspect"],
		LuiTab: ["text", "color"],
		LuiTabs: ["scroll_x", "scroll_y", "tab_height", "tab_indent"],
		LuiText: ["value", "text_halign", "text_valign", "overflow", "scale_to_fit"],
		LuiToggleButton: ["text", "color", "value"],
		LuiToggleSwitch: ["value", "text", "icon_spacing"],
		LuiWindow: ["allow_resize", "scroll_x", "scroll_y", "title", "show_controls", "control_button_size"],
		LuiWindowHeader: ["title", "show_controls"]
	};
	if _class == "LuiScrollThumb" return ["panel", "horizontal"];
	var _keys = _widget_keys[$ _class];
	if is_undefined(_keys) return undefined;
	return array_concat(_base_keys, _keys);
}

///@desc Converts a LuiStyle instance into a plain raw struct (instance variables only)
///@arg {Struct} _style LuiStyle instance
///@return {Struct} Plain struct with all style fields
///@ignore
function _luiStyleToRawStruct(_style) {
	var _raw = {};
	if !is_struct(_style) return _raw;
	var _names = variable_struct_get_names(_style);
	for (var i = 0; i < array_length(_names); i++) {
		var _key = _names[i];
		_raw[$ _key] = variable_struct_get(_style, _key);
	}
	return _raw;
}

///@desc Merges override keys from _src into _dest in place.
/// Undefined values remove the corresponding key from _dest. Returns _dest.
///@arg {Struct} _dest Target struct (created if undefined)
///@arg {Struct} _src Source struct with overrides
///@return {Struct} Merged destination struct
///@ignore
function _luiMergeOverrides(_dest, _src) {
	if !is_struct(_dest) {
		_dest = {};
	}
	if !is_struct(_src) return _dest;
	var _names = variable_struct_get_names(_src);
	for (var i = 0; i < array_length(_names); i++) {
		var _key = _names[i];
		var _value = _src[$ _key];
		if is_undefined(_value) {
			variable_struct_remove(_dest, _key);
		} else {
			_dest[$ _key] = _value;
		}
	}
	return _dest;
}

///@desc Merges _src into _dest in place. Unlike _luiMergeOverrides, this function
/// preserves undefined values (does not remove keys). Used for merging defaults.
///@arg {Struct} _dest Target struct
///@arg {Struct} _src Source struct
///@return {Struct} Merged destination struct
///@ignore
function _luiMergeStruct(_dest, _src) {
	if !is_struct(_dest) {
		_dest = {};
	}
	if !is_struct(_src) return _dest;
	var _names = variable_struct_get_names(_src);
	for (var i = 0; i < array_length(_names); i++) {
		var _key = _names[i];
		_dest[$ _key] = _src[$ _key];
	}
	return _dest;
}
