# LuiBase

## `LuiBase([_params])` (constructor)

<div class="tome-function">

The basic constructor of all elements, which contains all the basic functions and logic of each element. 
  Available parameters:
 
  - x - x position for element (left position of flex node)
  - y - y position for element (top position of flex node)
  - r - right position for element (right position of flex node)
  - b - bottom position for element (bottom position of flex node)
  - width - width of element
  - w - alias for width
  - height - height of element
  - h - alias for height
  - min_width - minimum width of element
  - min_height - minimum height of element
  - max_width - maximum width of element
  - max_height - maximum height of element
  - name - unique name_id for element
 Calls every step Pre draw method call before draw method (for surfaces for example) Draw method for element 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `get()` → **{any}**

<div class="tome-function">

Get value of this element 

Returns:  Value depends on element

</div>

### `set(_value)` → **{Struct}**

<div class="tome-function">

Set value 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _value | {any} |  |


Returns:  This element

</div>

### `getData([_key])` → **{Any}**

<div class="tome-function">

Get data struct or specified value from it 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_key] | {string} | variable name |


Returns:  The data struct when no key is given, or the value stored under the requested key

</div>

### `setData(_key, [_value])` → **{Struct}**

<div class="tome-function">

Sets one data field or merges all fields from a struct. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _key | {String<span class="tome-type-separator"> *or* </span>Struct} | Field name or struct of fields |
| [_value] | {Any} | Value when a field name is supplied |


Returns:  This element

</div>

### `addTag(_tag)` → **{Struct}**

<div class="tome-function">

Adds a case-sensitive tag. Built-in tags use the lowercase concrete widget class without the Lui prefix. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tag | {String} | Tag to add |


Returns:  This element

</div>

### `removeTag(_tag)` → **{Struct}**

<div class="tome-function">

Removes a tag from this element. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tag | {String} | Tag to remove |


Returns:  This element

</div>

### `setName(_string)` → **{Struct}**

<div class="tome-function">

Set element unique identificator name (Used for get element from main ui container via getElement()) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _string |  |  |


Returns:  This element

</div>

### `bindVariable(_source, _variable)` → **{Struct}**

<div class="tome-function">

Binds the object/struct variable to the element value 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _source |  |  |
| _variable |  |  |


Returns:  This element

</div>

### `getContainer()` → **{Struct}**

<div class="tome-function">

Get container element 

Returns:  The element that receives user content

</div>

### `setContainer(_container)` → **{Struct}**

<div class="tome-function">

Sets the inner container that receives user content. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _container |  |  |


Returns:  This element

</div>

### `getContent()` → **{Array}**

<div class="tome-function">

Get content array 

Returns:  The children of the content container

</div>

### `getFirst()` → **{Struct}**

<div class="tome-function">

Returns the first user content element. 

Returns:  The first child, if present

</div>

### `getLast()` → **{Struct}**

<div class="tome-function">

Returns the last user content element. 

Returns:  The last child, if present

</div>

### `addContent(elements)` → **{Struct}**

<div class="tome-function">

Adds one or more children to this element's content container. 	 Append an array of Flex weights as the last item to assign one weight per child in order.
 	 For example, `row.addContent([first, second, [0.3, 0.7]])` adds two children with weights 0.3 and 0.7.
 	 Final sizes also depend on available space and the children's size constraints.
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| elements | {Struct<span class="tome-type-separator"> *or* </span>Array} | One LimeUI element or an array of elements with optional trailing Flex weights |


Returns:  This element

</div>

### `addContentDirect(elements)` → **{Struct}**

<div class="tome-function">

Adds content directly to this element, bypassing its redirected content container. 	 Supports the same optional trailing array of Flex weights as addContent().
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| elements | {Struct<span class="tome-type-separator"> *or* </span>Array} | One LimeUI element or an array of elements with optional trailing Flex weights |


Returns:  This element

</div>

!> **This method is deprecated**: 

### `addContentOriginal(elements)` → **{Struct}**

<div class="tome-function">

Use addContentDirect() to add content directly. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| elements |  |  |


Returns:  This element

</div>

### `destroyContent()` → **{undefined}**

<div class="tome-function">

Destroys all elements from real element container 

</div>

### `requestContentUpdate([_update_parent])` → **{Struct}**

<div class="tome-function">

Requests a content update. Optionally also requests updates on all ancestors. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_update_parent] | {Bool} | Include ancestors |


Returns:  This element

</div>

!> **This method is deprecated**: 

