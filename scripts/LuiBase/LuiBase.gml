/// @title LuiBase
/// @category Foundations
/// @constructor
/// @func LuiBase([_params])
///@desc The basic constructor of all elements, which contains all the basic functions and logic of each element.
///
/// Available parameters:
///
/// - x - x position for element (left position of flex node)
/// - y - y position for element (top position of flex node)
/// - r - right position for element (right position of flex node)
/// - b - bottom position for element (bottom position of flex node)
/// - width - width of element
/// - w - alias for width
/// - height - height of element
/// - h - alias for height
/// - min_width - minimum width of element
/// - min_height - minimum height of element
/// - max_width - maximum width of element
/// - max_height - maximum height of element
/// - name - unique name_id for element
///@arg {Struct} [_params] Struct with parameters
function LuiBase(_params = {}) constructor {
	// STATE AND PARAMETERS

	self.element_id = undefined; // Assigned when attached to a UI root.
	self.name = LUI_AUTO_NAME;							//Unique element identifier
	self.value = undefined;								//Value
	self.data = undefined;								//Different user data for personal use

	// Inherited and local styles
	self.style = undefined;								//Inheritable style (LuiStyle), flows down the hierarchy
	self.local_style = undefined;						//Local style overrides for this element only (plain struct)
	self._style_dirty = true;							//True when the cached effective style must be rebuilt
	self._cached_style = undefined;						//Cached effective style: style + class rules + local_style
	self._has_own_style = false;						//True if the style was set via setStyle() (protected from parent inheritance)
	self._style_delta = undefined;						//Persistent overrides applied on top of the inherited style (set by setStyle with a struct)

	// Layout bounds and constraints
	self.x = LUI_AUTO;									//Actual real calculated x position on the screen
	self.y = LUI_AUTO;									//Actual real calculated y position on the screen
	self.r = LUI_AUTO;
	self.b = LUI_AUTO;
	self.z = 0;											//Depth
	self.start_x = -1;									//First x position
	self.start_y = -1;									//First y position
	self.prev_x = -1;									//Previous floor(x) position on the screen
	self.prev_y = -1;									//Previous floor(y) position on the screen
	self.width = LUI_AUTO;								//Actual real calculated width of element
	self.height = LUI_AUTO;								//Actual real calculated height of element
	self.prev_w = -1;									//Previous width
	self.prev_h = -1;									//Previous height
	self.min_width = LUI_AUTO;
	self.min_height = LUI_AUTO;
	self._explicit_min_width = LUI_AUTO;
	self._explicit_min_height = LUI_AUTO;
	self._content_min_height = 0;
	self._applied_style = undefined;
	self.max_width = LUI_AUTO;
	self.max_height = LUI_AUTO;
	self.auto_x = false;
	self._position_type = flexpanel_position_type.relative;
	self._position_edges = {x: undefined, y: undefined, r: undefined, b: undefined};
	self._keep_in_viewport = false;
	self._viewport_align_right = false;
	self._viewport_clamp_revision = -1;
	self.auto_y = false;
	self.auto_width = false;
	self.auto_height = false;
	self._requested_width = undefined;
	self._requested_height = undefined;
	self._align_x = undefined;
	self._align_y = undefined;

	// Element tree
	self.parent = undefined;
	self._scroll_owner = undefined;
	self._flex_bounds = undefined;
	self._layout_move = undefined;
	self._overlay_bounds = undefined;
	self._overlay_local_position = undefined;
	self._child_bounds_stale = true;
	self.content = [];
	self.delayed_content = [];
	self.container = self; 								// Composite elements can redirect content to an inner container.
	self._content_spacing_owner = undefined;

	// Visibility and input state
	self.deactivated = false;
	self.visible = true;
	self._allows_visibility_changes = true;
	self.has_focus = false;
	self._keyboard_focusable = undefined;
	self._blocks_keyboard_shortcuts = false;
	self._shortcut_key = undefined;
	self._tags = [];
	self.ignore_mouse = false;
	self.ignore_mouse_all = undefined;
	self._content_update_pending = false;
	self.main_ui = undefined;
	self.tooltip = "";
	self._value_binding = undefined;
	self.is_pressed = false;
	self.is_mouse_hovered = false;
	self.is_adding = false;
	self.is_destroyed = false;
	self._is_modal = false;
	self.is_initialized = false;
	self._clip_children = false;
	self.flex_node = flexpanel_create_node({ name: self.name, data: {} });
	var _data = flexpanel_node_get_data(self.flex_node);
	_data.element = self;

	// Memo for _drawTruncatedText
	self._tc_string = "";
	self._tc_width = -1;
	self._tc_font = -1;
	self._tc_result = "";

	// Screen grid system
	self._screen_grid_cell_ids = []; //Screen grid to optimize the search for items under the mouse cursor
	
	// View region system
	self._visible_bounds = {
		x1: 0,
		y1: 0,
		x2: 10000,
		y2: 10000
	};
	self.prev_view_region = { // Visible bounds before the latest region update.
		x1: 0,
		y1: 0,
		x2: 10000,
		y2: 10000
	};
	
	// Region to which children are cropped (differs from _visible_bounds only for non-clipping parents)
	self._child_clip_bounds = { x1: 0, y1: 0, x2: 10000, y2: 10000 };
	self._intersects_clip_region = false;
	
	// Depth system
	self.nesting_level = 0;
	self._z_order_path = [];
	
	// Dragging system
	self.can_drag = false;
	self.is_dragging = false;
	self.drag_offset_x = 0;
	self.drag_offset_y = 0;

	// Visual Transform (Offset Transform) - Does not affect Flex layout or mouse collision
	self.visual_x = 0;
	self.visual_y = 0;
	self.visual_scale_x = 1;
	self.visual_scale_y = 1;
	self.visual_angle = 0;
	self.visual_alpha = 1;
	self.pivot_x = 0.5; // 0.0 to 1.0
	self.pivot_y = 0.5; // 0.0 to 1.0

	// Surface Caching (Render to Texture)
	self.cache_as_surface = false;		// Explicit caching requested by the caller
	self.cache_padding = 0;				// Extra space for content extending beyond the element
	self._cache_active = false;			// A complete cache is ready to draw
	self._cached_surface = -1;
	self._has_baked_cache = false;
	self._is_cache_dirty = true;
	self._cache_bake_clip = undefined;	// Local clip recorded by caches that follow scroll translation
	self._last_visual_alpha = self.visual_alpha;

	self.material = undefined;

	// Child draw order, sorted by z when it changes
	self._draw_children = [];
	self._draw_order_dirty = true;

	// Constructor parameters
	self._debug_param_keys = undefined;
	if is_struct(_params) {
		self._debug_param_keys = variable_struct_get_names(_params);
		self.x = _params[$ "x"] ?? LUI_AUTO;
		self.y = _params[$ "y"] ?? LUI_AUTO;
		self.r = _params[$ "r"] ?? LUI_AUTO;
		self.b = _params[$ "b"] ?? LUI_AUTO;
		self.min_width = _params[$ "min_width"] ?? LUI_AUTO;
		self.min_height = _params[$ "min_height"] ?? LUI_AUTO;
		self._explicit_min_width = self.min_width;
		self._explicit_min_height = self.min_height;
		self.max_width = _params[$ "max_width"] ?? 10000;
		self.max_height = _params[$ "max_height"] ?? 10000;
		self.width = _params[$ "width"] ?? _params[$ "w"] ?? LUI_AUTO;
		self.height = _params[$ "height"] ?? _params[$ "h"] ??  LUI_AUTO;
		self.name = _params[$ "name"] ?? LUI_AUTO_NAME;
	} else {
		_luiPrintError($"A structure with parameters was expected, but a {typeof(_params)} was received!");
	}

	// Optional instance hooks

	///@desc Calls every step
	self.step = undefined;

	///@desc Pre draw method call before draw method (for surfaces for example)
	self.preDraw = undefined;

	///@desc Draw method for element
	self.draw = undefined;

	// Event listeners
	self.event_listeners = {};

	// PUBLIC API

	// Data and identity

	/// @method get()
	///@desc Get value of this element
	///@return {any} Value depends on element
	static get = function() {
		return self.value;
	}

	/// @method set(_value)
	///@desc Set value
	///@arg {any} _value
	///@return {Struct} This element
	static set = function(_value) {
		if self.value != _value {
			var _redraw = self._valueAffectsRender(self.value, _value);
			self.value = _value;
			if !is_undefined(self._value_binding) {
				self._writeBoundValue();
			}
			self._dispatchEvent(LUI_EV_VALUE_UPDATE);
			if _redraw {
				self.invalidateCache();
			}
		}
		return self;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _valueAffectsRender = function(_previous, _next) {
		return true;
	}

	/// @method getData([_key])
	///@desc Get data struct or specified value from it
	///@arg {string} _key variable name
	///@return {Any} The data struct when no key is given, or the value stored under the requested key
	static getData = function(_key = undefined) {
		if is_undefined(_key) {
			return self.data;
		} else {
			return self.data[$ _key];
		}
	}

	/// @method setData(_key, [_value])
	///@desc Sets one data field or merges all fields from a struct.
	///@arg {String|Struct} _key Field name or struct of fields
	///@arg {Any} [_value] Value when a field name is supplied
	///@return {Struct} This element
	static setData = function(_key, _value = undefined) {
		if is_undefined(self.data) {
			self.data = {};
		}
		if is_struct(_key) {
			var _keys = variable_struct_get_names(_key);
			for (var i = 0, n = array_length(_keys); i < n; i++) {
				var _name = _keys[i];
				self.data[$ _name] = _key[$ _name];
			}
		} else {
			self.data[$ _key] = _value;
		}
		return self;
	}

	/// @method addTag(_tag)
	///@desc Adds a case-sensitive tag. Built-in tags use the lowercase concrete widget class without the Lui prefix.
	///@arg {String} _tag Tag to add
	///@return {Struct} This element
	static addTag = function(_tag) {
		if self.is_destroyed || _tag == "" || array_contains(self._tags, _tag) return self;
		array_push(self._tags, _tag);
		if !is_undefined(self.main_ui) {
			self._indexTag(_tag);
		}
		return self;
	}

	/// @method removeTag(_tag)
	///@desc Removes a tag from this element.
	///@arg {String} _tag Tag to remove
	///@return {Struct} This element
	static removeTag = function(_tag) {
		var _index = array_get_index(self._tags, _tag);
		if _index < 0 return self;
		array_delete(self._tags, _index, 1);
		if !is_undefined(self.main_ui) {
			self._unindexTag(_tag);
		}
		return self;
	}

	/// @method setName(_string)
	///@desc Set element unique identificator name (Used for get element from main ui container via getElement())
	///@return {Struct} This element
	static setName = function(_string) {
		if is_undefined(self.main_ui) || !variable_struct_exists(self.main_ui, "_elements_by_name") {
			self.name = _string;
		} else {
			if !variable_struct_exists(self.main_ui._elements_by_name, _string) {
				self._deleteElementName();
				self.name = _string;
				self._registerElementName();
			} else {
				_luiPrintWarning($"Element name \"{_string}\" already exists! Please give another name!");
			}
		}
		return self;
	}

	/// @method bindVariable(_source, _variable)
	///@desc Binds the object/struct variable to the element value
	///@return {Struct} This element
	static bindVariable = function(_source, _variable) {
		if _source != noone && _variable != "" {
			self._value_binding = {
				source : _source,
				variable : _variable
			}
			if !variable_instance_exists(_source, _variable) {
				_luiPrintWarning($"Trying to bind variable: Can't find variable '{_variable}'!");
			}
		} else {
			_luiPrintError($"Wrong variable name or instance!");
		}
		return self;
	}

	// Content and containers

	/// @method getContainer()
	///@desc Get container element
	///@return {Struct} The element that receives user content
	self.getContainer = function() {
		return self.container;
	}

	/// @method setContainer(_container)
	///@desc Sets the inner container that receives user content.
	///@return {Struct} This element
	static setContainer = function(_container) {
		var _previous = self.container;
		if !is_undefined(_previous) && _previous._content_spacing_owner == self {
			_previous._content_spacing_owner = undefined;
		}
		self.container = _container;
		if !is_undefined(_container) && _container != self {
			_container._content_spacing_owner = self;
		}
		return self;
	}

	/// @method getContent()
	///@desc Get content array
	///@return {Array} The children of the content container
	self.getContent = function() {
		return self.getContainer().content;
	}

	/// @method getFirst()
	///@desc Returns the first user content element.
	///@return {Struct} The first child, if present
	static getFirst = function() {
		return array_first(self.getContent());
	}

	/// @method getLast()
	///@desc Returns the last user content element.
	///@return {Struct} The last child, if present
	static getLast = function() {
		return array_last(self.getContent());
	}

	/// @method addContent(elements)
	///@desc Adds one or more children to this element's content container.
	/// Append an array of Flex weights as the last item to assign one weight per child in order.
	/// For example, `row.addContent([first, second, [0.3, 0.7]])` adds two children with weights 0.3 and 0.7.
	/// Final sizes also depend on available space and the children's size constraints.
	///@arg {Struct|Array} elements One LimeUI element or an array of elements with optional trailing Flex weights
	///@return {Struct} This element
	self.addContent = function(elements) {
		if self.is_destroyed return self;
		self.getContainer().addContentDirect(elements);
		return self;
	}

	/// @method addContentDirect(elements)
	///@desc Adds content directly to this element, bypassing its redirected content container.
	/// Supports the same optional trailing array of Flex weights as addContent().
	///@arg {Struct|Array} elements One LimeUI element or an array of elements with optional trailing Flex weights
	///@return {Struct} This element
	self.addContentDirect = function(elements) {

		// Convert to array if one element
		if !is_array(elements) {
			elements = [elements];
		}

		var _elements_count = array_length(elements);
		if self.is_destroyed || _elements_count == 0 return self;

		// Update array with delayed content for unordered adding
		if is_undefined(self.main_ui) {
			array_push(self.delayed_content, elements);
			return self;
		}

		// Take ranges from array
		var _ranges = elements[_elements_count - 1];
		if is_array(_ranges) {
			if array_length(_ranges) != _elements_count - 1 {
				if LUI_LOG_ERROR_MODE == 2 {
					_luiPrintWarning($"Incorrect number of ratios for {self.name} ({instanceof(self)}). Elements {_elements_count - 1}, but ratios {array_length(_ranges)}.\nThe others will be filled in automatically and the extra ones will be cut off.");
				}

				var _current_length = array_length(_ranges);
				var _target_length = _elements_count - 1;

				if _current_length < _target_length {
					var _sum = 0;
					for (var i = 0; i < _current_length; i++) {
						_sum += _ranges[i];
					}
					var _remaining = 1 - _sum;
					var _num = _remaining / (_target_length - _current_length);

					while (array_length(_ranges) < _target_length) {
						array_push(_ranges, _num);
					}
				}
			}

			_elements_count--;
		}

		// Adding
		for (var i = 0; i < _elements_count; i++) {

			// Get element
			var _element = elements[i];
			if !is_struct(_element) || !is_instanceof(_element, LuiBase) {
				_luiPrintWarning("addContent expects a LimeUI element.");
				continue;
			}
			if _element == self || _element.is_destroyed || _element.is_adding || !is_undefined(_element.main_ui) {
				_luiPrintWarning($"Cannot add element \"{_element.name}\". It is already attached, being added, or destroyed.");
				continue;
			}

			// Init element
			_element._initElement();

			_element.is_adding = true;

			// Init depth
			_element.nesting_level = self.nesting_level + 1;
			_element.element_id = self.main_ui._next_element_id++;
			self.main_ui.element_count++;
			_element.z = self.main_ui._next_z++;
			_element._z_order_path = array_concat(self._z_order_path, [_element.z]);

			// Inherit variables
			_element.parent = self;
			_element.main_ui = self.main_ui;

			// Style inheritance:
			// - Elements without their own style inherit the parent style as-is
			// - Elements with delta overrides rebuild their style on top of the parent style
			// - Elements with a fully autonomous style keep it untouched
			if !_element._has_own_style || is_struct(_element._style_delta) {
				_element._rebuildStyleFromInherited(self.style);
			}
			_element._style_dirty = true;

			// Mouse ignoring
			if !is_undefined(self.ignore_mouse_all) {
				_element.ignore_mouse_all = true;
				_element.ignore_mouse = true;
			}

			// Visibility
			if self.visible == false {
				_element.visible = self.visible;
			}

			// Flex setting up
			if array_length(_ranges) > 0 && i+1 <= array_length(_ranges) {
				flexpanel_node_style_set_flex(_element.flex_node, _ranges[i]);
				flexpanel_node_style_set_flex_shrink(_element.flex_node, _ranges[i]);
			}
			flexpanel_node_insert_child(self.flex_node, _element.flex_node, flexpanel_node_get_num_children(self.flex_node));

			// Apply styles settings
			_element._applyStyles();

			// Register element name
			_element._registerElementName();
			_element._registerTags();
			_element._validateConstructorParams();
			if !is_undefined(_element._shortcut_key) {
				_element._syncShortcutRegistration();
			}

			// Add to content array
			if !is_array(self.content) {
				self.content = [];
			}
			array_push(self.content, _element);
			self._draw_order_dirty = true;
			_element._addDelayedContent();

			// Call create event
			_element._dispatchEvent(LUI_EV_CREATE);

			_element.is_adding = false;
		}

		// Update content
		self.requestContentUpdate();

		// Update flex
		self.requestFlexLayout();

		return self;
	}

	/// @method addContentOriginal(elements)
	///@desc Use addContentDirect() to add content directly.
	///@deprecated
	///@return {Struct} This element
	self.addContentOriginal = function(elements) {
		return self.addContentDirect(elements);
	}

	/// @method destroyContent()
	///@desc Destroys all elements from real element container
	self.destroyContent = function() {
		if self.is_destroyed return;
		self.getContainer()._destroyAllNestedElements();
	}

	/// @method requestContentUpdate([_update_parent])
	///@desc Requests a content update. Optionally also requests updates on all ancestors.
	///@arg {Bool} [_update_parent] Include ancestors
	///@return {Struct} This element
	static requestContentUpdate = function(_update_parent = false) {
		self._content_update_pending = true;
		if _update_parent {
			if is_undefined(self.parent) return self;
			self.parent.requestContentUpdate(true);
		}
		return self;
	}

	/// @method setNeedToUpdateContent([_update_parent])
	///@desc Compatibility alias for requestContentUpdate().
	///@deprecated
	///@arg {Bool} [_update_parent] Include ancestors
	///@return {Struct} This element
	///@deprecated
	static setNeedToUpdateContent = function(_update_parent = false) {
		return self.requestContentUpdate(_update_parent);
	}

	// Layout

	/// @method getLayoutBounds([_relative])
	///@desc Returns the last Flex layout bounds without recalculating layout.
	/// Bounds are in GUI coordinates by default and exclude visual transforms.
	/// Coordinates and dimensions are zero before the first layout and after destruction.
	///@arg {Bool} [_relative] Return bounds relative to the Flex parent when true
	///@return {Struct} Calculated bounds with left, top, width and height
	static getLayoutBounds = function(_relative = false) {
		if self.is_destroyed || is_undefined(self.flex_node) {
			return {left: 0, top: 0, width: 0, height: 0};
		}
		if is_method(self._overlay_bounds) {
			if is_undefined(self._flex_bounds) return {left: 0, top: 0, width: 0, height: 0};
			var _overlay = self._overlay_bounds();
			if _relative && !is_undefined(self.parent) {
				_overlay.left -= self.parent.x;
				_overlay.top -= self.parent.y;
			}
			return _overlay;
		}
		var _bounds = flexpanel_node_layout_get_position(self.flex_node, _relative);
		var _node = self;
		while !is_undefined(_node) {
			var _move = _node._layout_move;
			if !is_undefined(_move) && _move.revision == self.main_ui._layout_revision {
				_bounds.left += _move.x;
				_bounds.top += _move.y;
			}
			if !is_undefined(_node._scroll_owner) {
				var _offset = _node._scroll_owner._getLayoutOffset();
				_bounds.left += _offset.x;
				_bounds.top += _offset.y;
			}
			if _relative return _bounds;
			_node = _node.parent;
		}
		return _bounds;
	}

	/// @method getWidth()
	///@desc Returns the width from the last Flex layout in GUI units.
	///@return {Real} Calculated width
	static getWidth = function() {
		return self.getLayoutBounds().width;
	}

	/// @method getHeight()
	///@desc Returns the height from the last Flex layout in GUI units.
	///@return {Real} Calculated height
	static getHeight = function() {
		return self.getLayoutBounds().height;
	}

	/// @method setPositionType([_type])
	///@desc Set flexpanel(element) position type (default is flexpanel_position_type.relative)
	///@arg {constant.flexpanel_position_type} [_type]
	///@return {Struct} This element
	static setPositionType = function(_type = flexpanel_position_type.relative) {
		var _flex_node = self.flex_node;
		self._position_type = _type;
		flexpanel_node_style_set_position_type(_flex_node, _type);
		if self.is_initialized && _type == flexpanel_position_type.absolute {
			self._applyAbsoluteDefaults();
		}
		self.requestFlexLayout();
		return self;
	}

	/// @method setPositionAbsolute()
	///@desc Shortcut method to make element position type absolute (eq. setPositionType(flexpanel_position_type.absolute))
	///@return {Struct} This element
	static setPositionAbsolute = function() {
		self.setPositionType(flexpanel_position_type.absolute);
		return self;
	}

	/// @method setPosX([_x])
	///@desc Set flexpanel(element) X position
	///@arg {real} [_x] left = X
	///@return {Struct} This element
	static setPosX = function(_x = LUI_AUTO) {
		return self.setPosition(_x);
	}

	/// @method setPosY([_y])
	///@desc Sets the requested top position.
	///@arg {Real} [_y] Top position
	///@return {Struct} This element
	static setPosY = function(_y = LUI_AUTO) {
		return self.setPosition(, _y);
	}

	/// @method setPosR([_r])
	///@desc Sets the requested right position.
	///@arg {Real} [_r] Right position
	///@return {Struct} This element
	static setPosR = function(_r = LUI_AUTO) {
		return self.setPosition(, , _r);
	}

	/// @method setPosB([_b])
	///@desc Sets the requested bottom position.
	///@arg {Real} [_b] Bottom position
	///@return {Struct} This element
	static setPosB = function(_b = LUI_AUTO) {
		return self.setPosition(, , , _b);
	}

	/// @method setPosition([_x], [_y], [_r], [_b])
	///@desc Sets the requested Flex offsets. Omit an offset to keep its current value.
	///@arg {Real} [_x] Left position
	///@arg {Real} [_y] Top position
	///@arg {Real} [_r] Right position
	///@arg {Real} [_b] Bottom position
	///@return {Struct} This element
	static setPosition = function(_x = LUI_AUTO, _y = LUI_AUTO, _r = LUI_AUTO, _b = LUI_AUTO) {
		var _changed = false;
		if _x != LUI_AUTO {
			_changed = self._setPositionEdge(flexpanel_edge.left, "x", _x) || _changed;
		}
		if _y != LUI_AUTO {
			_changed = self._setPositionEdge(flexpanel_edge.top, "y", _y) || _changed;
		}
		if _r != LUI_AUTO {
			_changed = self._setPositionEdge(flexpanel_edge.right, "r", _r) || _changed;
		}
		if _b != LUI_AUTO {
			_changed = self._setPositionEdge(flexpanel_edge.bottom, "b", _b) || _changed;
		}
		if _changed {
			self.requestFlexLayout();
		}
		return self;
	}

	/// @method setKeepInViewport([_enabled])
	///@desc Keeps an absolute element within the GUI viewport after layout.
	///@arg {Bool} [_enabled] Enable viewport clamping
	///@return {Struct} This element
	static setKeepInViewport = function(_enabled = true) {
		self._keep_in_viewport = _enabled;
		self.requestFlexLayout();
		return self;
	}

	/// @method setWidth([_width])
	///@desc Sets width in pixels or as a percentage of the Flex containing block.
	///@arg {Real|String} [_width] Pixel size or a string such as "50%"
	///@return {Struct} This element
	static setWidth = function(_width = LUI_AUTO) {
		return self.setSize(_width);
	}

	/// @method setHeight([_height])
	///@desc Sets height in pixels or as a percentage of the Flex containing block.
	///@arg {Real|String} [_height] Pixel size or a string such as "50%"
	///@return {Struct} This element
	static setHeight = function(_height = LUI_AUTO) {
		return self.setSize(, _height);
	}

	/// @method setSize([_width], [_height])
	///@desc Sets the size. Omit either dimension to keep it unchanged.
	///@arg {Real|String} [_width] Pixel size or a percentage string
	///@arg {Real|String} [_height] Pixel size or a percentage string
	///@return {Struct} This element
	static setSize = function(_width = LUI_AUTO, _height = LUI_AUTO) {
		var _width_changed = self._setDimension(true, _width);
		var _height_changed = self._setDimension(false, _height);
		if _width_changed || _height_changed {
			self.requestFlexLayout();
		}
		return self;
	}

	/// @method setFullSize()
	///@desc Sets both dimensions to 100% of the Flex containing block.
	///@return {Struct} This element
	static setFullSize = function() {
		return self.setSize("100%", "100%");
	}

	/// @method setMinWidth([_min_width])
	///@desc Set flexpanel(element) min width
	///@arg {real} [_min_width]
	///@return {Struct} This element
	static setMinWidth = function(_min_width = LUI_AUTO) {
		if _min_width != LUI_AUTO {
			self._explicit_min_width = _min_width;
		}
		var _flex_node = self.flex_node;
		var _update_flex = false;
		if _min_width != LUI_AUTO && self.min_width != _min_width {
			self.min_width = _min_width;
			flexpanel_node_style_set_min_width(_flex_node, _min_width, flexpanel_unit.point);
			_update_flex = true;
		}
		if _update_flex {
			self.requestFlexLayout();
		}
		return self;
	}

	/// @method setMaxWidth([_max_width])
	///@desc Set flexpanel(element) max width
	///@arg {real} [_max_width]
	///@return {Struct} This element
	static setMaxWidth = function(_max_width = LUI_AUTO) {
		var _flex_node = self.flex_node;
		var _update_flex = false;
		if _max_width != LUI_AUTO && self.max_width != _max_width {
			self.max_width = _max_width;
			flexpanel_node_style_set_max_width(_flex_node, _max_width, flexpanel_unit.point);
			_update_flex = true;
		}
		if _update_flex {
			self.requestFlexLayout();
		}
		return self;
	}

	/// @method setMinHeight([_min_height])
	///@desc Set flexpanel(element) min height
	///@arg {real} [_min_height]
	///@return {Struct} This element
	static setMinHeight = function(_min_height = LUI_AUTO) {
		if _min_height != LUI_AUTO {
			self._explicit_min_height = _min_height;
		}
		var _flex_node = self.flex_node;
		var _update_flex = false;
		if _min_height != LUI_AUTO && self.min_height != _min_height {
			self.min_height = _min_height;
			flexpanel_node_style_set_min_height(_flex_node, _min_height, flexpanel_unit.point);
			_update_flex = true;
		}
		if _update_flex {
			self.requestFlexLayout();
		}
		return self;
	}

	/// @method setMaxHeight([_max_height])
	///@desc Set flexpanel(element) max height
	///@arg {real} [_max_height]
	///@return {Struct} This element
	static setMaxHeight = function(_max_height = LUI_AUTO) {
		var _flex_node = self.flex_node;
		var _update_flex = false;
		if _max_height != LUI_AUTO && self.max_height != _max_height {
			self.max_height = _max_height;
			flexpanel_node_style_set_max_height(_flex_node, _max_height, flexpanel_unit.point);
			_update_flex = true;
		}
		if _update_flex {
			self.requestFlexLayout();
		}
		return self;
	}

	/// @method setMinMaxSize([_min_width], [_max_width], [_min_height], [_max_height])
	///@desc Set flexpanel(element) min/max sizes
	///@arg {real} [_min_width]
	///@arg {real} [_max_width]
	///@arg {real} [_min_height]
	///@arg {real} [_max_height]
	///@return {Struct} This element
	static setMinMaxSize = function(_min_width = LUI_AUTO, _max_width = LUI_AUTO, _min_height = LUI_AUTO, _max_height = LUI_AUTO) {
		if _min_width != LUI_AUTO {
			self._explicit_min_width = _min_width;
		}
		if _min_height != LUI_AUTO {
			self._explicit_min_height = _min_height;
		}
		var _flex_node = self.flex_node;
		var _update_flex = false;
		if _min_width != LUI_AUTO && self.min_width != _min_width {
			self.min_width = _min_width;
			flexpanel_node_style_set_min_width(_flex_node, _min_width, flexpanel_unit.point);
			_update_flex = true;
		}
		if _max_width != LUI_AUTO && self.max_width != _max_width {
			self.max_width = _max_width;
			flexpanel_node_style_set_max_width(_flex_node, _max_width, flexpanel_unit.point);
			_update_flex = true;
		}
		if _min_height != LUI_AUTO && self.min_height != _min_height {
			self.min_height = _min_height;
			flexpanel_node_style_set_min_height(_flex_node, _min_height, flexpanel_unit.point);
			_update_flex = true;
		}
		if _max_height != LUI_AUTO && self.max_height != _max_height {
			self.max_height = _max_height;
			flexpanel_node_style_set_max_height(_flex_node, _max_height, flexpanel_unit.point);
			_update_flex = true;
		}
		if _update_flex {
			self.requestFlexLayout();
		}
		return self;
	}

	/// @method setMargin(_margin)
	///@desc Sets the outer margin of this element.
	///@arg {Real|Array<Real>} _margin Uniform value or [top, right, bottom, left]
	///@return {Struct} This element
	static setMargin = function(_margin) {
		return self.setLocalStyle({margin: _margin});
	}

	/// @method setPadding(_padding)
	///@desc Sets the inset between the element's layout border and its content.
	///@arg {Real|Array<Real>} _padding Uniform value or [top, right, bottom, left]
	///@return {Struct} This element
	static setPadding = function(_padding) {
		return self.setLocalStyle({padding: _padding});
	}

	/// @method setGap(_gap)
	///@desc Sets the space between children in this element's content layout.
	///@arg {real} _gap
	///@return {Struct} This element
	static setGap = function(_gap) {
		return self.setLocalStyle({gap: _gap});
	}

	/// @method setBorder(_border)
	///@desc Reserves space for a layout border. Frame sprites are configured in the theme.
	///@arg {Real|Array<Real>} _border Uniform value or [top, right, bottom, left]
	///@return {Struct} This element
	static setBorder = function(_border) {
		return self.setLocalStyle({border: _border});
	}

	/// @method setFlexDirection([_direction])
	///@desc Set flexpanel direction (Default: flexpanel_flex_direction.column)
	///@arg {constant.flexpanel_flex_direction} [_direction]
	///@return {Struct} This element
	static setFlexDirection = function(_direction = flexpanel_flex_direction.column) {
		var _flex_node = self.getContainer().flex_node;
		flexpanel_node_style_set_flex_direction(_flex_node, _direction);
		self.requestFlexLayout();
		return self;
	}

	/// @method setFlexWrap([_wrap])
	///@desc Set flexpanel wrap type (Default: flexpanel_wrap.no_wrap)
	///@arg {constant.flexpanel_wrap} [_wrap]
	///@return {Struct} This element
	static setFlexWrap = function(_wrap = flexpanel_wrap.no_wrap) {
		var _flex_node = self.getContainer().flex_node;
		flexpanel_node_style_set_flex_wrap(_flex_node, _wrap);
		self.requestFlexLayout();
		return self;
	}

	/// @method setFlexGrow([_grow])
	///@desc Set flexpanel grow (Default: 1)
	///@arg {real} [_grow]
	///@return {Struct} This element
	static setFlexGrow = function(_grow = 1) {
		var _flex_node = self.flex_node;
		flexpanel_node_style_set_flex_grow(_flex_node, _grow);
		self.requestFlexLayout();
		return self;
	}

	/// @method setFlexShrink([_shrink])
	///@desc Set flexpanel shrink type (Default: 1)
	///@arg {real} [_shrink]
	///@return {Struct} This element
	static setFlexShrink = function(_shrink = 1) {
		var _flex_node = self.flex_node;
		flexpanel_node_style_set_flex_shrink(_flex_node, _shrink);
		self.requestFlexLayout();
		return self;
	}

	/// @method setFlexJustifyContent([_flex_justify])
	///@desc Set flexpanel justify content (Default: flexpanel_justify.start)
	///Aligns items along the main axis, controlling horizontal spacing
	///@arg {constant.flexpanel_justify} [_flex_justify]
	///@return {Struct} This element
	static setFlexJustifyContent = function(_flex_justify = flexpanel_justify.start) {
		var _flex_node = self.getContainer().flex_node;
		flexpanel_node_style_set_justify_content(_flex_node, _flex_justify);
		self.requestFlexLayout();
		return self;
	}

	/// @method setFlexAlignItems([_flex_align])
	///@desc Set flexpanel align items (Default: flexpanel_align.stretch)
	///Aligns items along the cross axis, affecting vertical alignment
	///@arg {constant.flexpanel_align} [_flex_align]
	///@return {Struct} This element
	static setFlexAlignItems = function(_flex_align = flexpanel_align.stretch) {
		var _flex_node = self.getContainer().flex_node;
		flexpanel_node_style_set_align_items(_flex_node, _flex_align);
		self.requestFlexLayout();
		return self;
	}

	/// @method setFlexAlignContent([_flex_justify])
	///@desc Set flexpanel align content (Default: flexpanel_justify.start)
	///Defines the spacing between flex lines when wrapping occurs.
	///@arg {constant.flexpanel_justify} [_flex_justify]
	///@return {Struct} This element
	static setFlexAlignContent = function(_flex_justify = flexpanel_justify.start) {
		var _flex_node = self.getContainer().flex_node;
		flexpanel_node_style_set_align_content(_flex_node, _flex_justify);
		self.requestFlexLayout();
		return self;
	}

	/// @method setFlexAlignSelf([_flex_align])
	///@desc Set flexpanel align self (Default: flexpanel_align.auto)
	///Overrides the container's alignment for this item on the cross axis
	///@arg {constant.flexpanel_align} [_flex_align]
	///@return {Struct} This element
	static setFlexAlignSelf = function(_flex_align = flexpanel_align.auto) {
		var _flex_node = self.flex_node;
		flexpanel_node_style_set_align_self(_flex_node, _flex_align);
		self.requestFlexLayout();
		return self;
	}

	/// @method alignCenter()
	///@desc Centers this element in the free space available on both axes in its Flex parent.
	///@return {Struct} This element
	static alignCenter = function() {
		return self._setSelfAlignment(0, 0);
	}

	/// @method alignLeft()
	///@desc Aligns this element to the left in its Flex parent.
	///@return {Struct} This element
	static alignLeft = function() {
		return self._setSelfAlignment(-1, undefined);
	}

	/// @method alignRight()
	///@desc Aligns this element to the right in its Flex parent.
	///@return {Struct} This element
	static alignRight = function() {
		return self._setSelfAlignment(1, undefined);
	}

	/// @method alignTop()
	///@desc Aligns this element to the top in its Flex parent.
	///@return {Struct} This element
	static alignTop = function() {
		return self._setSelfAlignment(undefined, -1);
	}

	/// @method alignBottom()
	///@desc Aligns this element to the bottom in its Flex parent.
	///@return {Struct} This element
	static alignBottom = function() {
		return self._setSelfAlignment(undefined, 1);
	}

	/// @method setFlexDisplay([_flex_display])
	///@desc Set flexpanel display(flex) or not(none) (Default: flexpanel_display.flex)
	///@arg {constant.flexpanel_display} [_flex_display]
	///@return {Struct} This element
	static setFlexDisplay = function(_flex_display = flexpanel_display.flex) {
		var _flex_node = self.flex_node;
		if flexpanel_node_style_get_display(_flex_node) != _flex_display {
			flexpanel_node_style_set_display(_flex_node, _flex_display);
			self.requestFlexLayout();
			self.requestContentUpdate(true);
		}
		return self;
	}

	/// @method centerContent()
	///@desc Centers the content. Calls setFlexJustifyContent and setFlexAlignItems with centering
	///@return {Struct} This element
	static centerContent = function() {
		self.setFlexJustifyContent(flexpanel_justify.center)
			.setFlexAlignItems(flexpanel_align.center);
		return self;
	}

	// Style

	/// @method getStyle()
	///@desc Returns the effective style (inherited style + class rules + local overrides).
	/// The result is cached and rebuilt only when the style is marked dirty.
	///@return {Struct.LuiStyle} The effective style
	static getStyle = function() {
		if self._style_dirty {
			self._cached_style = self._buildEffectiveStyle();
			self._style_dirty = false;
		}
		return self._cached_style;
	}

	/// @method getMainStyle()
	///@desc Returns the inheritable style without local overrides
	///@return {Struct.LuiStyle|Undefined} The inherited style source, if assigned
	static getMainStyle = function() {
		return self.style;
	}

	/// @method setStyle(_style)
	///@desc Sets the style for this element and its subtree.
	/// - Plain struct (e.g. { padding: 8 }) is merged as overrides on top of the inherited style.
	///   The overrides are persistent and survive parent theme changes.
	///   Pass undefined as a value to remove a single override, e.g. { padding: undefined }.
	/// - LuiStyle instance replaces the style completely (fully autonomous style).
	/// - undefined resets the own style back to parent inheritance.
	///@arg {Struct|LuiStyle} [_style] Style data or a LuiStyle instance
	///@return {Struct} This element
	static setStyle = function(_style) {
		if is_undefined(_style) {
			// Reset: inherit from the parent again
			self._has_own_style = false;
			self._style_delta = undefined;
			self.style = is_undefined(self.parent) ? undefined : self.parent.getMainStyle();
		} else if instanceof(_style) == "LuiStyle" {
			// Full replacement with a ready-made style instance
			self._style_delta = undefined;
			self.style = _style;
			self._has_own_style = true;
		} else {
			// Partial overrides: accumulate in delta and rebuild on top of the inherited style
			self._style_delta = _luiMergeOverrides(self._style_delta, _style);
			var _base = is_undefined(self.parent) ? undefined : self.parent.getMainStyle();
			if array_length(variable_struct_get_names(self._style_delta)) == 0 {
				// No overrides left: fall back to plain inheritance
				self._style_delta = undefined;
				self._has_own_style = false;
				self.style = _base;
			} else {
				self._has_own_style = true;
				self._rebuildStyleFromInherited(_base);
			}
		}
		self._style_dirty = true;
		self._propagateStyleToChildren();
		self._applyStyles();
		self.requestFlexLayout();
		self.invalidateCache();
		return self;
	}

	/// @method setLocalStyle(_local_style)
	///@desc Merges local style overrides for this element only (not inherited by children).
	/// Accepts a full style definition or a partial struct, e.g. { padding: 16 }.
	/// Pass undefined to clear all local overrides.
	/// Pass undefined as a value to remove a single override, e.g. { padding: undefined }.
	///@arg {Struct} [_local_style] Local overrides struct or undefined to clear all
	///@return {Struct} This element
	static setLocalStyle = function(_local_style) {
		if is_undefined(_local_style) {
			// Full reset of the local style
			self.local_style = undefined;
		} else {
			self.local_style = _luiMergeOverrides(self.local_style, _local_style);
		}
		self._style_dirty = true;
		self._applyStyles();
		self.requestFlexLayout();
		self.invalidateCache();
		return self;
	}

	/// @method invalidateStyle()
	///@desc Invalidates the cached effective style and re-applies styles in this subtree.
	/// Call this after mutating a shared style object in place.
	///@return {Struct} This element
	static invalidateStyle = function() {
		self._style_dirty = true;
		self._applyStyles(true);
		self._propagateStyleToChildren(true);
		self.requestFlexLayout();
		self.invalidateCache();
		return self;
	}

	// Visibility and input

	/// @method setVisible(_visible)
	///@desc Set element visibility (only visibility not flex display)
	///@return {Struct} This element
	static setVisible = function(_visible) {
		if self._allows_visibility_changes {
			if self.visible != _visible {
				// Change visible
				self.visible = _visible;
				// Events show/hide
				if _visible {
					self._dispatchEvent(LUI_EV_SHOW);
				} else {
					self._dispatchEvent(LUI_EV_HIDE);
				}
				// Grid update
				self._updateScreenGrid();
				// Update childs
				for (var i = array_length(self.content) - 1; i >= 0; i--) {
					self.content[i].setVisible(self.visible);
				}
				// Main surface update
				self.invalidateCache();
			}
		}
		return self;
	}

	/// @method show()
	///@desc Set visible to true and flex display to flex
	///@return {Struct} This element
	static show = function() {
		self.setVisible(true).setFlexDisplay(flexpanel_display.flex);
		return self;
	}

	/// @method hide()
	///@desc Set visible to false and flex display to none
	///@return {Struct} This element
	static hide = function() {
		self.setVisible(false).setFlexDisplay(flexpanel_display.none);
		return self;
	}

	/// @method allowVisibilityChanges([_allow])
	///@desc Enable or disable visibility switching by function setVisible()
	///@return {Struct} This element
	static allowVisibilityChanges = function(_allow = true) {
		self._allows_visibility_changes = _allow;
		return self;
	}

	/// @method setVisibilitySwitching(_allow)
	///@desc Use allowVisibilityChanges() to control whether visibility can change.
	///@deprecated
	///@return {Struct} This element
	static setVisibilitySwitching = function(_allow) {
		return self.allowVisibilityChanges(_allow);
	}

	/// @method activate()
	///@desc Activate an element
	///@return {Struct} This element
	static activate = function() {
		if self.deactivated {
			self.deactivated = false;
			if is_array(self.content) {
				array_foreach(self.content, function(_elm) {
					_elm.activate();
				});
			}
			self.invalidateCache();
		}
		return self;
	}

	/// @method deactivate()
	///@desc Deactivate an element
	///@return {Struct} This element
	static deactivate = function() {
		if !self.deactivated {
			self.deactivated = true;
			if is_array(self.content) {
				array_foreach(self.content, function(_elm) {
					_elm.deactivate();
				});
			}
			self.invalidateCache();
		}
		return self;
	}

	/// @method setFocus()
	///@desc setFocus
	///@return {Struct} This element
	static setFocus = function() {
		self.has_focus = true;
		self._dispatchEvent(LUI_EV_FOCUS_SET);
		return self;
	}

	/// @method removeFocus()
	///@desc Remove focus from element
	///@return {Struct} This element
	static removeFocus = function() {
		self.has_focus = false;
		self._dispatchEvent(LUI_EV_FOCUS_REMOVE);
		return self;
	}

	/// @method setKeyboardFocusable([_focusable])
	///@desc Overrides automatic keyboard focus detection. Pass undefined to restore automatic detection.
	///@arg {Bool|Undefined} [_focusable] Whether arrow navigation can focus this element
	///@return {Struct} This element
	static setKeyboardFocusable = function(_focusable = true) {
		self._keyboard_focusable = _focusable;
		return self;
	}

	/// @method setShortcut([_key])
	///@desc Binds a key to this element's click action. Omit the key to clear the binding.
	///@arg {Real|Undefined} [_key] GameMaker keyboard key code
	///@return {Struct} This element
	static setShortcut = function(_key = undefined) {
		self._shortcut_key = _key;
		self._syncShortcutRegistration();
		return self;
	}

	/// @method setMouseIgnore([_ignore])
	///@desc Enables/Disables mouse ignore mode
	///@return {Struct} This element
	static setMouseIgnore = function(_ignore = true) {
		self.ignore_mouse = _ignore;
		return self;
	}

	/// @method setMouseIgnoreAll([_ignore])
	///@desc Enables/Disables mouse ignore mode for this and all nested elements
	///@return {Struct} This element
	static setMouseIgnoreAll = function(_ignore = true) {
		self.ignore_mouse = _ignore;
		self.ignore_mouse_all = _ignore;
		var _content = self.getContent();
		for (var i = 0, n = array_length(_content); i < n; i++) {
			var _e = _content[i];
			_e.setMouseIgnoreAll(self.ignore_mouse_all);
		}
		return self;
	}

	/// @method isMouseHovered()
	///@desc Returns true if the mouse is hovered over this element
	///@return {Bool} Whether the element is the current hover target
	static isMouseHovered = function() {
		return self.is_mouse_hovered;
	}

	/// @method isPointerInsideBounds()
	///@desc Tests the pointer against this visible element's own bounds.
	///@return {Bool} Whether the pointer is inside the element bounds
	static isPointerInsideBounds = function() {
		if !self.visible return false;
		var _mouse_x = device_mouse_x_to_gui(0);
		var _mouse_y = device_mouse_y_to_gui(0);
		var _element_x = self.x;
		var _element_y = self.y;
		var _on_this = point_in_rectangle(_mouse_x, _mouse_y, _element_x, _element_y, _element_x + self.width - 1, _element_y + self.height - 1);
		return _on_this;
	}

	/// @method isPointerInsideClippedBounds()
	///@desc Tests this element and all its clipping ancestors against the pointer.
	///@return {Bool} Whether the pointer is inside the visible, clipped bounds
	static isPointerInsideClippedBounds = function() {
		if !self.isPointerInsideBounds() return false;
		var _p = self.parent;
		while (!is_undefined(_p)) {
			if _p._clip_children && !_p.isPointerInsideBounds() return false;
			_p = _p.parent;
		}
		return true;
	}

	/// @method isMouseHoveredChilds()
	///@desc Returns whether this element or one of its descendants is hovered.
	///@deprecated
	///@return {Bool} Whether the element or a descendant is hovered
	static isMouseHoveredChilds = function() {
		if !self.visible return false;
		var _mouse_x = device_mouse_x_to_gui(0);
		var _mouse_y = device_mouse_y_to_gui(0);
		var _on_element = false;
		for (var i = 0, n = array_length(self.content); i < n; ++i) {
			var _element = self.content[i];
			if _element.isMouseHoveredChilds() {
				return true;
			}
		}
		return self.isMouseHovered() ? true : false;
	}

	/// @method isMouseHoveredExc()
	///@desc Use isPointerInsideBounds() to test this element's bounds.
	///@deprecated
	///@return {Bool} Whether the pointer is inside this element
	static isMouseHoveredExc = function() {
		return self.isPointerInsideBounds();
	}

	/// @method isMouseHoveredParents()
	///@desc Use isPointerInsideClippedBounds() to include clipping ancestors.
	///@deprecated
	///@return {Bool} Whether the pointer is inside the clipped bounds
	static isMouseHoveredParents = function() {
		return self.isPointerInsideClippedBounds();
	}

	/// @method setTooltip(_string)
	///@desc Set popup text to element when mouse on it
	///@return {Struct} This element
	static setTooltip = function(_string) {
		self.tooltip = _string;
		return self;
	}

	// Draw order and cache settings

	/// @method setDepth(_new_z)
	///@desc Sets a new depth value for the element and recalculates _z_order_path for itself and its children
	///@return {Struct} This element
	static setDepth = function(_new_z) {
		self.z = _new_z;
		if !is_undefined(self.main_ui) {
			self.main_ui._next_z = max(self.main_ui._next_z, _new_z + 1);
		}
		if !is_undefined(self.parent) {
			self.parent._draw_order_dirty = true;
		}
		self._rebuildDepthArrayRec();
		self.invalidateCache();
		return self;
	}

	/// @method bringToFront()
	///@desc Brings the element to the front by setting a new maximum z value
	///@return {Struct} This element
	static bringToFront = function() {
		if is_undefined(self.main_ui) return self;
		return self.setDepth(self.main_ui._next_z);
	}

	/// @method setRenderRegionOffset([_region], right : 0, top : 0, bottom : 0})
	///@desc Sets this element's clip insets through a local style override.
	///@arg {struct, array} _region struct{left, right, top, bottom} or array [left, right, top, bottom]
	///@deprecated
	static setRenderRegionOffset = function(_region = {left : 0, right : 0, top : 0, bottom : 0}) {
		if is_struct(_region) {
			return self.setLocalStyle({ render_region_offset: _region });
		} else if is_array(_region) {
			var _count = array_length(_region);
			return self.setLocalStyle({ render_region_offset: {
				left: _count > 0 ? _region[0] : 0,
				right: _count > 1 ? _region[1] : 0,
				top: _count > 2 ? _region[2] : 0,
				bottom: _count > 3 ? _region[3] : 0
			} });
		} else {
			_luiPrintWarning($"setRenderRegionOffset: Wrong type appear, when struct or array is expected!");
		}

		return self;
	}

	/// @method setMaterial(_material)
	///@desc Set material (see luiMaterial)
	///@arg {Struct} _material
	///@return {Struct} This element
	static setMaterial = function(_material) {
		self.material = _material;
		self.invalidateCache();
		return self;
	}

	/// @method setCacheAsSurface(_enable)
	///@desc Enables or disables surface caching (flattens children into a single texture)
	///@arg {bool} _enable
	///@return {Struct} This element
	static setCacheAsSurface = function(_enable) {
		if self.cache_as_surface == _enable return self;
		self.cache_as_surface = _enable;
		self._is_cache_dirty = true;
		if !_enable {
			self._cache_active = false;
			self._freeCache();
		}
		self.invalidateCache();
		return self;
	}

	/// @method setCachePadding(_padding)
	///@desc Extra pixels around the element inside cached surface (for shadows, glow, overflowing children)
	///@arg {real} _padding
	///@return {Struct} This element
	static setCachePadding = function(_padding) {
		self.cache_padding = max(0, _padding);
		self.invalidateCache();
		return self;
	}

	/// @method invalidateCache([_reason])
	///@desc Marks this element's cache and its ancestor caches for redraw.
	///@arg {String} [_reason] Optional reason for cache diagnostics.
	///@return {Struct} This element
	static invalidateCache = function(_reason = "content") {
		var _probe = is_undefined(self.main_ui) ? undefined : self.main_ui._cache_probe;
		var _trace = !is_undefined(_probe) && !_probe.window._is_cache_dirty;
		var _element = self;
		while !is_undefined(_element) {
			_element._is_cache_dirty = true;
			_element = _element.parent;
		}
		if _trace && _probe.window._is_cache_dirty {
			_probe.reason = _reason;
			_probe.source = instanceof(self);
		}
		return self;
	}

	/// @method updateMainUiSurface()
	///@desc Use invalidateCache() after changing rendered content.
	///@deprecated
	///@return {Struct} This element
	static updateMainUiSurface = function() {
		if is_undefined(self.main_ui) return self;
		return self.invalidateCache();
	}

	// Events

	/// @method addEvent(_eventType, _callback)
	///@desc Add a callback for a specific event
	/// Check "LuiEvents" script for available events
	///@arg {string} _eventType The event type (constants of string e.g., LUI_EV_CREATE, LUI_EV_CLICK)
	///@arg {function} _callback The callback function to execute
	///@return {struct} The element itself for chaining
	static addEvent = function(_eventType, _callback) {
		if is_undefined(self.event_listeners[$ _eventType]) {
			self.event_listeners[$ _eventType] = [];
		}
		array_push(self.event_listeners[$ _eventType], _callback);
		return self;
	}

	/// @method removeEvent(_eventType, _callback)
	///@desc Removes every listener registered for this event with the same callback reference.
	///@arg {string} _eventType The event type
	///@arg {function} _callback The same callback reference passed to addEvent()
	///@return {struct} The element itself for chaining
	static removeEvent = function(_eventType, _callback) {
		if !is_undefined(self.event_listeners[$ _eventType]) {
			var _listeners = self.event_listeners[$ _eventType];
			for (var i = array_length(_listeners) - 1; i >= 0; i--) {
				if _listeners[i] == _callback {
					array_delete(_listeners, i, 1);
				}
			}
		}
		return self;
	}

	// LIFECYCLE

	/// @pass true
	///@desc Init element variables
	///@ignore
	/// @pass false
	static _initElement = function() {
		self.auto_x = self.x == LUI_AUTO && self.r == LUI_AUTO;
		self.auto_y = self.y == LUI_AUTO && self.b == LUI_AUTO;
		self.auto_width = is_undefined(self._requested_width) && self.width == LUI_AUTO;
		self.auto_height = is_undefined(self._requested_height) && self.height == LUI_AUTO;
		self._initFlexNode();
		self.is_initialized = true;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _syncShortcutRegistration = function() {
		if is_undefined(self.main_ui) return;
		var _ui = self.main_ui;
		var _index = array_get_index(_ui._shortcut_elements, self);
		if self.is_destroyed || is_undefined(self._shortcut_key) {
			if _index >= 0 {
				array_delete(_ui._shortcut_elements, _index, 1);
			}
		} else if _index < 0 {
			array_push(_ui._shortcut_elements, self);
		}
	}

	/// @pass true
	///@desc Adds elements from a delayed array
	///@ignore
	/// @pass false
	static _addDelayedContent = function() {
		var _batches = self.delayed_content;
		self.delayed_content = [];
		for (var i = 0, n = array_length(_batches); i < n; i++) {
			self.addContentDirect(_batches[i]);
		}
	}

	/// @method update()
	///@desc This function updates all nested elements
	///@return {Bool} False in the base implementation
	static update = function() {
		if !self._intersects_clip_region || !self.visible || self.deactivated return false;

		// Define the list of items to be processed
		var _elements = self.content;
		var _source_length = array_length(_elements);

		for (var i = _source_length - 1; i >= 0; --i) {
			var _element = _elements[i];

			// Delete destroyed elements
			if _element.is_destroyed {
				array_delete(_elements, i, 1);
				self._draw_order_dirty = true;
				continue;
			}

			// Skip the invisible elements
			if !_element._intersects_clip_region || !_element.visible || self.deactivated continue;

			// Updating the bound variables
			if !is_undefined(_element._value_binding) && _element.get() != variable_instance_get(_element._value_binding.source, _element._value_binding.variable) {
				_element._readBoundValue();
			}

			// Update content if required
			if _element._content_update_pending {
				_element._dispatchEvent(LUI_EV_CONTENT_UPDATE);
				_element._content_update_pending = false;
			}

			// Execute custom step and recursive update
			if is_method(_element.step) {
				_element.step();
			}

			// Call update for nested elements
			_element.update();
		}
	}

	/// @method destroy()
	///@desc Destroys self and all nested elements
	self.destroy = function() {
		// Double-Destroy protection
		if self.is_destroyed {
			return;
		}
		// Double-Destroy protection
		self.is_destroyed = true;
		if !is_undefined(self.main_ui) {
			for (var i = 0, n = array_length(self._tags); i < n; i++) {
				self._unindexTag(self._tags[i]);
			}
		}
		self._tags = [];
		self._deleteElementName();
		if !is_undefined(self._shortcut_key) {
			self._syncShortcutRegistration();
		}

		self._freeCache();
		// Destroy all content
		self._destroyAllNestedElements();
		// Release keyboard input before the element's listeners are removed.
		if !is_undefined(self.main_ui) && self == self.main_ui.element_in_focus {
			self.main_ui.element_in_focus = undefined;
			self.removeFocus();
		}
		self._cleanupScreenGrid();
		if !is_undefined(self.parent) {
			self.parent.requestContentUpdate(true);
		}
		self.requestFlexLayout();
		self.invalidateCache();
		// Delete flex_node
		if !is_undefined(self.flex_node) {
			// For the rest of the elements to react to the disappearance of this
			flexpanel_node_style_set_display(self.flex_node, flexpanel_display.none);
			// Delete flex node from memory
			self.flex_node = flexpanel_delete_node(self.flex_node, true);
		}
		// Call destroy event
		self._dispatchEvent(LUI_EV_DESTROY);
		// Clean all arrays and structs
		self.content = -1;
		self._z_order_path = -1;
		// Do not use delete here: _cached_style may reference a shared style object
		self.local_style = undefined;
		self._cached_style = undefined;
		self._applied_style = undefined;
		self._style_delta = undefined;
		delete self._visible_bounds; self._visible_bounds = undefined;
		delete self._child_clip_bounds; self._child_clip_bounds = undefined;
		self._draw_children = [];
		delete self.prev_view_region; self.prev_view_region = undefined;
		delete self._value_binding; self._value_binding = undefined;
		delete self.data; self.data = undefined;
		self.event_listeners = {};
		if !is_undefined(self.main_ui) {
			self.main_ui.element_count--;
		}
	}

	/// @pass true
	///@desc Destroys all nested elements
	///@ignore
	/// @pass false
	static _destroyAllNestedElements = function() {
		var _pending = self.delayed_content;
		self.delayed_content = [];
		for (var i = 0, n = array_length(_pending); i < n; i++) {
			var _batch = _pending[i];
			for (var j = 0, m = array_length(_batch); j < m; j++) {
				var _child = _batch[j];
				if is_struct(_child) && is_instanceof(_child, LuiBase) && is_undefined(_child.main_ui) {
					_child.destroy();
				}
			}
		}
		while (array_length(self.content) > 0) {
			var _element = array_pop(self.content);
			if !is_undefined(_element) {
				_element.destroy();
			}
		}
	}

	// INTERNALS

	// Event dispatch and registration

	/// @pass true
	///@ignore
	/// @pass false
	static _handlePointerWheel = function(_data) {
	}

	/// @pass true
	///@desc Call events from event listener
	///@ignore
	/// @pass false
	static _dispatchEvent = function(_eventType, _data = undefined) {
		if !is_undefined(self.event_listeners[$ _eventType]) {
			var _listeners = self.event_listeners[$ _eventType];
			for (var i = 0; i < array_length(_listeners); i++) {
				_listeners[i](self, _data);
			}
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _registerElementName = function() {
		if !variable_struct_exists(self.main_ui._elements_by_name, self.name) && self.name != LUI_AUTO_NAME {
			variable_struct_set(self.main_ui._elements_by_name, self.name, self);
		} else {
			if self.name != LUI_AUTO_NAME {
				_luiPrintWarning($"Element name \"{self.name}\" already exists! A new name will be given automatically.");
			}
			if self.name == LUI_AUTO_NAME {
				self.name = "";
			}
			var _new_name = self.name + "_" + string(self.element_id) + "_" + md5_string_utf8(self.name + string(self.element_id));
			variable_struct_set(self.main_ui._elements_by_name, _new_name, self);
			self.name = _new_name;
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _deleteElementName = function() {
		if !is_undefined(self.main_ui) && self != self.main_ui {
			if self.main_ui._elements_by_name[$ self.name] == self {
				variable_struct_remove(self.main_ui._elements_by_name, self.name);
			}
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _registerTags = function() {
		var _class = instanceof(self);
		if string_copy(_class, 1, 3) == "Lui" {
			var _tag = string_lower(string_delete(_class, 1, 3));
			if !array_contains(self._tags, _tag) {
				array_push(self._tags, _tag);
			}
		}
		for (var i = 0, n = array_length(self._tags); i < n; i++) {
			self._indexTag(self._tags[i]);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _indexTag = function(_tag) {
		var _index = self.main_ui._elements_by_tag;
		var _elements = _index[$ _tag] ?? [];
		array_push(_elements, self);
		_index[$ _tag] = _elements;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _unindexTag = function(_tag) {
		var _index = self.main_ui._elements_by_tag;
		var _elements = _index[$ _tag];
		if is_undefined(_elements) return;
		var _position = array_get_index(_elements, self);
		if _position < 0 return;
		array_delete(_elements, _position, 1);
		if array_length(_elements) == 0 {
			variable_struct_remove(_index, _tag);
		} else {
			_index[$ _tag] = _elements;
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _validateConstructorParams = function() {
		if is_undefined(self._debug_param_keys) return;
		var _keys = self._debug_param_keys;
		self._debug_param_keys = undefined;
		if !LUI_DEBUG_VALIDATE_PARAMS && (is_undefined(self.main_ui) || self.main_ui.debug_overlay_mode == 0) return;
		var _allowed = _luiGetConstructorKeys(instanceof(self));
		if is_undefined(_allowed) return;
		for (var i = 0, n = array_length(_keys); i < n; i++) {
			var _key = _keys[i];
			if !array_contains(_allowed, _key) {
				_luiPrintWarning($"Unknown constructor parameter \"{_key}\".");
			}
		}
	}

	// Variable binding

	/// @pass true
	///@desc Update element value from binded variable
	///@ignore
	/// @pass false
	static _readBoundValue = function() {
		var _source = self._value_binding.source;
		var _variable = self._value_binding.variable;
		if _source != noone && variable_instance_exists(_source, _variable) {
			var _source_value = variable_instance_get(_source, _variable);
			self.set(_source_value);
		} else {
			_luiPrintError($"Binded variable is wrong or no longer available!");
			self._value_binding = undefined;
		}
	}

	/// @pass true
	///@desc Update binded variable from element value
	///@ignore
	/// @pass false
	static _writeBoundValue = function() {
		var _source = self._value_binding.source;
		var _variable = self._value_binding.variable;
		if _source != noone && variable_instance_exists(_source, _variable) {
			var _element_value = self.get();
			variable_instance_set(_source, _variable, _element_value);
		} else {
			_luiPrintError($"Binded variable is wrong or no longer available!");
			self._value_binding = undefined;
		}
	}

	// Style inheritance

	/// @pass true
	///@desc Builds the effective style: style <- class rules <- local_style
	///@ignore
	/// @pass false
	static _buildEffectiveStyle = function() {
		var _base = self.style;
		var _has_local = is_struct(self.local_style) && array_length(variable_struct_get_names(self.local_style)) > 0;
		var _has_class_rules = is_struct(_base) && variable_struct_exists(_base._class_overrides, instanceof(self));
		// Fast path: nothing to overlay. If no base style exists, return a default style
		// so getStyle() always returns a valid LuiStyle instance (no undefined checks needed).
		if !_has_local && !_has_class_rules {
			return _base ?? new LuiStyle({});
		}
		// No base style: build from local overrides only
		if (is_undefined(_base)) return new LuiStyle(self.local_style ?? {});
		// Merge order: base <- class rules <- local overrides
		var _raw = _luiStyleToRawStruct(_base);
		if _has_class_rules {
			_raw = struct_merge(_raw, _base._class_overrides[$ instanceof(self)]);
		}
		if _has_local {
			_raw = struct_merge(_raw, self.local_style);
		}
		return new LuiStyle(_raw);
	}

	/// @pass true
	///@desc Passes the inheritable style down to children. Skips elements with a fully
	/// autonomous style; delta-based styles are rebuilt on top of the new inherited style.
	///@ignore
	/// @pass false
	static _propagateStyleToChildren = function(_force_notify = false) {
		if self.is_destroyed return self;
		// Composite widgets can redirect getContent to an inner container.
		var _content = self.content;
		for (var i = array_length(_content) - 1; i >= 0; --i) {
			var _child = _content[i];
			if _child.is_destroyed continue;
			if !_child._has_own_style || is_struct(_child._style_delta) {
				_child._applyInheritedStyle(self.style, _force_notify);
				if self.is_destroyed return self;
			}
		}
		return self;
	}

	/// @pass true
	///@desc Applies a style inherited from the parent. Called by the parent during propagation.
	///@ignore
	/// @pass false
	static _applyInheritedStyle = function(_style, _force_notify = false) {
		self._rebuildStyleFromInherited(_style);
		self._applyStyles(_force_notify);
		self.invalidateCache();
		self._propagateStyleToChildren();
		return self;
	}

	/// @pass true
	///@desc Rebuilds own style from the inherited style, applying delta overrides on top.
	/// Without delta, the inherited style is used as-is (shared reference, no copy).
	///@arg {Struct} _inherited_style Style inherited from the parent
	///@ignore
	/// @pass false
	static _rebuildStyleFromInherited = function(_inherited_style) {
		if is_struct(self._style_delta) {
			var _raw = is_undefined(_inherited_style) ? {} : _luiStyleToRawStruct(_inherited_style);
			self.style = new LuiStyle(struct_merge(_raw, self._style_delta));
		} else {
			self.style = _inherited_style;
		}
		self._style_dirty = true;
		return self;
	}

	/// @pass true
	///@desc Applies the effective style to the flex node. Class rules and local overrides
	/// are already baked into the effective style by _buildEffectiveStyle().
	///@ignore
	/// @pass false
	static _applyStyles = function(_force_notify = false) {
		if self.is_destroyed return;
		var _style = self.getStyle();
		if is_undefined(_style) return;
		var _previous = self._applied_style;
		if LUI_LOG_ERROR_MODE >= 2 {
			if _force_notify || is_undefined(_previous) || _style.margin != _previous.margin {
				_luiWarnInvalidSpacing("margin", _style.margin);
			}
			if _force_notify || is_undefined(_previous) || _style.padding != _previous.padding {
				_luiWarnInvalidSpacing("padding", _style.padding);
			}
			if _force_notify || is_undefined(_previous) || _style.border != _previous.border {
				_luiWarnInvalidSpacing("border", _style.border);
			}
		}
		var _margin = self._getLayoutMargin(_style);
		_luiApplyFlexSpacing(self.flex_node, flexpanel_node_style_set_margin, _margin, true);
		self._applySelfAlignment(_margin);
		self._applyLayoutBorder(self._getLayoutBorder(_style));

		var _container = self.getContainer();
		// Internal containers use the spacing of the widget that exposes their content.
		var _spacing = is_undefined(_container._content_spacing_owner) ? _style : _container._content_spacing_owner.getStyle();
		_luiApplyFlexSpacing(_container.flex_node, flexpanel_node_style_set_padding, _spacing.padding);
		flexpanel_node_style_set_gap(_container.flex_node, flexpanel_gutter.all_gutters, _spacing.gap);
		if !is_undefined(self.parent) {
			self._applyStyleMinSize(_style);
		}

		self._applied_style = _style;
		if !self.is_adding && !is_undefined(_previous) && (_force_notify || _previous != _style) {
			self._dispatchEvent(LUI_EV_STYLE_UPDATE, _style);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _getLayoutMargin = function(_style) {
		return is_undefined(self._content_spacing_owner) ? _style.margin : 0;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _getLayoutBorder = function(_style) {
		return is_undefined(self._content_spacing_owner) ? _style.border : 0;
	}

	/// @pass true
	///@ignore
	/// @pass false
	self._applyLayoutBorder = function(_border) {
		_luiApplyFlexSpacing(self.flex_node, flexpanel_node_style_set_border, _border);
	}

	/// @pass true
	///@desc Returns the area available to built-in drawing in untransformed UI coordinates.
	///@ignore
	/// @pass false
	static _getDrawContentBounds = function(_style, _include_padding = true) {
		var _border = _luiSpacingEdges(self._getLayoutBorder(_style));
		var _padding = _luiSpacingEdges(_include_padding ? _style.padding : 0);
		var _width = max(0, self.width);
		var _height = max(0, self.height);
		var _left = min(_width, _border.left + _padding.left);
		var _top = min(_height, _border.top + _padding.top);
		return {
			left: self.x + _left, top: self.y + _top,
			width: max(0, _width - _left - _border.right - _padding.right),
			height: max(0, _height - _top - _border.bottom - _padding.bottom)
		};
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _applyStyleMinSize = function(_style) {
		var _min_width = self._explicit_min_width;
		var _min_height = self._explicit_min_height;
		if _min_width == LUI_AUTO {
			_min_width = is_real(self._requested_width) ? min(self._requested_width, _style.min_width) : _style.min_width;
		}
		if _min_height == LUI_AUTO {
			_min_height = is_real(self._requested_height) ? min(self._requested_height, _style.min_height) : _style.min_height;
		}
		if is_undefined(self._requested_height) {
			_min_height = max(_min_height, self._content_min_height);
		}
		self.min_width = _min_width;
		self.min_height = _min_height;
		flexpanel_node_style_set_min_width(self.flex_node, _min_width, flexpanel_unit.point);
		flexpanel_node_style_set_min_height(self.flex_node, _min_height, flexpanel_unit.point);
	}

	// Flex layout

	/// @pass true
	///@desc Initialize flex node
	///@ignore
	/// @pass false
	static _initFlexNode = function() {
		if self.x != LUI_AUTO {
			self._setPositionEdge(flexpanel_edge.left, "x", self.x);
		}
		if self.r != LUI_AUTO {
			self._setPositionEdge(flexpanel_edge.right, "r", self.r);
		}
		if self.y != LUI_AUTO {
			self._setPositionEdge(flexpanel_edge.top, "y", self.y);
		}
		if self.b != LUI_AUTO {
			self._setPositionEdge(flexpanel_edge.bottom, "b", self.b);
		}
		if self._position_type == flexpanel_position_type.absolute {
			self._applyAbsoluteDefaults();
		}

		// Width
		if is_undefined(self._requested_width) {
			if self.auto_width {
				flexpanel_node_style_set_width(self.flex_node, 100, flexpanel_unit.percent);
				flexpanel_node_style_set_flex_shrink(self.flex_node, 1);
			} else {
				self._setDimension(true, self.width);
			}
		}

		// Height
		if is_undefined(self._requested_height) && !self.auto_height {
			self._setDimension(false, self.height);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _setDimension = function(_horizontal, _size) {
		var _previous = _horizontal ? self._requested_width : self._requested_height;
		if _size == LUI_AUTO || _size == _previous return false;

		var _unit = flexpanel_unit.point;
		var _value = _size;
		if is_string(_size) {
			var _length = string_length(_size);
			var _number = string_copy(_size, 1, max(0, _length - 1));
			var _digits = string_digits(_number);
			if string_char_at(_size, _length) != "%" || _digits == ""
				|| string_replace_all(_number, ".", "") != _digits || string_count(".", _number) > 1 {
				_luiPrintWarning("Expected a size in pixels or a percentage string such as \"50%\".");
				return false;
			}
			_unit = flexpanel_unit.percent;
			_value = real(_number);
		} else if !is_real(_size) || _size < 0 {
			_luiPrintWarning("Expected a non-negative pixel size or percentage.");
			return false;
		}

		if _horizontal {
			self._requested_width = _size;
			flexpanel_node_style_set_width(self.flex_node, _value, _unit);
			if !self.is_initialized {
				self.width = _unit == flexpanel_unit.point ? _value : LUI_AUTO;
			}
		} else {
			self._requested_height = _size;
			flexpanel_node_style_set_height(self.flex_node, _value, _unit);
			if !self.is_initialized {
				self.height = _unit == flexpanel_unit.point ? _value : LUI_AUTO;
			}
		}
		return true;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _setSelfAlignment = function(_x, _y) {
		if !is_undefined(_x) {
			self._align_x = _x;
		}
		if !is_undefined(_y) {
			self._align_y = _y;
		}
		var _style = self.getStyle();
		self._applySelfAlignment(self._getLayoutMargin(_style));
		self.requestFlexLayout();
		return self;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _applySelfAlignment = function(_margin) {
		if !is_undefined(self._align_x) {
			self._setAlignMargin(flexpanel_edge.left, self._align_x >= 0, _luiSpacingEdge(_margin, 3, true));
			self._setAlignMargin(flexpanel_edge.right, self._align_x <= 0, _luiSpacingEdge(_margin, 1, true));
		}
		if !is_undefined(self._align_y) {
			self._setAlignMargin(flexpanel_edge.top, self._align_y >= 0, _luiSpacingEdge(_margin, 0, true));
			self._setAlignMargin(flexpanel_edge.bottom, self._align_y <= 0, _luiSpacingEdge(_margin, 2, true));
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _setAlignMargin = function(_edge, _auto, _margin) {
		flexpanel_node_style_set_margin(self.flex_node, _edge, _auto ? 0 : _margin,
			_auto ? flexpanel_unit.auto : flexpanel_unit.point);
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _setPositionEdge = function(_edge, _key, _value) {
		if self._position_edges[$ _key] == _value return false;
		self._position_edges[$ _key] = _value;
		flexpanel_node_style_set_position(self.flex_node, _edge, _value, flexpanel_unit.point);
		// Keep the requested value available until the first layout.
		if !self.is_initialized {
			self[$ _key] = _value;
		}
		if _edge == flexpanel_edge.left || _edge == flexpanel_edge.right {
			self.auto_x = false;
		} else {
			self.auto_y = false;
		}
		return true;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _applyAbsoluteDefaults = function() {
		if self.auto_x {
			self._setPositionEdge(flexpanel_edge.left, "x", 0);
		}
		if self.auto_y {
			self._setPositionEdge(flexpanel_edge.top, "y", 0);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _moveAbsoluteInViewport = function(_left, _top, _width, _height, _target_x, _target_y, _allow_translation = false) {
		var _ui = self.main_ui;
		if _ui.width <= 0 || _ui.height <= 0 || _width <= 0 || _height <= 0 return;
		var _max_x = _ui.width - _width;
		var _x = self._viewport_align_right && _max_x < 0 ? _max_x : clamp(_target_x, 0, max(0, _max_x));
		var _dx = _x - _left;
		var _dy = clamp(_target_y, 0, max(0, _ui.height - _height)) - _top;
		var _edges = self._position_edges;
		if _allow_translation && !is_undefined(_edges.x) && !is_undefined(_edges.y) {
			var _edge_x = _edges.x + (abs(_dx) >= 0.5 ? _dx : 0);
			var _edge_y = _edges.y + (abs(_dy) >= 0.5 ? _dy : 0);
			if self._tryTranslateAbsolute(_edge_x, _edge_y) return;
		}
		var _changed = false;
		if abs(_dx) >= 0.5 {
			if !is_undefined(_edges.x) {
				_changed = self._setPositionEdge(flexpanel_edge.left, "x", _edges.x + _dx) || _changed;
			}
			if !is_undefined(_edges.r) {
				_changed = self._setPositionEdge(flexpanel_edge.right, "r", _edges.r - _dx) || _changed;
			}
		}
		if abs(_dy) >= 0.5 {
			if !is_undefined(_edges.y) {
				_changed = self._setPositionEdge(flexpanel_edge.top, "y", _edges.y + _dy) || _changed;
			}
			if !is_undefined(_edges.b) {
				_changed = self._setPositionEdge(flexpanel_edge.bottom, "b", _edges.b - _dy) || _changed;
			}
		}
		if _changed {
			self.requestFlexLayout();
		}
	}

	/// @pass true
	///@desc Queues a position-only move for a fixed-size absolute child of the UI root.
	///@ignore
	/// @pass false
	static _tryTranslateAbsolute = function(_x, _y) {
		var _ui = self.main_ui;
		var _edges = self._position_edges;
		if self.is_destroyed || is_undefined(_ui) || self.parent != _ui || _ui._flex_layout_dirty
			|| is_undefined(self._flex_bounds) || self._position_type != flexpanel_position_type.absolute
			|| !is_real(self._requested_width) || !is_real(self._requested_height) || is_method(self._overlay_bounds)
			|| is_undefined(_edges.x) || is_undefined(_edges.y) || !is_undefined(_edges.r) || !is_undefined(_edges.b) return false;

		var _dx = _x - _edges.x;
		var _dy = _y - _edges.y;
		if _dx == 0 && _dy == 0 return true;

		// Record a delta from the native Flex bounds for the current layout revision.
		var _move = self._layout_move;
		if is_undefined(_move) || _move.revision != _ui._layout_revision {
			_move = {revision: _ui._layout_revision, x: 0, y: 0, next_x: 0, next_y: 0, queued: false};
			self._layout_move = _move;
		}

		if self._keep_in_viewport {
			var _left = self._flex_bounds.left + _move.next_x + _dx;
			var _top = self._flex_bounds.top + _move.next_y + _dy;
			var _max_x = _ui.width - self.width;
			var _min_x = self._viewport_align_right ? min(0, _max_x) : 0;
			if _left < _min_x - 0.5 || _left > max(0, _max_x) + 0.5
				|| _top < -0.5 || _top > max(0, _ui.height - self.height) + 0.5 return false;
		}

		// Keep the native position in sync for the next full Flex calculation.
		self._setPositionEdge(flexpanel_edge.left, "x", _x);
		self._setPositionEdge(flexpanel_edge.top, "y", _y);
		_move.next_x += _dx;
		_move.next_y += _dy;
		if !_move.queued {
			_move.queued = true;
			array_push(_ui._pending_layout_moves, self);
		}
		return true;
	}

	/// @method requestFlexLayout()
	///@desc Requests a Flex layout pass for the UI.
	///@return {Struct} This element
	static requestFlexLayout = function() {
		if !is_undefined(self.main_ui) {
			self.main_ui._flex_layout_dirty = true;
		}
		return self;
	}

	/// @method updateMainUiFlex([_update_parent])
	///@desc Use requestFlexLayout() to request a layout pass.
	///@deprecated
	///@arg {Bool} [_update_parent] Legacy argument retained for compatibility
	///@return {Struct} This element
	static updateMainUiFlex = function(_update_parent = false) {
		return self.requestFlexLayout();
	}

	/// @pass true
	///@desc Calculate all sizes and positions of elements
	///@ignore
	/// @pass false
	static _calculateLayout = function() {
		if !is_undefined(self.main_ui) {
			var _ui = self.main_ui;
			var _available_width = is_string(_ui._requested_width) ? display_get_gui_width() : _ui.width;
			var _available_height = is_string(_ui._requested_height) ? display_get_gui_height() : _ui.height;
			flexpanel_calculate_layout(_ui.flex_node, _available_width, _available_height, flexpanel_direction.LTR);
			_ui._layout_revision++;
			return true;
		}
		return false;
	}

	/// @pass true
	///@desc Update position, size and z depth for specified flex node
	///@ignore
	/// @pass false
	static _applyLayoutGeometry = function(_scroll_only = false, _offset_x = undefined, _offset_y = 0) {
		if is_undefined(self.flex_node) return;
		if is_undefined(_offset_x) {
			_offset_x = 0;
			var _ancestor = self.parent;
			while !is_undefined(_ancestor) {
				var _ancestor_move = _ancestor._layout_move;
				if !is_undefined(_ancestor_move) && _ancestor_move.revision == self.main_ui._layout_revision {
					_offset_x += _ancestor_move.x;
					_offset_y += _ancestor_move.y;
				}
				if !is_undefined(_ancestor._scroll_owner) {
					var _ancestor_offset = _ancestor._scroll_owner._getLayoutOffset();
					_offset_x += _ancestor_offset.x;
					_offset_y += _ancestor_offset.y;
				}
				_ancestor = _ancestor.parent;
			}
		}
		var _move = self._layout_move;
		if !is_undefined(_move) && _move.revision == self.main_ui._layout_revision {
			_offset_x += _move.x;
			_offset_y += _move.y;
		}
		if !is_undefined(self._scroll_owner) {
			var _offset = self._scroll_owner._getLayoutOffset();
			_offset_x += _offset.x;
			_offset_y += _offset.y;
		}
		var _scroll_owner = self._scroll_owner;
		if !_scroll_only || is_undefined(self._flex_bounds)
			|| (!is_undefined(_scroll_owner) && _scroll_owner._needsScrollBoundsRefresh()) {
			self._flex_bounds = flexpanel_node_layout_get_position(self.flex_node, false);
		}
		var _pos = self._flex_bounds;
		var _left = _pos.left + _offset_x;
		var _top = _pos.top + _offset_y;
		if !_scroll_only && self.visible && self._keep_in_viewport && self._position_type == flexpanel_position_type.absolute
			&& self._viewport_clamp_revision != self.main_ui._layout_revision {
			self._viewport_clamp_revision = self.main_ui._layout_revision;
			self._moveAbsoluteInViewport(_left, _top, _pos.width, _pos.height, _left, _top);
		}
		var _overlay_moved = false;
		if is_method(self._overlay_bounds) {
			_pos = self._overlay_bounds();
			_left = _pos.left;
			_top = _pos.top;
			_overlay_moved = self._updateOverlayLocalPosition(_left, _top);
		}

		// Check position change
		var _position_changed = (self.x != _left || self.y != _top);
		// Check size change
		var _size_changed = (self.width != _pos.width || self.height != _pos.height);

		self.x = _left;
		self.y = _top;
		self.width = _pos.width;
		self.height = _pos.height;
		if self.start_x == -1 {
			self.start_x = self.x;
		}
		if self.start_y == -1 {
			self.start_y = self.y;
		}

		var _was_visible = self._intersects_clip_region;
		self._updateViewRegion();

		if _was_visible || self._intersects_clip_region {
			self._updateScreenGrid();
		}
		if _was_visible != self._intersects_clip_region {
			// A cached ancestor may gain or lose this element during culling.
			self._invalidateAncestorCaches(true);
		}
		if _scroll_only && _overlay_moved {
			self.invalidateCache("overlay moved within parent");
		}

		// On position change
		if _position_changed {
			self._dispatchEvent(LUI_EV_POSITION_UPDATE);
			if _scroll_only {
				if !is_undefined(self.event_listeners[$ LUI_EV_POSITION_UPDATE]) {
					self.invalidateCache("position event");
				} else if !self._is_cache_dirty && (is_undefined(self._cache_bake_clip) || !self._matchCacheBakeClip()) {
					self._is_cache_dirty = true;
					if !is_undefined(self._cache_bake_clip) {
						var _probe = self.main_ui._cache_probe;
						if !is_undefined(_probe) && _probe.window == self {
							_probe.reason = "viewport clip changed";
							_probe.source = instanceof(self);
						}
					}
				}
			} else {
				self.invalidateCache("position updated by Flex");
			}
			self.prev_x = self.x;
			self.prev_y = self.y;
		}

		// On size change
		if _size_changed {
			self._dispatchEvent(LUI_EV_SIZE_UPDATE);
			self.invalidateCache("size changed");
			self.prev_w = self.width;
			self.prev_h = self.height;
		}

		// Update previous view region
		self.prev_view_region.x1 = self._visible_bounds.x1;
		self.prev_view_region.x2 = self._visible_bounds.x2;
		self.prev_view_region.y1 = self._visible_bounds.y1;
		self.prev_view_region.y2 = self._visible_bounds.y2;

		if !self._intersects_clip_region {
			if !_scroll_only {
				self._child_bounds_stale = true;
			}
			for (var i = 0, n = array_length(self.content); i < n; i++) {
				self.content[i]._propagateVisibleRegionState();
			}
			return;
		}

		var _reuse_children = _scroll_only && !self._child_bounds_stale;
		self._child_bounds_stale = false;
		if !is_undefined(_scroll_owner) {
			_scroll_owner._updateScrollChildren(_reuse_children, _offset_x, _offset_y);
		} else {
			self._applyChildLayoutGeometry(_reuse_children, _offset_x, _offset_y);
		}
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _applyChildLayoutGeometry = function(_reuse_children, _offset_x, _offset_y) {
		for (var i = 0, n = array_length(self.content); i < n; i++) {
			self.content[i]._applyLayoutGeometry(_reuse_children, _offset_x, _offset_y);
		}
	}

	/// @pass true
	///@desc Tracks overlay movement relative to its parent for ancestor cache invalidation.
	///@ignore
	/// @pass false
	static _updateOverlayLocalPosition = function(_left, _top) {
		if is_undefined(self.parent) return false;
		var _x = _left - self.parent.x;
		var _y = _top - self.parent.y;
		var _last = self._overlay_local_position;
		if is_undefined(_last) {
			self._overlay_local_position = {x: _x, y: _y};
			return true;
		}
		// GML equality already applies its floating-point comparison epsilon.
		if _x == _last.x && _y == _last.y return false;
		_last.x = _x;
		_last.y = _y;
		return true;
	}

	// Visible regions and screen grid

	/// @pass true
	///@ignore
	/// @pass false
	static _getClipInsets = function() {
		return self._getStyleClipInsets(self.getStyle());
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _getStyleClipInsets = function(_style) {
		if !is_undefined(_style) return _style.render_region_offset;
		return { left: 0, right: 0, top: 0, bottom: 0 };
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _updateViewRegion = function() {

		// Prevent this element from being updated if it has just been added
		if is_undefined(self._flex_bounds) return false;

		self._visible_bounds.x1 = self.x;
		self._visible_bounds.y1 = self.y;
		self._visible_bounds.x2 = self.x + self.width;
		self._visible_bounds.y2 = self.y + self.height;

		var _cr = self._child_clip_bounds;

		// Root
		if self.parent == undefined {
			self._intersects_clip_region = true;
			_cr.x1 = self._visible_bounds.x1; _cr.y1 = self._visible_bounds.y1;
			_cr.x2 = self._visible_bounds.x2; _cr.y2 = self._visible_bounds.y2;
			return;
		}

		// Crop to the region the parent allows for its children
		var _pr = self.parent._child_clip_bounds;
		self._visible_bounds.x1 = max(_pr.x1, self._visible_bounds.x1);
		self._visible_bounds.y1 = max(_pr.y1, self._visible_bounds.y1);
		self._visible_bounds.x2 = min(_pr.x2, self._visible_bounds.x2);
		self._visible_bounds.y2 = min(_pr.y2, self._visible_bounds.y2);

		self._intersects_clip_region = (self._visible_bounds.x2 - self._visible_bounds.x1 > 0)
								 && (self._visible_bounds.y2 - self._visible_bounds.y1 > 0);

		// Region for own children
		if self._clip_children {
			var _o = self._getClipInsets();
			_cr.x1 = max(_pr.x1, self.x + _o.left);
			_cr.y1 = max(_pr.y1, self.y + _o.top);
			_cr.x2 = min(_pr.x2, self.x + self.width - _o.right);
			_cr.y2 = min(_pr.y2, self.y + self.height - _o.bottom);
		} else {
			_cr.x1 = _pr.x1; _cr.y1 = _pr.y1; _cr.x2 = _pr.x2; _cr.y2 = _pr.y2;
		}
	}

	/// @pass true
	///@desc Recursively forces an invisible state onto itself and all descendants
	///@ignore
	/// @pass false
	static _propagateVisibleRegionState = function() {
		if self.is_destroyed || !self._intersects_clip_region return;

		self._intersects_clip_region = false;
		self._invalidateAncestorCaches(true);

		self._updateScreenGrid();

		for (var i = 0, n = array_length(self.content); i < n; i++) {
			self.content[i]._propagateVisibleRegionState();
		}
	}

	/// @pass true
	///@desc Update element in system ui grid
	///@ignore
	/// @pass false
	static _updateScreenGrid = function() {
		if self.is_destroyed || is_undefined(self.main_ui) return;
		var _metrics = self.main_ui._layout_profile_metrics;
		var _measure = !is_undefined(_metrics);
		var _start = _measure ? get_timer() : 0;
		var _same_cells = self._syncScreenGridCells();
		if !_measure return;

		var _elapsed = get_timer() - _start;
		_metrics.screen_grid_us += _elapsed;
		_metrics.screen_grid_calls++;
		if _same_cells {
			_metrics.screen_grid_same_cells++;
			_metrics.screen_grid_same_cells_us += _elapsed;
		}
	}

	/// @pass true
	///@desc Updates grid membership when the clipped bounds cover a different set of cells.
	///@return {Bool} Whether the existing membership was reused.
	///@ignore
	/// @pass false
	static _syncScreenGridCells = function() {
		var _cells = self._screen_grid_cell_ids;
		var _count = array_length(_cells);
		if !self._intersects_clip_region || !self.visible {
			if _count == 0 return true;
			self._deleteFromScreenGrid();
			return false;
		}

		var _grid = self.main_ui._screen_grid;
		var _cols = array_length(_grid);

		// Cells that the element intersects, restricted to the existing grid
		var _x_start = max(0, floor(self._visible_bounds.x1 / LUI_GRID_SIZE));
		var _y_start = max(0, floor(self._visible_bounds.y1 / LUI_GRID_SIZE));
		var _x_end = min(_cols - 1, floor(self._visible_bounds.x2 / LUI_GRID_SIZE));
		var _y_end = floor(self._visible_bounds.y2 / LUI_GRID_SIZE);

		// Each stored column is an ordered run of consecutive rows.
		// Compare its endpoints against the current grid, which may have grown.
		var _matched = 0;
		var _same_cells = true;
		for (var _x = _x_start; _x <= _x_end; ++_x) {
			var _y_last = min(array_length(_grid[_x]) - 1, _y_end);
			if _y_last < _y_start continue;
			var _last_index = _matched + _y_last - _y_start;
			var _column = _x * LUI_GRID_STRIDE;
			if _last_index >= _count || _cells[_matched] != _column + _y_start
				|| _cells[_last_index] != _column + _y_last {
				_same_cells = false;
				break;
			}
			_matched = _last_index + 1;
		}
		if _same_cells && _matched == _count return true;

		if _count > 0 {
			self._deleteFromScreenGrid();
		}
		for (var _x = _x_start; _x <= _x_end; ++_x) {
			var _col = _grid[_x];
			var _y_last = min(array_length(_col) - 1, _y_end);
			for (var _y = _y_start; _y <= _y_last; ++_y) {
				var _cell = _col[_y];
				array_push(_cell, self);
				array_push(self._screen_grid_cell_ids, _x * LUI_GRID_STRIDE + _y);
			}
		}
		return false;
	}

	/// @pass true
	///@desc Delete element from system ui grid
	///@ignore
	/// @pass false
	static _deleteFromScreenGrid = function() {
		if is_undefined(self.main_ui) || !is_array(self.main_ui._screen_grid) {
			self._screen_grid_cell_ids = [];
			return;
		}
		var _grid = self.main_ui._screen_grid;
		for (var i = 0, n = array_length(self._screen_grid_cell_ids); i < n; i++) {
			var _loc = self._screen_grid_cell_ids[i];
			var _cx = _loc div LUI_GRID_STRIDE;
			var _cy = _loc mod LUI_GRID_STRIDE;
			if _cx < array_length(_grid) && _cy < array_length(_grid[_cx]) {
				var _cell = _grid[_cx][_cy];
				var _index = array_get_index(_cell, self);
				if _index != -1 {
					var _last = array_length(_cell) - 1;
					_cell[_index] = _cell[_last];
					array_pop(_cell);
				}
			}
		}
		self._screen_grid_cell_ids = [];
	}

	/// @pass true
	///@desc Delete element from grid and clean up array
	///@ignore
	/// @pass false
	static _cleanupScreenGrid = function() {
		self._deleteFromScreenGrid();
		self._screen_grid_cell_ids = -1;
	}

	// Draw order and transforms

	/// @pass true
	///@desc Compare two depth arrays
	///@ignore
	/// @pass false
	function _compareDepthArrays(a, b) {
		var _len_a = array_length(a);
		var _len_b = array_length(b);
		var _min_len = min(_len_a, _len_b);

		for (var i = 0; i < _min_len; i++) {
			if a[i] > b[i] return 1;
			if a[i] < b[i] return -1;
		}

		if _len_a > _len_b return 1;
		if _len_a < _len_b return -1;
		return 0;
	}

	/// @pass true
	///@desc Recalculates _z_order_path for the element and all its children
	///@ignore
	/// @pass false
	static _recalculateDepthArray = function() {
		self._rebuildDepthArrayRec();
		self.invalidateCache();
		return self;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _rebuildDepthArrayRec = function() {
		if self.parent != undefined {
			self._z_order_path = array_concat(self.parent._z_order_path, [self.z]);
		} else {
			self._z_order_path = [self.z];
		}
		if !is_array(self.content) return;
		for (var i = 0, n = array_length(self.content); i < n; i++) {
			self.content[i]._rebuildDepthArrayRec();
		}
	}

	/// @pass true
	///@desc Children sorted by z (rebuilt only when order changed)
	///@ignore
	/// @pass false
	static _getDrawChildren = function() {
		var _n = array_length(self.content);
		if self._draw_order_dirty || array_length(self._draw_children) != _n {
			var _arr = array_create(_n);
			array_copy(_arr, 0, self.content, 0, _n);
			array_sort(_arr, function(a, b) { return a.z - b.z; });
			self._draw_children = _arr;
			self._draw_order_dirty = false;
		}
		return self._draw_children;
	}

	/// @pass true
	///@desc True if element has non-identity visual transform
	///@ignore
	/// @pass false
	static _hasVisualTransform = function() {
		return self.visual_x != 0 || self.visual_y != 0 || self.visual_angle != 0
			|| self.visual_scale_x != 1 || self.visual_scale_y != 1;
	}

	/// @pass true
	///@desc Builds the visual transformation matrix for rendering relative to pivot
	///@ignore
	/// @pass false
	static _buildVisualMatrix = function() {
		// Absolute pivot point on the screen
		var _abs_pivot_x = self.x + self.width * self.pivot_x;
		var _abs_pivot_y = self.y + self.height * self.pivot_y;

		// Move pivot to origin
		var _m1 = matrix_build(-_abs_pivot_x, -_abs_pivot_y, 0, 0, 0, 0, 1, 1, 1);

		// Apply scale and rotation at origin
		var _m2 = matrix_build(0, 0, 0, 0, 0, self.visual_angle, self.visual_scale_x, self.visual_scale_y, 1);

		// Move back to pivot + visual offset
		var _m3 = matrix_build(_abs_pivot_x + self.visual_x, _abs_pivot_y + self.visual_y, 0, 0, 0, 0, 1, 1, 1);

		// FIXED: Reversed order for GameMaker's row-vector convention
		// Application order: _m1 (to origin) -> _m2 (scale/rotate) -> _m3 (back)
		return matrix_multiply(matrix_multiply(_m1, _m2), _m3);
	}

	// Cache invalidation

	/// @pass true
	///@desc Allows a surface cache to follow unchanged content through position-only moves.
	///@ignore
	/// @pass false
	static _enableCacheTranslation = function() {
		if !is_undefined(self._cache_bake_clip) return self;
		self._cache_bake_clip = {x1: 0, y1: 0, x2: 0, y2: 0};
		return self.invalidateCache();
	}

	/// @pass true
	///@desc Compares the parent's clip in surface coordinates or records it after a bake.
	///@ignore
	/// @pass false
	static _matchCacheBakeClip = function(_record = false) {
		if is_undefined(self.parent) return true;
		var _clip = self.parent._child_clip_bounds;
		var _pad = self.cache_padding;
		var _left = self.x - _pad;
		var _top = self.y - _pad;
		var _width = ceil(self.width + _pad * 2);
		var _height = ceil(self.height + _pad * 2);
		var _x1 = clamp(_clip.x1 - _left, 0, _width);
		var _y1 = clamp(_clip.y1 - _top, 0, _height);
		var _x2 = clamp(_clip.x2 - _left, 0, _width);
		var _y2 = clamp(_clip.y2 - _top, 0, _height);
		var _baked = self._cache_bake_clip;
		if _record {
			_baked.x1 = _x1;
			_baked.y1 = _y1;
			_baked.x2 = _x2;
			_baked.y2 = _y2;
			return true;
		}
		return _baked.x1 == _x1 && _baked.y1 == _y1 && _baked.x2 == _x2 && _baked.y2 == _y2;
	}

	/// @pass true
	///@desc Marks ancestor caches for redraw when this element's appearance or visibility changes.
	///@ignore
	/// @pass false
	static _invalidateAncestorCaches = function(_visibility_change = false) {
		if is_undefined(self.main_ui) return self;
		var _probe = self.main_ui._cache_probe;
		var _trace = !is_undefined(_probe) && !_probe.window._is_cache_dirty;
		var _metrics = _visibility_change ? self.main_ui._layout_profile_metrics : undefined;
		var _measure = !is_undefined(_metrics);
		var _start = _measure ? get_timer() : 0;
		var _n = self.parent;
		while (!is_undefined(_n)) {
			_n._is_cache_dirty = true;
			_n = _n.parent;
		}
		if _measure {
			_metrics.visibility_cache_us += get_timer() - _start;
			_metrics.visibility_cache_calls++;
		}
		if _trace && _probe.window._is_cache_dirty {
			_probe.reason = _visibility_change ? "visibility changed" : "descendant cache or transform changed";
			_probe.source = instanceof(self);
		}
		return self;
	}

	/// @pass true
	///@ignore
	/// @pass false
	static _freeCache = function() {
		if surface_exists(self._cached_surface) {
			surface_free(self._cached_surface);
		}
		self._cached_surface = -1;
		self._is_cache_dirty = true;
	}

	// TEXT DRAWING

	/// @pass true
	///@desc Draw text fit to width (the truncated string is memoized)
	///@ignore
	/// @pass false
	static _drawTruncatedText = function(_x, _y, _string, _width = infinity, _bounds = undefined) {
		var _font = draw_get_font();
		if self._tc_string != _string || self._tc_width != _width || self._tc_font != _font {
			self._tc_result = self._truncateTextToFitWidth(_string, _width);
			self._tc_string = _string;
			self._tc_width = _width;
			self._tc_font = _font;
		}
		_luiDrawContentText(_x, _y, self._tc_result, _bounds);
	}

	/// @pass true
	///@desc Returns text fit to width
	///@return {string}
	///@ignore
	/// @pass false
	static _truncateTextToFitWidth = function(_string, _width = infinity) {
		// Calculate initial text width
		var _str_to_draw = _string;
		var _str_width = string_width(_str_to_draw);

		// Check if the text needs to be truncated
		if _str_width > _width {
			// Calculate the width of "..." once, to use in our calculations
			var _ellipsis = "...";
			var _ellipsis_width = string_width(_ellipsis);
			if _ellipsis_width > _width return "";

			// Calculate the width available for the main part of the string
			var _available_width = _width - _ellipsis_width;

			// Initialize binary search bounds
			var _low = 1;
			var _high = string_length(_string);
			var _mid;

			// Perform binary search to find the cutoff point
			while (_low < _high) {
				_mid = floor((_low + _high) / 2);
				_str_to_draw = string_copy(_string, 1, _mid);
				_str_width = string_width(_str_to_draw);

				if _str_width < _available_width {
					_low = _mid + 1;
				} else {
					_high = _mid;
				}
			}

			// The final string should be within the bounds
			_str_to_draw = string_copy(_string, 1, _high - 1) + _ellipsis;
		}

		// Return the final text
		return _str_to_draw;
	}
}
