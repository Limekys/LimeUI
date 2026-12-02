///@desc Draws diagnostic overlays after the UI frame has been rendered.
///@ignore
function _luiDrawDiagnostics(_ui) {
	var _alpha = draw_get_alpha();
	var _color = draw_get_color();
	var _font = draw_get_font();
	var _halign = draw_get_halign();
	var _valign = draw_get_valign();

	if _ui.visible && _ui.debug_overlay_mode != 0 {
		for (var i = 0, n = array_length(_ui.content); i < n; i++) {
			var _element = _ui.content[i];
			_luiRenderDebug(_element, _ui.debug_overlay_mode);
		}
	}
	if _ui.show_debug_grid {
		_luiDrawScreenGrid(_ui);
	}
	if _ui.visible && _ui.debug_overlay_mode != 0 {
		_luiDrawCursorInspector(_ui);
	} else {
		_ui._debug_cursor_index = 0;
	}

	draw_set_font(_font);
	draw_set_halign(_halign);
	draw_set_valign(_valign);
	draw_set_color(_color);
	draw_set_alpha(_alpha);
}


///@desc Renders debug info for the element (rectangles and text)
///@ignore
function _luiRenderDebug(_node, _debug_mode) {

	// Restriction
	if !_node.visible || _node.is_destroyed || !_node._intersects_clip_region return;

	// Set font
	var _style = _node.getStyle();
	if !is_undefined(_style) && !is_undefined(_style.font_debug) {
		draw_set_font(_style.font_debug);
	}

	var _x = _node.x;
	var _y = _node.y;

	// Draw rectangles
	_luiRenderDebugRectangles(_node, _x, _y);

	// Margin, border, padding
	if _debug_mode >= 2 {
		_luiRenderDebugRectMargin(_node, _x, _y);
		_luiRenderDebugRectBorder(_node, _x, _y);
		_luiRenderDebugRectPadding(_node, _x, _y);
	}


	for (var i = 0, n = array_length(_node.content); i < n; i++) {
		_luiRenderDebug(_node.content[i], _debug_mode);
	}
}

///@ignore
function _luiDrawCursorInspector(_ui) {
	var _mouse_x = device_mouse_x_to_gui(0);
	var _mouse_y = device_mouse_y_to_gui(0);
	var _grid = _ui._screen_grid;
	var _cx = floor(_mouse_x / LUI_GRID_SIZE);
	var _cy = floor(_mouse_y / LUI_GRID_SIZE);
	if _cx < 0 || _cx >= array_length(_grid) return;
	var _column = _grid[_cx];
	if _cy < 0 || _cy >= array_length(_column) return;

	var _hits = [];
	var _cell = _column[_cy];
	for (var i = 0, n = array_length(_cell); i < n; i++) {
		var _element = _cell[i];
		if _element.is_destroyed || !_element.visible || !_element._intersects_clip_region continue;
		var _bounds = _element._visible_bounds;
		if _mouse_x < _bounds.x1 || _mouse_y < _bounds.y1 || _mouse_x >= _bounds.x2 || _mouse_y >= _bounds.y2 continue;
		var _modal_depth = -1;
		for (var j = array_length(_ui._modal_stack) - 1; j >= 0; j--) {
			if _ui._isInSubtree(_element, _ui._modal_stack[j].dialog) {
				_modal_depth = j;
				break;
			}
		}
		array_push(_hits, {element: _element, modal_depth: _modal_depth});
	}

	var _count = array_length(_hits);
	if _count == 0 {
		_ui._debug_cursor_index = 0;
		return;
	}
	array_sort(_hits, function(_a, _b) {
		var _modal_order = _b.modal_depth - _a.modal_depth;
		if _modal_order != 0 return _modal_order;
		return _a.element._compareDepthArrays(_b.element._z_order_path, _a.element._z_order_path);
	});

	var _direction = keyboard_check_pressed(vk_pagedown) - keyboard_check_pressed(vk_pageup);
	var _index = clamp(_ui._debug_cursor_index + _direction, 0, _count - 1);
	_ui._debug_cursor_index = _index;
	var _first = clamp(_index - 2, 0, max(0, _count - 5));
	var _end = min(_first + 5, _count);
	var _text = "Under cursor " + string(_index + 1) + "/" + string(_count);
	if _count > 1 {
		_text += "   PgUp / PgDn";
	}
	for (var i = _first; i < _end; i++) {
		var _element = _hits[i].element;
		var _prefix = i == _index ? "> " : "  ";
		_text += "\n" + _prefix + instanceof(_element) + " #" + string(_element.element_id)
			+ " " + string_copy(string(_element.name), 1, 28);
	}
	var _selected = _hits[_index].element;
	draw_set_font(fDebug);
	if _ui.debug_overlay_mode >= 2 {
		_luiRenderDebugGap(_selected.getContainer());
	}
	draw_set_alpha(0.95);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	var _detail = _luiGetDebugInfo(_ui, _selected);
	if _ui.debug_overlay_mode == 3 {
		draw_set_color(c_yellow);
		var _bounds = _selected._visible_bounds;
		draw_rectangle(_bounds.x1, _bounds.y1, _bounds.x2, _bounds.y2, true);
	}
	_luiDrawDebugText(_mouse_x + 24, _mouse_y + 24, _text + "\n\n" + _detail);
}