### `setNeedToUpdateContent([_update_parent])` → **{Struct}**

<div class="tome-function">

Compatibility alias for requestContentUpdate(). 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_update_parent] | {Bool} | Include ancestors |


Returns:  This element

</div>

### `getLayoutBounds([_relative])` → **{Struct}**

<div class="tome-function">

Returns the last Flex layout bounds without recalculating layout. 	 Bounds are in GUI coordinates by default and exclude visual transforms.
 	 Coordinates and dimensions are zero before the first layout and after destruction.
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_relative] | {Bool} | Return bounds relative to the Flex parent when true |


Returns:  Calculated bounds with left, top, width and height

</div>

### `getWidth()` → **{Real}**

<div class="tome-function">

Returns the width from the last Flex layout in GUI units. 

Returns:  Calculated width

</div>

### `getHeight()` → **{Real}**

<div class="tome-function">

Returns the height from the last Flex layout in GUI units. 

Returns:  Calculated height

</div>

### `setPositionType([_type])` → **{Struct}**

<div class="tome-function">

Set flexpanel(element) position type (default is flexpanel_position_type.relative) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_type] | {constant.flexpanel_position_type} |  |


Returns:  This element

</div>

### `setPositionAbsolute()` → **{Struct}**

<div class="tome-function">

Shortcut method to make element position type absolute (eq. setPositionType(flexpanel_position_type.absolute)) 

Returns:  This element

</div>

### `setPosX([_x])` → **{Struct}**

<div class="tome-function">

Set flexpanel(element) X position 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_x] | {real} | left = X |


Returns:  This element

</div>

### `setPosY([_y])` → **{Struct}**

<div class="tome-function">

Sets the requested top position. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_y] | {Real} | Top position |


Returns:  This element

</div>

### `setPosR([_r])` → **{Struct}**

<div class="tome-function">

Sets the requested right position. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_r] | {Real} | Right position |


Returns:  This element

</div>

### `setPosB([_b])` → **{Struct}**

<div class="tome-function">

Sets the requested bottom position. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_b] | {Real} | Bottom position |


Returns:  This element

</div>

### `setPosition([_x], [_y], [_r], [_b])` → **{Struct}**

<div class="tome-function">

Sets the requested Flex offsets. Omit an offset to keep its current value. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_x] | {Real} | Left position |
| [_y] | {Real} | Top position |
| [_r] | {Real} | Right position |
| [_b] | {Real} | Bottom position |


Returns:  This element

</div>

### `setKeepInViewport([_enabled])` → **{Struct}**

<div class="tome-function">

Keeps an absolute element within the GUI viewport after layout. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_enabled] | {Bool} | Enable viewport clamping |


Returns:  This element

</div>

### `setWidth([_width])` → **{Struct}**

<div class="tome-function">

Sets width in pixels or as a percentage of the Flex containing block. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_width] | {Real<span class="tome-type-separator"> *or* </span>String} | Pixel size or a string such as "50%" |


Returns:  This element

</div>

### `setHeight([_height])` → **{Struct}**

<div class="tome-function">

Sets height in pixels or as a percentage of the Flex containing block. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_height] | {Real<span class="tome-type-separator"> *or* </span>String} | Pixel size or a string such as "50%" |


Returns:  This element

</div>

### `setSize([_width], [_height])` → **{Struct}**

<div class="tome-function">

Sets the size. Omit either dimension to keep it unchanged. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_width] | {Real<span class="tome-type-separator"> *or* </span>String} | Pixel size or a percentage string |
| [_height] | {Real<span class="tome-type-separator"> *or* </span>String} | Pixel size or a percentage string |


Returns:  This element

</div>

### `setFullSize()` → **{Struct}**

<div class="tome-function">

Sets both dimensions to 100% of the Flex containing block. 

Returns:  This element

</div>

### `setMinWidth([_min_width])` → **{Struct}**

<div class="tome-function">

Set flexpanel(element) min width 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_min_width] | {real} |  |


Returns:  This element

</div>

### `setMaxWidth([_max_width])` → **{Struct}**

<div class="tome-function">

Set flexpanel(element) max width 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_max_width] | {real} |  |


Returns:  This element

</div>

### `setMinHeight([_min_height])` → **{Struct}**

<div class="tome-function">

Set flexpanel(element) min height 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_min_height] | {real} |  |


Returns:  This element

</div>

### `setMaxHeight([_max_height])` → **{Struct}**

<div class="tome-function">

