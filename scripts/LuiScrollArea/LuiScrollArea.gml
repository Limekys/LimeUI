/// @title LuiScrollArea, LuiScrollBar, LuiScrollThumb
/// @category Containers
/// @constructor
/// @func LuiScrollArea([_params])
///@desc A transparent viewport with optional horizontal and vertical scrolling.
/// Inherits from [LuiBase](foundations-luibase).
/// During vertical scrolling, offscreen rows in an ordered list refresh their screen position when they enter the viewport.
/// Use getLayoutBounds() to query the current position of an offscreen row.
///
/// Available parameters:
///
/// - scroll_x
/// - scroll_y
///@arg {Struct} [_params] Struct with parameters
function LuiScrollArea(_params = {}) : LuiBase(_params) constructor {
	// STATE

	self.scroll_x = _params[$ "scroll_x"] ?? false;
	self.scroll_y = _params[$ "scroll_y"] ?? false;
	self.ignore_mouse = !self.scroll_x && !self.scroll_y;
	
	if self.scroll_x || self.scroll_y {
		self._clip_children = true;
		self.scroll_offset_x = 0;
		self.scroll_offset_y = 0;
		self.scroll_target_offset_x = 0;
		self.scroll_target_offset_y = 0;
		self._pending_focus_reveal = undefined;
		self._scroll_bar_x = undefined;
		self._scroll_bar_y = undefined;
		self._panel_insets = {left: 0, top: 0, right: 0, bottom: 0};
		self._viewport_insets = {left: 0, top: 0, right: 0, bottom: 0};
		self._scroll_layout_revision = -1;
		self._scroll_row_count = 0;
		self._scroll_rows = undefined;
		self._visible_row_start = 0;
		self._visible_row_end_exclusive = 0;
		self._scrollbar_edge_inset = 4;
		self.scroll_smoothness = 0.02;
		self.scroll_container = new LuiAbsoluteContainer({x: 0, y: 0});
		self.scroll_container._scroll_owner = self;
		// Keep the viewport fixed while the content moves beneath it.
		self.scroll_container._clip_children = true;
		self.setContainer(self.scroll_container);
		self._scroll_insets = {left: 0, top: 0, right: 0, bottom: 0};
	}

	// PUBLIC API

	/// @method scrollTo([_offset_x], [_offset_y], [_immediate])
	///@desc Scrolls to offsets in GUI pixels. Zero starts at the beginning and negative values advance through the content.
	///@arg {Real|Undefined} [_offset_x] Horizontal offset or undefined to keep the current target
	///@arg {Real|Undefined} [_offset_y] Vertical offset or undefined to keep the current target
	///@arg {Bool} [_immediate] Applies the requested offsets without smoothing
	///@return {Struct} This scroll area
	static scrollTo = function(_offset_x = undefined, _offset_y = undefined, _immediate = false) {
		if self.is_destroyed || is_undefined(self.main_ui) || (!self.scroll_x && !self.scroll_y) return self;
		var _change_x = self.scroll_x && !is_undefined(_offset_x);
		var _change_y = self.scroll_y && !is_undefined(_offset_y);
		if !_change_x && !_change_y return self;

		if !self.main_ui._flex_layout_dirty && !is_undefined(self._flex_bounds) {
			if _change_x {
				_offset_x = clamp(_offset_x, self._getMinScrollOffset(true), 0);
			}
			if _change_y {
				_offset_y = clamp(_offset_y, self._getMinScrollOffset(), 0);
			}
		}
		if _change_x {
			self.scroll_target_offset_x = _offset_x;
		}
		if _change_y {
			self.scroll_target_offset_y = _offset_y;
		}
		if _immediate {
			var _previous_x = self.scroll_offset_x;
			var _previous_y = self.scroll_offset_y;
			if _change_x {
				self.scroll_offset_x = _offset_x;
			}
			if _change_y {
				self.scroll_offset_y = _offset_y;
			}
			if self.scroll_offset_x != _previous_x || self.scroll_offset_y != _previous_y {
				self._requestScrollUpdate();
			}
		} else if (self.scroll_offset_x != self.scroll_target_offset_x || self.scroll_offset_y != self.scroll_target_offset_y)
			&& !array_contains(self.main_ui._active_scroll_areas, self) {
			array_push(self.main_ui._active_scroll_areas, self);
		}
		return self;
	}

	// INTERNALS

	/// @pass true
	///@ignore
	/// @pass false
	static _getScrollGutter = function(_style) {
		return _style.scroll_slider_width > 0 ? _style.scroll_slider_width + self._scrollbar_edge_inset : 0;
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._applyLayoutBorder = function(_border) {
		_luiApplyFlexSpacing(self.flex_node, flexpanel_node_style_set_border, _border);
		if !self.scroll_x && !self.scroll_y return;

		// Flex uses edge reservations to constrain the absolute scroll container.
		var _gutter = self._getScrollGutter(self.getStyle());
		if self.scroll_x {
			flexpanel_node_style_set_border(self.flex_node, flexpanel_edge.bottom, _luiSpacingEdge(_border, 2) + _gutter);
		}
		if self.scroll_y {
			flexpanel_node_style_set_border(self.flex_node, flexpanel_edge.right, _luiSpacingEdge(_border, 1) + _gutter);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _getClipInsets = function() {
		if self.scroll_x || self.scroll_y return self._panel_insets;
		return self._getStyleClipInsets(self.getStyle());
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _getScrollInsets = function() {
		var _style = self.getStyle();
		var _o = self._getStyleClipInsets(_style);
		var _gutter = self._getScrollGutter(_style);
		var _border = _luiSpacingEdges(self._getLayoutBorder(_style));
		var _insets = self._scroll_insets;
		_insets.left = max(_o.left, _border.left);
		_insets.top = max(_o.top, _border.top);
		_insets.right = max(_o.right, _border.right + (self.scroll_y ? _gutter : 0));
		_insets.bottom = max(_o.bottom, _border.bottom + (self.scroll_x ? _gutter : 0));
		return _insets;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _getScrollContentInsets = function() {
		var _content = self.scroll_container;
		var _clip = self._getScrollInsets();
		var _insets = self._viewport_insets;
		_insets.left = self.x + _clip.left - _content.x;
		_insets.top = self.y + _clip.top - _content.y;
		_insets.right = _content.x + _content.width - (self.x + self.width - _clip.right);
		_insets.bottom = _content.y + _content.height - (self.y + self.height - _clip.bottom);
		return _insets;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _requestScrollUpdate = function() {
		if self.is_destroyed || is_undefined(self.main_ui) return;
		var _queue = self.main_ui._pending_scroll_areas;
		if !array_contains(_queue, self) {
			array_push(self.main_ui._pending_scroll_areas, self);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _applyScrollUpdate = function() {
		var _container = self.scroll_container;
		if _container.is_destroyed return;
		self._clampScrollOffsets();
		self._applyPendingFocusReveal();
		_container.invalidateCache("scroll updated");
		_container._applyLayoutGeometry(true);
		self._updateScrollBars();
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _clampScrollOffsets = function() {
		var _min_x = self.scroll_x ? self._getMinScrollOffset(true) : 0;
		var _min_y = self.scroll_y ? self._getMinScrollOffset() : 0;
		self.scroll_target_offset_x = clamp(self.scroll_target_offset_x, _min_x, 0);
		self.scroll_target_offset_y = clamp(self.scroll_target_offset_y, _min_y, 0);
		self.scroll_offset_x = clamp(self.scroll_offset_x, _min_x, 0);
		self.scroll_offset_y = clamp(self.scroll_offset_y, _min_y, 0);
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _getLayoutOffset = function() {
		return {x: self.scroll_offset_x, y: self.scroll_offset_y};
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _needsScrollBoundsRefresh = function() {
		return self.scroll_y && !self.scroll_x && self._scroll_layout_revision != self.main_ui._layout_revision;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _indexScrollRows = function(_children, _origin_y) {
		var _rows = [];
		var _previous_bottom = 0;
		for (var i = 0, n = array_length(_children); i < n; i++) {
			var _child = _children[i];
			var _bounds = _child._flex_bounds;
			if _child.is_destroyed || is_undefined(_bounds) || _bounds.height <= 0 return undefined;
			var _top = _bounds.top - _origin_y;
			if i > 0 && _top < _previous_bottom return undefined;
			_previous_bottom = _top + _bounds.height;
			array_push(_rows, {element: _child, top: _top, bottom: _previous_bottom});
		}
		return _rows;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _findScrollRow = function(_rows, _edge, _find_start) {
		var _low = 0;
		var _high = array_length(_rows);
		while _low < _high {
			var _mid = (_low + _high) div 2;
			var _row = _rows[_mid];
			if (_find_start && _row.bottom <= _edge) || (!_find_start && _row.top < _edge) {
				_low = _mid + 1;
			} else {
				_high = _mid;
			}
		}
		return _low;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _updateScrollChildren = function(_reuse_bounds, _offset_x, _offset_y) {
		if self.scroll_x || !self.scroll_y {
			self.scroll_container._applyChildLayoutGeometry(_reuse_bounds, _offset_x, _offset_y);
			return;
		}

		var _container = self.scroll_container;
		var _children = _container.content;
		var _count = array_length(_children);
		var _revision = self.main_ui._layout_revision;
		var _rebuild = !_reuse_bounds || self._scroll_layout_revision != _revision || self._scroll_row_count != _count;
		if _rebuild || is_undefined(self._scroll_rows) {
			for (var i = 0; i < _count; i++) {
				_children[i]._applyLayoutGeometry(!_rebuild, _offset_x, _offset_y);
			}
			if !_rebuild return;
			self._scroll_rows = self._indexScrollRows(_children, _container._flex_bounds.top);
			self._scroll_row_count = _count;
			self._scroll_layout_revision = _revision;
		}

		var _rows = self._scroll_rows;
		if is_undefined(_rows) return;
		var _clip = _container._child_clip_bounds;
		var _first = self._findScrollRow(_rows, _clip.y1 - _container.y, true);
		var _end = max(_first, self._findScrollRow(_rows, _clip.y2 - _container.y, false));
		if !_rebuild {
			// Clear rows leaving the viewport before refreshing the new range.
			for (var i = self._visible_row_start; i < self._visible_row_end_exclusive; i++) {
				if i >= _first && i < _end continue;
				_rows[i].element._propagateVisibleRegionState();
			}
			for (var i = _first; i < _end; i++) {
				_rows[i].element._applyLayoutGeometry(true, _offset_x, _offset_y);
			}
		}
		self._visible_row_start = _first;
		self._visible_row_end_exclusive = _end;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _queueFocusReveal = function(_item) {
		self._pending_focus_reveal = _item;
		self._requestScrollUpdate();
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _applyPendingFocusReveal = function() {
		var _item = self._pending_focus_reveal;
		self._pending_focus_reveal = undefined;
		if is_undefined(_item) || _item != self.main_ui.element_in_focus || !self.main_ui.isInputAllowed(_item) return;

		self._revealFocusBounds(_item.getLayoutBounds());
		self.scroll_offset_x = self.scroll_target_offset_x;
		self.scroll_offset_y = self.scroll_target_offset_y;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _getMinScrollOffset = function(_horizontal = false) {
		var _content = self.scroll_container._flex_bounds;
		if is_undefined(_content) || is_undefined(self._flex_bounds) return 0;
		var _o = self._getScrollInsets();
		if _horizontal return min(0, self._flex_bounds.left + self.width - _o.right - (_content.left + _content.width));
		return min(0, self._flex_bounds.top + self.height - _o.bottom - (_content.top + _content.height));
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _focusShift = function(_start, _size, _view_start, _view_end) {
		if _start < _view_start return _view_start - _start;
		if _start + _size > _view_end return max(_view_start - _start, _view_end - _start - _size);
		return 0;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _revealFocusBounds = function(_bounds) {
		var _view = self.getLayoutBounds();
		var _o = self._getScrollInsets();
		if self.scroll_x {
			var _dx = self._focusShift(_bounds.left, _bounds.width, _view.left + _o.left, _view.left + _view.width - _o.right);
			self.scroll_target_offset_x = clamp(self.scroll_offset_x + _dx, self._getMinScrollOffset(true), 0);
			_bounds.left += self.scroll_target_offset_x - self.scroll_offset_x;
		}
		if self.scroll_y {
			var _dy = self._focusShift(_bounds.top, _bounds.height, _view.top + _o.top, _view.top + _view.height - _o.bottom);
			self.scroll_target_offset_y = clamp(self.scroll_offset_y + _dy, self._getMinScrollOffset(), 0);
			_bounds.top += self.scroll_target_offset_y - self.scroll_offset_y;
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _updateScrollBars = function() {
		if !is_undefined(self._scroll_bar_x) && !self._scroll_bar_x.is_destroyed {
			self._scroll_bar_x._applyLayoutGeometry(true);
		}
		if !is_undefined(self._scroll_bar_y) && !self._scroll_bar_y.is_destroyed {
			self._scroll_bar_y._applyLayoutGeometry(true);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _handlePointerWheel = function(_data) {
		if !self.scroll_x && !self.scroll_y return;
		var _horizontal = self.scroll_x && (!self.scroll_y || _data.shift);
		var _step = self.getStyle().scroll_step * _data.delta;
		var _limit = self._getMinScrollOffset(_horizontal);
		var _previous = _horizontal ? self.scroll_target_offset_x : self.scroll_target_offset_y;
		_previous = clamp(_previous, _limit, 0);
		var _delta = _horizontal
			? (LUI_INVERT_SCROLL_X ? -_step : _step)
			: (LUI_INVERT_SCROLL_Y ? -_step : _step);
		var _next = clamp(_previous + _delta, _limit, 0);
		if _next == _previous return;

		if _horizontal {
			self.scrollTo(_next);
		} else {
			self.scrollTo(undefined, _next);
		}
		_data.stop_propagation = true;
	}

	// UPDATE

	/// @pass true
	///@ignore
	/// @pass false
	static _dragScroll = function(_drag, _x, _y) {
		var _dx = self.scroll_x ? _x - _drag.x : 0;
		var _dy = self.scroll_y ? _y - _drag.y : 0;
		if _dx == 0 && _dy == 0 return;
		if !_drag.active && _dx * _dx + _dy * _dy <= sqr(LUI_SCROLL_DRAG_DEAD_ZONE) return;

		_drag.active = true;
		_drag.x = _x;
		_drag.y = _y;
		self.scrollTo(self.scroll_target_offset_x + _dx, self.scroll_target_offset_y + _dy);
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _advanceScroll = function() {
		var _previous_x = self.scroll_offset_x;
		var _previous_y = self.scroll_offset_y;
		self._clampScrollOffsets();
		self.scroll_offset_x = SmoothApproachDelta(self.scroll_offset_x, self.scroll_target_offset_x, self.scroll_smoothness, 0.1);
		self.scroll_offset_y = SmoothApproachDelta(self.scroll_offset_y, self.scroll_target_offset_y, self.scroll_smoothness, 0.1);
		if self.scroll_offset_x != _previous_x || self.scroll_offset_y != _previous_y {
			self._requestScrollUpdate();
		}
		return self.scroll_offset_x != self.scroll_target_offset_x || self.scroll_offset_y != self.scroll_target_offset_y;
	}

	// EVENT HANDLERS

	self.addEvent(LUI_EV_CREATE, function(_e) {
		if _e.scroll_x || _e.scroll_y {
			_e.scroll_container._getClipInsets = method(_e, _e._getScrollContentInsets);
			_e.scroll_container.addEvent(LUI_EV_SIZE_UPDATE, function(_content) {
				_content._scroll_owner._requestScrollUpdate();
			});
			_e.addContentDirect(_e.scroll_container);
			if _e.scroll_x {
				_e._scroll_bar_x = new LuiScrollBar({area: _e, horizontal: true});
				_e.addContentDirect(_e._scroll_bar_x);
			}
			if _e.scroll_y {
				_e._scroll_bar_y = new LuiScrollBar({area: _e});
				_e.addContentDirect(_e._scroll_bar_y);
			}
			if _e.auto_height {
				flexpanel_node_style_set_flex(_e.flex_node, 1);
			}
			if _e.scroll_x && _e.scroll_container.auto_width {
				flexpanel_node_style_set_width(_e.scroll_container.flex_node, 0, flexpanel_unit.auto);
			}
		}
	});

	self.addEvent(LUI_EV_SIZE_UPDATE, function(_e) {
		if _e.scroll_x || _e.scroll_y {
			_e._requestScrollUpdate();
		}
	});

	self.addEvent(LUI_EV_STYLE_UPDATE, function(_e) {
		if _e.scroll_x || _e.scroll_y {
			_e._requestScrollUpdate();
		}
	});

	self.addEvent(LUI_EV_DESTROY, function(_e) {
		if (_e.scroll_x || _e.scroll_y) && !_e.scroll_container.is_destroyed {
			_e.scroll_container.destroy();
		}
	});
}

/// @constructor
/// @func LuiScrollBar(_params)
///@desc Scroll track with a draggable thumb, attached to a scroll area.
/// Inherits from [LuiBase](foundations-luibase).
///
/// Available parameters:
///
/// - area
/// - horizontal
///@arg {Struct} _params Scroll area and orientation
function LuiScrollBar(_params) : LuiBase({x: 0, y: 0, width: 1, height: 1}) constructor {
	// STATE

	if is_array(self._debug_param_keys) {
		self._debug_param_keys = variable_struct_get_names(_params);
	}
	self._area = _params.area;
	self._horizontal = _params[$ "horizontal"] ?? false;
	self._keyboard_focusable = false;
	self.setPositionAbsolute();

	// INTERNALS

	self._overlay_bounds = function() {
		var _bar = _luiGetScrollBarGeometry(self._area, self._horizontal);
		if is_undefined(_bar) return {left: self._area.x, top: self._area.y, width: 0, height: 0};
		return {left: _bar.x, top: _bar.y, width: _bar.width, height: _bar.height};
	}

	// DRAW

	self.draw = function() {
		var _style = self._area.getStyle();
		if !is_undefined(_style.sprite_scroll_slider) {
			draw_sprite_stretched_ext(_style.sprite_scroll_slider, 0, self.x, self.y, self.width, self.height, _style.color_back, draw_get_alpha());
		} else {
			var _color = _style.color_back;
			draw_rectangle_color(self.x, self.y, self.x + self.width, self.y + self.height, _color, _color, _color, _color, false);
		}
	}

	// EVENT HANDLERS

	self.addEvent(LUI_EV_CREATE, function(_e) {
		_e.addContentDirect(new LuiScrollThumb({panel: _e._area, horizontal: _e._horizontal}));
	});

	self.addEvent(LUI_EV_POINTER_DOWN, function(_e, _data) {
		if _data.button != mb_left || _data.target != _e return;
		var _area = _e._area;
		var _bar = _luiGetScrollBarGeometry(_area, _e._horizontal);
		if is_undefined(_bar) return;
		var _pointer = (_e._horizontal ? device_mouse_x_to_gui(0) : device_mouse_y_to_gui(0)) - _bar.start;
		if _pointer >= _bar.thumb_offset && _pointer <= _bar.thumb_offset + _bar.thumb_length return;
		var _delta = _pointer < _bar.thumb_offset ? -_bar.page : _bar.page;
		if _e._horizontal {
			_area.scrollTo(_area.scroll_offset_x - _delta);
		} else {
			_area.scrollTo(undefined, _area.scroll_offset_y - _delta);
		}
	});
}

/// @constructor
/// @func LuiScrollThumb([_params])
///@desc Draggable button used as the thumb of a scroll bar.
/// Inherits from [LuiButton](controls-luibutton).
///
/// Available parameters:
///
/// - panel
/// - horizontal
///@arg {Struct} [_params] Struct with parameters
function LuiScrollThumb(_params = {}) : LuiButton({x: 0, y: 0, width: 1, height: 1}) constructor {
	// STATE

	if is_array(self._debug_param_keys) {
		self._debug_param_keys = variable_struct_get_names(_params);
	}
	self._panel = _params[$ "panel"];
	self._horizontal = _params[$ "horizontal"] ?? false;
	self._grab_fraction = 0;
	self._keyboard_focusable = false;
	self.can_drag = true;
	self.setPositionAbsolute();

	// INTERNALS

	self._overlay_bounds = function() {
		var _bar = _luiGetScrollBarGeometry(self._panel, self._horizontal);
		if is_undefined(_bar) {
			return {left: self._panel.x, top: self._panel.y, width: 0, height: 0};
		}
		return {
			left: _bar.x + (self._horizontal ? _bar.thumb_offset : 0),
			top: _bar.y + (self._horizontal ? 0 : _bar.thumb_offset),
			width: self._horizontal ? _bar.thumb_length : _bar.width,
			height: self._horizontal ? _bar.height : _bar.thumb_length
		};
	}

	// UPDATE AND DRAW

	self.draw = function() {
		var _style = self._panel.getStyle();
		var _color = _style.color_secondary;
		if self.isMouseHovered() {
			_color = merge_color(_color, _style.color_hover, 0.5);
		}
		if self.is_pressed || self.is_dragging {
			_color = merge_color(_color, c_black, 0.5);
		}

		var _alpha = draw_get_alpha();
		if !is_undefined(_style.sprite_scroll_pin) {
			draw_sprite_stretched_ext(_style.sprite_scroll_pin, 0, self.x, self.y, self.width, self.height, _color, _alpha);
		} else {
			draw_rectangle_color(self.x, self.y, self.x + self.width, self.y + self.height,
				_color, _color, _color, _color, false);
		}
		if !is_undefined(_style.sprite_scroll_pin_border) {
			draw_sprite_stretched_ext(_style.sprite_scroll_pin_border, 0, self.x, self.y, self.width, self.height, _style.color_border, _alpha);
		}
	}

	// EVENT HANDLERS

	self.addEvent(LUI_EV_DRAG_START, function(_e) {
		var _panel = _e._panel;
		if _e._horizontal {
			_e._grab_fraction = clamp(_e.drag_offset_x / _e.width, 0, 1);
			_panel.scrollTo(_panel.scroll_offset_x, undefined, true);
		} else {
			_e._grab_fraction = clamp(_e.drag_offset_y / _e.height, 0, 1);
			_panel.scrollTo(undefined, _panel.scroll_offset_y, true);
		}
	});

	self.addEvent(LUI_EV_DRAGGING, function(_e, _data) {
		var _panel = _e._panel;
		var _bar = _luiGetScrollBarGeometry(_panel, _e._horizontal);
		if is_undefined(_bar) || _bar.travel <= 0 return;
		var _pointer = _e._horizontal ? _data.mouse_x : _data.mouse_y;
		var _position = _pointer - _bar.start - _e._grab_fraction * _bar.thumb_length;
		var _offset = clamp(_position / _bar.travel, 0, 1) * _bar.limit;
		if _e._horizontal {
			_panel.scrollTo(_offset, undefined, true);
		} else {
			_panel.scrollTo(undefined, _offset, true);
		}
	});

	self.addEvent(LUI_EV_DRAG_END, function(_e) {
		_e.invalidateCache();
	});
}

/// @pass true
///@ignore
/// @pass false
function _luiGetScrollBarGeometry(_area, _horizontal) {
	var _limit = _area._getMinScrollOffset(_horizontal);
	if _limit >= 0 return undefined;

	var _edge = _area._scrollbar_edge_inset;
	var _style = _area.getStyle();
	var _size = _style.scroll_slider_width;
	var _border = _luiSpacingEdges(_area._getLayoutBorder(_style));
	var _o = _area._getScrollInsets();
	var _span = _horizontal ? _area.width - _o.right : _area.height - _o.bottom;
	var _page = _span - (_horizontal ? _o.left : _o.top);
	var _length = _page - 2 * _edge;
	if _length <= 0 || _size <= 0 || _page <= 0 return undefined;

	var _thumb_length = clamp(_length * _page / (_page - _limit), min(_size, _length * 0.5), _length);
	var _travel = _length - _thumb_length;
	var _offset = _horizontal ? _area.scroll_offset_x : _area.scroll_offset_y;
	var _start = (_horizontal ? _area.x + _o.left : _area.y + _o.top) + _edge;
	return {
		x: _horizontal ? _start : _area.x + _area.width - _border.right - _edge - _size,
		y: _horizontal ? _area.y + _area.height - _border.bottom - _edge - _size : _start,
		width: _horizontal ? _length : _size,
		height: _horizontal ? _size : _length,
		start: _start,
		page: _page,
		limit: _limit,
		thumb_length: _thumb_length,
		thumb_offset: _travel * clamp(_offset / _limit, 0, 1),
		travel: _travel
	};
}