///@ignore
function _luiGetDebugGapMargin(_node, _edge) {
	var _margin = flexpanel_node_style_get_margin(_node, _edge);
	return _margin.unit == flexpanel_unit.point && !is_nan(_margin.value) ? _margin.value : 0;
}

///@desc Highlights the configured gap between adjacent items in one unwrapped Flex container.
///@ignore
function _luiRenderDebugGap(_container) {
	var _children = _container.content;
	var _end = array_length(_children);
	if _end < 2 || is_undefined(_container.flex_node) return;
	var _flex = _container.flex_node;
	var _gap = flexpanel_node_style_get_gap(_flex, flexpanel_gutter.all_gutters);
	if !(_gap > 0) || flexpanel_node_style_get_flex_wrap(_flex) != flexpanel_wrap.no_wrap return;

	var _direction = flexpanel_node_style_get_flex_direction(_flex);
	var _horizontal = _direction == flexpanel_flex_direction.row || _direction == flexpanel_flex_direction.row_reverse;
	var _reverse = _direction == flexpanel_flex_direction.row_reverse || _direction == flexpanel_flex_direction.column_reverse;
	var _start_edge = _horizontal ? flexpanel_edge.left : flexpanel_edge.top;
	var _end_edge = _horizontal ? flexpanel_edge.right : flexpanel_edge.bottom;
	var _clip = _container._child_clip_bounds;
	var _border = _luiReadDebugSpacing(_flex, flexpanel_node_style_get_border);
	var _padding = _luiReadDebugSpacing(_flex, flexpanel_node_style_get_padding);
	var _left = max(_container.x + _border.left + _padding.left, _clip.x1);
	var _top = max(_container.y + _border.top + _padding.top, _clip.y1);
	var _right = min(_container.x + _container.width - _border.right - _padding.right, _clip.x2);
	var _bottom = min(_container.y + _container.height - _border.bottom - _padding.bottom, _clip.y2);
	if _left >= _right || _top >= _bottom return;

	var _first = 0;
	var _owner = _container._scroll_owner;
	if !is_undefined(_owner) && is_array(_owner._scroll_rows)
		&& _owner._scroll_row_count == _end && _owner._scroll_layout_revision == _container.main_ui._layout_revision {
		_first = _owner._visible_row_start;
		_end = _owner._visible_row_end_exclusive;
	}

	var _previous_edge = undefined;
	var _label_center = undefined;
	draw_set_color(#5EE49B);
	draw_set_alpha(0.55);
	for (var i = _first; i < _end; i++) {
		var _child = _children[i];
		if _child.is_destroyed || _child._position_type == flexpanel_position_type.absolute continue;
		if !_child.visible || !_child._intersects_clip_region {
			if flexpanel_node_style_get_display(_child.flex_node) == flexpanel_display.none continue;
			// A hidden item can still occupy space in Flex.
			_previous_edge = undefined;
			continue;
		}

		var _position = _horizontal ? _child.x : _child.y;
		var _size = _horizontal ? _child.width : _child.height;
		var _start = _position - _luiGetDebugGapMargin(_child.flex_node, _start_edge);
		var _end_position = _position + _size + _luiGetDebugGapMargin(_child.flex_node, _end_edge);
		var _prior = _previous_edge;
		_previous_edge = _reverse ? _start : _end_position;
		if is_undefined(_prior) continue;

		var _after = _reverse ? _end_position : _prior;
		var _before = _reverse ? _prior : _start;
		if _after >= _before continue;

		// Center the configured gap when justify-content distributes more space.
		var _width = min(_gap, _before - _after);
		var _mid = (_after + _before) / 2;
		var _from = max(_mid - _width / 2, _horizontal ? _left : _top);
		var _to = min(_mid + _width / 2, _horizontal ? _right : _bottom);
		if _from >= _to continue;
		if is_undefined(_label_center) {
			_label_center = (_from + _to) / 2;
		}
		if _horizontal {
			draw_rectangle(_from, _top, _to, _bottom, false);
		} else {
			draw_rectangle(_left, _from, _right, _to, false);
		}
	}
	if !is_undefined(_label_center) {
		draw_set_alpha(0.95);
		draw_set_color(#0B291C);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		var _label_x = _horizontal ? _label_center : (_left + _right) / 2;
		var _label_y = _horizontal ? (_top + _bottom) / 2 : _label_center;
		draw_text(_label_x, _label_y, "gap");
	}
}

///@desc Builds detailed information for the selected element
///@ignore
function _luiGetDebugInfo(_ui, _node) {
	var _bounds = _node._visible_bounds;
	var _visible_w = max(0, _bounds.x2 - _bounds.x1);
	var _visible_h = max(0, _bounds.y2 - _bounds.y1);
	var _visibility = _visible_w < _node.width || _visible_h < _node.height ? " (clipped)" : "";
	var _flex = _node.flex_node;
	var _width = _luiFormatDebugDimension(flexpanel_node_style_get_width(_flex), "auto");
	var _height = _luiFormatDebugDimension(flexpanel_node_style_get_height(_flex), "auto");
	var _min_w = _luiFormatDebugDimension(flexpanel_node_style_get_min_width(_flex), "-");
	var _min_h = _luiFormatDebugDimension(flexpanel_node_style_get_min_height(_flex), "-");
	var _max_w = _luiFormatDebugDimension(flexpanel_node_style_get_max_width(_flex), "-");
	var _max_h = _luiFormatDebugDimension(flexpanel_node_style_get_max_height(_flex), "-");
	var _tags = "";
	for (var i = 0, _count = array_length(_node._tags); i < _count; i++) {
		_tags += (i == 0 ? "" : ", ") + string(_node._tags[i]);
	}
	var _info = instanceof(_node) + " #" + string(_node.element_id) + "  " + string(_node.name)
		+ "\nValue: " + _luiFormatDebugValue(_node)
		+ "\nTags: " + (_tags == "" ? "none" : _tags)
		+ $"\nVisible: {_visible_w} x {_visible_h}" + _visibility
		+ $"\nRequested: {_width} x {_height}"
		+ $"\nMin: {_min_w} x {_min_h}   Max: {_max_w} x {_max_h}";
	if _ui.debug_overlay_mode < 2 return _info;

	var _content_flex = _node.getContainer().flex_node;
	var _margin = _luiReadDebugSpacing(_flex, flexpanel_node_style_get_margin, true);
	var _padding = _luiReadDebugSpacing(_content_flex, flexpanel_node_style_get_padding);
	var _border = _luiSpacingEdges(_node._getLayoutBorder(_node.getStyle()));
	var _gap = flexpanel_node_style_get_gap(_content_flex, flexpanel_gutter.all_gutters);
	_info += $"\nSpacing (T/R/B/L)   Gap: {_gap} px"
		+ "\nMargin: " + _luiFormatDebugEdges(_margin)
		+ "\nBorder: " + _luiFormatDebugEdges(_border)
		+ "\nPadding: " + _luiFormatDebugEdges(_padding);
	if _ui.debug_overlay_mode != 3 return _info;

	var _path = "";
	var _ancestor = _node;
	while !is_undefined(_ancestor) && _ancestor != _ui {
		var _segment = _ancestor.name == LUI_AUTO_NAME ? instanceof(_ancestor) : string(_ancestor.name);
		_path = _path == "" ? _segment : _segment + " > " + _path;
		_ancestor = _ancestor.parent;
	}

	var _grow = flexpanel_node_style_get_flex_grow(_flex);
	var _shrink = flexpanel_node_style_get_flex_shrink(_flex);

	var _target = _ui.topmost_hovered_element;
	var _target_text = "none";
	if !is_undefined(_target) && !_target.is_destroyed {
		_target_text = _target == _node ? "selected element" : instanceof(_target) + " #" + string(_target.element_id);
	}
	var _input = "allowed";
	if _node.deactivated || _ui.deactivated {
		_input = "disabled";
	} else if !_ui.isInputAllowed(_node) {
		_input = "outside active modal";
	}

	var _cache = "off";
	if _node.cache_as_surface {
		_cache = _node._is_cache_dirty ? "dirty" : "clean";
	}

	return _info + "\nPath: " + _path
		+ $"\nGUI: ({_node.x}, {_node.y})  {_node.width} x {_node.height}"
		+ $"\nFlex grow: {_grow}   shrink: {_shrink}"
		+ "\nPointer target: " + _target_text
		+ "\nInput: " + _input + (_node.ignore_mouse ? "   Pointer: pass-through" : "")
		+ "\nFocus: " + (_node.has_focus ? "yes" : "no")
		+ "   Pressed: " + (_node.is_pressed ? "yes" : "no")
		+ "\nZ path: " + string(_node._z_order_path)
		+ "\nChildren: " + string(array_length(_node.content))
		+ "   Pending batches: " + string(array_length(_node.delayed_content))
		+ "   Explicit cache: " + _cache;
}

///@ignore
function _luiFormatDebugValue(_node) {
	var _value = _node.value;
	if is_undefined(_value) return "undefined";
	if is_instanceof(_node, LuiInput) && _node.is_masked return "<masked>";
	if is_array(_value) return $"<array: {array_length(_value)} items>";
	if is_struct(_value) return "<struct>";
	var _text = string_replace_all(string_replace_all(string(_value), "\r", "\\r"), "\n", "\\n");
	if string_length(_text) > 160 {
		_text = string_copy(_text, 1, 157) + "...";
	}
	return is_string(_value) ? "\"" + _text + "\"" : _text;
}

///@ignore
function _luiFormatDebugEdges(_edges) {
	return $"{_edges.top} / {_edges.right} / {_edges.bottom} / {_edges.left}";
}

///@ignore
function _luiFormatDebugDimension(_size, _fallback) {
	if _size.unit == flexpanel_unit.percent return string(_size.value) + "%";
	if _size.unit == flexpanel_unit.point && !is_nan(_size.value) return string(_size.value);
	return _fallback;
}

///@desc Renders debug rectangles for element boundaries and view region
///@arg {real} _x X-coordinate for rendering (default 0)
///@arg {real} _y Y-coordinate for rendering (default 0)
///@ignore
function _luiRenderDebugRectangles(_node, _x = 0, _y = 0) {
	// Remember previous colors
	var _prev_color = draw_get_color();
	var _prev_alpha = draw_get_alpha();

	// Set colors based on mouse hover
	if _node.isMouseHovered() {
		draw_set_alpha(1);
		draw_set_color(c_red);
	} else {
		draw_set_alpha(0.5);
		draw_set_color(make_color_hsv(_node.element_id * 20 % 255, 255, 255));
	}

	// Draw element boundary rectangle
	if _node.isMouseHovered() {
		draw_rectangle(_x - 1, _y - 1, _x + _node.width - 1 + 1, _y + _node.height - 1 + 1, true);
	} else {
		draw_rectangle(_x, _y, _x + _node.width - 1, _y + _node.height - 1, true);
	}

	// Draw view region rectangle
	draw_set_color(make_color_hsv(_node.element_id * 20 % 255, 255, 255));
	draw_rectangle(_node._visible_bounds.x1, _node._visible_bounds.y1, _node._visible_bounds.x2, _node._visible_bounds.y2, true);

	// Reset colors
	draw_set_color(_prev_color);
	draw_set_alpha(_prev_alpha);
}

///@ignore
function _luiReadDebugSpacing(_node, _get_edge, _show_auto = false) {
	static _sides = [flexpanel_edge.top, flexpanel_edge.right, flexpanel_edge.bottom, flexpanel_edge.left];
	var _values = [];
	for (var i = 0; i < array_length(_sides); i++) {
		var _value = _get_edge(_node, _sides[i]);
		if is_struct(_value) {
			if _show_auto && _value.unit == flexpanel_unit.auto {
				array_push(_values, "auto");
				continue;
			}
			_value = _value.value;
		}
		var _valid = is_real(_value) && !is_nan(_value);
		array_push(_values, _valid && (_show_auto || _value > 0) ? _value : 0);
	}
	return {top: _values[0], right: _values[1], bottom: _values[2], left: _values[3]};
}

///@ignore
function _luiRenderDebugSpacingBands(_left, _top, _right, _bottom, _edges, _color, _label) {
	if _left >= _right || _top >= _bottom return;
	if max(_edges.top, _edges.right, _edges.bottom, _edges.left) <= 0 return;
	var _alpha = draw_get_alpha();
	var _previous_color = draw_get_color();
	var _inner_top = min(_bottom, _top + _edges.top);
	var _inner_bottom = max(_inner_top, _bottom - _edges.bottom);

	draw_set_alpha(0.5);
	draw_set_color(_color);
	if _inner_top > _top {
		draw_rectangle(_left, _top, _right, _inner_top, false);
	}
	if _inner_bottom < _bottom {
		draw_rectangle(_left, _inner_bottom, _right, _bottom, false);
	}
	if _inner_top < _inner_bottom {
		if _edges.left > 0 {
			draw_rectangle(_left, _inner_top, min(_right, _left + _edges.left), _inner_bottom, false);
		}
		if _edges.right > 0 {
			draw_rectangle(max(_left, _right - _edges.right), _inner_top, _right, _inner_bottom, false);
		}
	}

	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
	draw_set_alpha(0.75);
	draw_text(_left + 2, _top + 2, _label);
	draw_set_alpha(_alpha);
	draw_set_color(_previous_color);
}

///@ignore
function _luiRenderDebugRectPadding(_node, _x, _y) {
	var _border = _luiReadDebugSpacing(_node.flex_node, flexpanel_node_style_get_border);
	var _padding = _luiReadDebugSpacing(_node.flex_node, flexpanel_node_style_get_padding);
	_luiRenderDebugSpacingBands(_x + _border.left, _y + _border.top, _x + _node.width - _border.right,
		_y + _node.height - _border.bottom, _padding, #F06292, "padding");
}

///@ignore
function _luiRenderDebugRectBorder(_node, _x, _y) {
	var _border = _luiSpacingEdges(_node._getLayoutBorder(_node.getStyle()));
	_luiRenderDebugSpacingBands(_x, _y, _x + _node.width, _y + _node.height, _border, #4DD0E1, "border");
}

///@ignore
function _luiRenderDebugRectMargin(_node, _x, _y) {
	var _margin = _luiReadDebugSpacing(_node.flex_node, flexpanel_node_style_get_margin);
	_luiRenderDebugSpacingBands(_x - _margin.left, _y - _margin.top, _x + _node.width + _margin.right,
		_y + _node.height + _margin.bottom, _margin, #FFB74D, "margin");
}

///@desc Draw debug text
///@ignore
function _luiDrawDebugText(_x, _y, _text) {
	var _padding = 8;
	var _wrap_width = max(1, min(400, display_get_gui_width()) - 2 * _padding);
	var _lines = [];
	var _text_width = 0;
	var _in_details = false;
	var _source_lines = string_split(_text, "\n");
	for (var i = 0, n = array_length(_source_lines); i < n; i++) {
		var _remaining = _source_lines[i];
		var _color = c_white;
		if i == 0 {
			_color = #8FD8FF;
		} else if !_in_details {
			_color = string_char_at(_remaining, 1) == ">" ? #FFD580 : #ADB9CA;
		}
		if _remaining == "" {
			_in_details = true;
		}

		while string_width(_remaining) > _wrap_width {
			var _split = 1;
			var _space = 0;
			for (var j = 2, _length = string_length(_remaining); j <= _length; j++) {
				if string_width(string_copy(_remaining, 1, j)) > _wrap_width {
					break;
				}
				_split = j;
				if string_char_at(_remaining, j) == " " {
					_space = j;
				}
			}
			var _line = string_copy(_remaining, 1, _space > 0 ? _space - 1 : _split);
			array_push(_lines, {text: _line, color: _color});
			_text_width = max(_text_width, string_width(_line));
			_remaining = string_delete(_remaining, 1, _space > 0 ? _space : _split);
		}
		array_push(_lines, {text: _remaining, color: _color});
		_text_width = max(_text_width, string_width(_remaining));
	}

	var _line_height = string_height("Ag") + 2;
	var _card_width = min(_wrap_width, _text_width) + 2 * _padding;
	var _card_height = array_length(_lines) * _line_height + 2 * _padding;
	_x = clamp(_x, 0, max(0, display_get_gui_width() - _card_width));
	_y = clamp(_y, 0, max(0, display_get_gui_height() - _card_height));
	draw_set_color(c_black);
	draw_rectangle(_x, _y, _x + _card_width, _y + _card_height, false);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	for (var i = 0, n = array_length(_lines); i < n; i++) {
		draw_set_color(_lines[i].color);
		draw_text(_x + _padding, _y + _padding + i * _line_height, _lines[i].text);
	}
}


///@desc Draw debug grid info
///@ignore
function _luiDrawScreenGrid(_ui) {
	draw_set_alpha(1);
	draw_set_color(c_red);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_font(fDebug);

	var _gui_width = display_get_gui_width();
	var _gui_height = display_get_gui_height();

	var _width = ceil(_gui_width / LUI_GRID_SIZE);
	var _height = ceil(_gui_height / LUI_GRID_SIZE);

	for (var _x = 0; _x <= _width; ++_x) {
		var _x_pos = _x * LUI_GRID_SIZE;
		draw_line(_x_pos, 0, _x_pos, _gui_height);

		for (var _y = 0; _y <= _height; ++_y) {
			var _y_pos = _y * LUI_GRID_SIZE;

			if _x == 0 {
				draw_line(0, _y_pos, _gui_width, _y_pos);
			}

			var _array = [];
			if _x < array_length(_ui._screen_grid) && _y < array_length(_ui._screen_grid[_x]) {
				_array = _ui._screen_grid[_x][_y];
			}
			draw_text(_x_pos + 2, _y_pos + 1, $"{_x}_{_y}");

			var _elements_in_cell = array_length(_array);
			for (var i = 0, n = min(18, _elements_in_cell); i < n; ++i) {
				if i mod 2 == 0 {
					draw_set_color(c_orange);
				} else {
					draw_set_color(c_red);
				}
				draw_text(_x_pos + 2, _y_pos + 1 + 12 + 6 * i, string_copy(_array[i].name, 0, 18));
			}
			draw_set_color(c_red);
			if _elements_in_cell > 18 {
				draw_text(_x_pos + 2, _y_pos + 1 + 12 + 6 * 18, $"and {_elements_in_cell - 18} elements...");
			}
		}
	}
}