Set flexpanel(element) max height 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_max_height] | {real} |  |


Returns:  This element

</div>

### `setMinMaxSize([_min_width], [_max_width], [_min_height], [_max_height])` → **{Struct}**

<div class="tome-function">

Set flexpanel(element) min/max sizes 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_min_width] | {real} |  |
| [_max_width] | {real} |  |
| [_min_height] | {real} |  |
| [_max_height] | {real} |  |


Returns:  This element

</div>

### `setMargin(_margin)` → **{Struct}**

<div class="tome-function">

Sets the outer margin of this element. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _margin | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform value or [top, right, bottom, left] |


Returns:  This element

</div>

### `setPadding(_padding)` → **{Struct}**

<div class="tome-function">

Sets the inset between the element's layout border and its content. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _padding | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform value or [top, right, bottom, left] |


Returns:  This element

</div>

### `setGap(_gap)` → **{Struct}**

<div class="tome-function">

Sets the space between children in this element's content layout. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _gap | {real} |  |


Returns:  This element

</div>

### `setBorder(_border)` → **{Struct}**

<div class="tome-function">

Reserves space for a layout border. Frame sprites are configured in the theme. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _border | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform value or [top, right, bottom, left] |


Returns:  This element

</div>

### `setFlexDirection([_direction])` → **{Struct}**

<div class="tome-function">

Set flexpanel direction (Default: flexpanel_flex_direction.column) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_direction] | {constant.flexpanel_flex_direction} |  |


Returns:  This element

</div>

### `setFlexWrap([_wrap])` → **{Struct}**

<div class="tome-function">

Set flexpanel wrap type (Default: flexpanel_wrap.no_wrap) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_wrap] | {constant.flexpanel_wrap} |  |


Returns:  This element

</div>

### `setFlexGrow([_grow])` → **{Struct}**

<div class="tome-function">

Set flexpanel grow (Default: 1) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_grow] | {real} |  |


Returns:  This element

</div>

### `setFlexShrink([_shrink])` → **{Struct}**

<div class="tome-function">

Set flexpanel shrink type (Default: 1) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_shrink] | {real} |  |


Returns:  This element

</div>

### `setFlexJustifyContent([_flex_justify])` → **{Struct}**

<div class="tome-function">

Set flexpanel justify content (Default: flexpanel_justify.start) 	Aligns items along the main axis, controlling horizontal spacing
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_flex_justify] | {constant.flexpanel_justify} |  |


Returns:  This element

</div>

### `setFlexAlignItems([_flex_align])` → **{Struct}**

<div class="tome-function">

Set flexpanel align items (Default: flexpanel_align.stretch) 	Aligns items along the cross axis, affecting vertical alignment
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_flex_align] | {constant.flexpanel_align} |  |


Returns:  This element

</div>

### `setFlexAlignContent([_flex_justify])` → **{Struct}**

<div class="tome-function">

Set flexpanel align content (Default: flexpanel_justify.start) 	Defines the spacing between flex lines when wrapping occurs.
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_flex_justify] | {constant.flexpanel_justify} |  |


Returns:  This element

</div>

### `setFlexAlignSelf([_flex_align])` → **{Struct}**

<div class="tome-function">

Set flexpanel align self (Default: flexpanel_align.auto) 	Overrides the container's alignment for this item on the cross axis
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_flex_align] | {constant.flexpanel_align} |  |


Returns:  This element

</div>

### `alignCenter()` → **{Struct}**

<div class="tome-function">

Centers this element in the free space available on both axes in its Flex parent. 

Returns:  This element

</div>

### `alignLeft()` → **{Struct}**

<div class="tome-function">

Aligns this element to the left in its Flex parent. 

Returns:  This element

</div>

### `alignRight()` → **{Struct}**

<div class="tome-function">

Aligns this element to the right in its Flex parent. 

Returns:  This element

</div>

### `alignTop()` → **{Struct}**

<div class="tome-function">

Aligns this element to the top in its Flex parent. 

Returns:  This element

</div>

### `alignBottom()` → **{Struct}**

<div class="tome-function">

Aligns this element to the bottom in its Flex parent. 

Returns:  This element

</div>

### `setFlexDisplay([_flex_display])` → **{Struct}**

<div class="tome-function">

Set flexpanel display(flex) or not(none) (Default: flexpanel_display.flex) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_flex_display] | {constant.flexpanel_display} |  |


Returns:  This element

</div>

### `centerContent()` → **{Struct}**

<div class="tome-function">

Centers the content. Calls setFlexJustifyContent and setFlexAlignItems with centering 

Returns:  This element

</div>

### `getStyle()` → **{Struct.LuiStyle}**

<div class="tome-function">

Returns the effective style (inherited style + class rules + local overrides). 	 The result is cached and rebuilt only when the style is marked dirty.
 

Returns:  The effective style

</div>

### `getMainStyle()` → **{Struct.LuiStyle<span class="tome-type-separator"> *or* </span>Undefined}**

<div class="tome-function">

Returns the inheritable style without local overrides 

Returns:  The inherited style source, if assigned

</div>

### `setStyle(_style)` → **{Struct}**

<div class="tome-function">

Sets the style for this element and its subtree. 	 - Plain struct (e.g. { padding: 8 }) is merged as overrides on top of the inherited style.
 	   The overrides are persistent and survive parent theme changes.
 	   Pass undefined as a value to remove a single override, e.g. { padding: undefined }.
 	 - LuiStyle instance replaces the style completely (fully autonomous style).
 	 - undefined resets the own style back to parent inheritance.
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_style] | {Struct<span class="tome-type-separator"> *or* </span>LuiStyle} | Style data or a LuiStyle instance |


Returns:  This element

</div>

### `setLocalStyle(_local_style)` → **{Struct}**

<div class="tome-function">

Merges local style overrides for this element only (not inherited by children). 	 Accepts a full style definition or a partial struct, e.g. { padding: 16 }.
 	 Pass undefined to clear all local overrides.
 	 Pass undefined as a value to remove a single override, e.g. { padding: undefined }.
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_local_style] | {Struct} | Local overrides struct or undefined to clear all |


Returns:  This element

</div>

### `invalidateStyle()` → **{Struct}**

<div class="tome-function">

Invalidates the cached effective style and re-applies styles in this subtree. 	 Call this after mutating a shared style object in place.
 

Returns:  This element

</div>

### `setVisible(_visible)` → **{Struct}**

<div class="tome-function">

Set element visibility (only visibility not flex display) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _visible |  |  |


Returns:  This element

</div>

### `show()` → **{Struct}**

<div class="tome-function">

Set visible to true and flex display to flex 

Returns:  This element

</div>

### `hide()` → **{Struct}**

<div class="tome-function">

Set visible to false and flex display to none 

Returns:  This element

</div>

### `allowVisibilityChanges([_allow])` → **{Struct}**

<div class="tome-function">

Enable or disable visibility switching by function setVisible() 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_allow] |  |  |


Returns:  This element

</div>

!> **This method is deprecated**: 

### `setVisibilitySwitching(_allow)` → **{Struct}**

<div class="tome-function">

Use allowVisibilityChanges() to control whether visibility can change. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _allow |  |  |


Returns:  This element

</div>

### `activate()` → **{Struct}**

<div class="tome-function">

Activate an element 

Returns:  This element

</div>

### `deactivate()` → **{Struct}**

<div class="tome-function">

Deactivate an element 

Returns:  This element

</div>

### `setFocus()` → **{Struct}**

<div class="tome-function">

setFocus 

Returns:  This element

</div>

### `removeFocus()` → **{Struct}**

<div class="tome-function">

Remove focus from element 

Returns:  This element

</div>

### `setKeyboardFocusable([_focusable])` → **{Struct}**

<div class="tome-function">

Overrides automatic keyboard focus detection. Pass undefined to restore automatic detection. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_focusable] | {Bool<span class="tome-type-separator"> *or* </span>Undefined} | Whether arrow navigation can focus this element |


Returns:  This element

</div>

### `setShortcut([_key])` → **{Struct}**

<div class="tome-function">

Binds a key to this element's click action. Omit the key to clear the binding. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_key] | {Real<span class="tome-type-separator"> *or* </span>Undefined} | GameMaker keyboard key code |


Returns:  This element

</div>

### `setMouseIgnore([_ignore])` → **{Struct}**

<div class="tome-function">

Enables/Disables mouse ignore mode 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_ignore] |  |  |


Returns:  This element

</div>

### `setMouseIgnoreAll([_ignore])` → **{Struct}**

<div class="tome-function">

Enables/Disables mouse ignore mode for this and all nested elements 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_ignore] |  |  |


Returns:  This element

</div>

### `isMouseHovered()` → **{Bool}**

<div class="tome-function">

Returns true if the mouse is hovered over this element 

Returns:  Whether the element is the current hover target

</div>

### `isPointerInsideBounds()` → **{Bool}**

<div class="tome-function">

Tests the pointer against this visible element's own bounds. 

Returns:  Whether the pointer is inside the element bounds

</div>

### `isPointerInsideClippedBounds()` → **{Bool}**

<div class="tome-function">

Tests this element and all its clipping ancestors against the pointer. 

Returns:  Whether the pointer is inside the visible, clipped bounds

</div>

!> **This method is deprecated**: 

### `isMouseHoveredChilds()` → **{Bool}**

<div class="tome-function">

Returns whether this element or one of its descendants is hovered. 

Returns:  Whether the element or a descendant is hovered

</div>

!> **This method is deprecated**: 

### `isMouseHoveredExc()` → **{Bool}**

<div class="tome-function">

Use isPointerInsideBounds() to test this element's bounds. 

Returns:  Whether the pointer is inside this element

</div>

!> **This method is deprecated**: 

### `isMouseHoveredParents()` → **{Bool}**

<div class="tome-function">

Use isPointerInsideClippedBounds() to include clipping ancestors. 

Returns:  Whether the pointer is inside the clipped bounds

</div>

### `setTooltip(_string)` → **{Struct}**

<div class="tome-function">

Set popup text to element when mouse on it 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _string |  |  |


Returns:  This element

</div>

### `setDepth(_new_z)` → **{Struct}**

<div class="tome-function">

Sets a new depth value for the element and recalculates _z_order_path for itself and its children 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _new_z |  |  |


Returns:  This element

</div>

### `bringToFront()` → **{Struct}**

<div class="tome-function">

Brings the element to the front by setting a new maximum z value 

Returns:  This element

</div>

!> **This method is deprecated**: 

### `setRenderRegionOffset([_region], right : 0, top : 0, bottom : 0})` → **{undefined}**

<div class="tome-function">

Sets this element's clip insets through a local style override. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_region] | {struct, array} | struct{left, right, top, bottom} or array [left, right, top, bottom] |
| right:0 |  |  |
| top:0 |  |  |
| bottom:0} |  |  |


</div>

### `setMaterial(_material)` → **{Struct}**

<div class="tome-function">

Set material (see luiMaterial) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _material | {Struct} |  |


Returns:  This element

</div>

### `setCacheAsSurface(_enable)` → **{Struct}**

<div class="tome-function">

Enables or disables surface caching (flattens children into a single texture) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _enable | {bool} |  |


Returns:  This element

</div>

### `setCachePadding(_padding)` → **{Struct}**

<div class="tome-function">

Extra pixels around the element inside cached surface (for shadows, glow, overflowing children) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _padding | {real} |  |


Returns:  This element

</div>

### `invalidateCache([_reason])` → **{Struct}**

<div class="tome-function">

Marks this element's cache and its ancestor caches for redraw. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_reason] | {String} | Optional reason for cache diagnostics. |


Returns:  This element

</div>

!> **This method is deprecated**: 

### `updateMainUiSurface()` → **{Struct}**

<div class="tome-function">

Use invalidateCache() after changing rendered content. 

Returns:  This element

</div>

### `addEvent(_eventType, _callback)` → **{struct}**

<div class="tome-function">

Add a callback for a specific event 	 Check "LuiEvents" script for available events
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _eventType | {string} | The event type (constants of string e.g., LUI_EV_CREATE, LUI_EV_CLICK) |
| _callback | {function} | The callback function to execute |


Returns:  The element itself for chaining

</div>

### `removeEvent(_eventType, _callback)` → **{struct}**

<div class="tome-function">

Removes every listener registered for this event with the same callback reference. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _eventType | {string} | The event type |
| _callback | {function} | The same callback reference passed to addEvent() |


Returns:  The element itself for chaining

</div>

### `update()` → **{Bool}**

<div class="tome-function">

This function updates all nested elements 

Returns:  False in the base implementation

</div>

### `destroy()` → **{undefined}**

<div class="tome-function">

Destroys self and all nested elements 

</div>

### `requestFlexLayout()` → **{Struct}**

<div class="tome-function">

Requests a Flex layout pass for the UI. 

Returns:  This element

</div>

!> **This method is deprecated**: 

### `updateMainUiFlex([_update_parent])` → **{Struct}**

<div class="tome-function">

Use requestFlexLayout() to request a layout pass. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_update_parent] | {Bool} | Legacy argument retained for compatibility |


Returns:  This element

</div>

</div>
