# LuiBase

The basic constructor of all elements, which contains all the basic functions and logic of each element.  
**Available parameters:**  
x - x position for element (left position of flex node)  
y - y position for element (top position of flex node)  
r - right position for element (right position of flex node)  
b - bottom position for element (bottom position of flex node)  
width or w - width of element  
height or h - height of element  
min_width - minimum width of element  
min_height - minimum height of element  
name - unique name_id for element  

## Methods

### `getLayoutBounds(_relative = false)`

Returns the bounds from the last Flex layout with `left`, `top`, `width` and `height`. The default coordinates are in GUI space. Pass `true` for coordinates relative to the Flex parent.

### `getWidth()` and `getHeight()`

Return the calculated width and height in GUI units. These methods and `getLayoutBounds()` read the last layout result. After a setter, the new bounds become available once LimeUI recalculates layout. The bounds exclude visual transforms and are zero before the first layout or after destruction.

### `addEvent`
Add a callback for a specific event
Check "LuiEvents" script for available events

**Returns:**  
- `{struct} The element itself for chaining`  

### `removeEvent`
Pass the same callback reference used in `addEvent()`. The method removes every matching registration for the specified event.

**Returns:**  
- `{struct} The element itself for chaining`  

### `get`
Get value of this element

**Returns:**  
- `{any} Value depends on element`  

### `getData`
Get data struct or specified value from it


### `getStyle`
Get style


### `getFirst`
Get first element in content array


### `getLast`
Get last element in content array


### `set`
Set value

**Parameters:**  
- `{any} _value`  


### `setData`
Set data


### `setName`
Set element unique identificator name (Used for get element from main ui container via getElement())


### `setPositionType`
Set flexpanel(element) position type (default is flexpanel_position_type.relative)

**Parameters:**  
- `{constant.flexpanel_position_type} [_type]`  


### `setPositionAbsolute`
Shortcut method to make element position type absolute (eq. setPositionType(flexpanel_position_type.absolute))


### `setPosX`
Set flexpanel(element) X position

**Parameters:**  
- `{real} [_x] left = X`  


### `setPosY`
Set flexpanel(element) Y position

**Parameters:**  
- `{real} [_y] top = Y`  


### `setPosR`
Set flexpanel(element) right position

**Parameters:**  
- `{real} [_r] right`  


### `setPosB`
Set flexpanel(element) bottom position

**Parameters:**  
- `{real} [_b] bottom`  


### `setPosition`
Set flexpanel(element) position

**Parameters:**  
- `{real} [_x] left = X`  
- `{real} [_y] top = Y`  
- `{real} [_r] right`  
- `{real} [_b] bottom`  


### `setWidth`
Set flexpanel(element) width

**Parameters:**  
- `{real} [_width]`  


### `setHeight`
Set flexpanel(element) height

**Parameters:**  
- `{real} [_height]`  


### `setSize`
Set flexpanel(element) size

**Parameters:**  
- `{real} [_width]`  
- `{real} [_height]`  


### `setFullSize`



### `setMinWidth`
Set flexpanel(element) min width

**Parameters:**  
- `{real} [_min_width]`  


### `setMaxWidth`
Set flexpanel(element) max width

**Parameters:**  
- `{real} [_max_width]`  


### `setMinHeight`
Set flexpanel(element) min height

**Parameters:**  
- `{real} [_min_height]`  


### `setMaxHeight`
Set flexpanel(element) max height

**Parameters:**  
- `{real} [_max_height]`  


### `setMinMaxSize`
Set flexpanel(element) min/max sizes

**Parameters:**  
- `{real} [_min_width]`  
- `{real} [_max_width]`  
- `{real} [_min_height]`  
- `{real} [_max_height]`  


### `setMargin`
Sets the external spacing of the element, including composite widgets. Alignment methods can reserve an automatic margin on the aligned edges.

**Parameters:**  
- `{Real|Array<Real>} _margin` Accepts one value or `[top, right, bottom, left]`.


### `setPadding`
Insets content from the layout border. Composite widgets route padding to their content container. Built-in text in buttons, inputs, text elements, and popup triggers is drawn inside the available content area. A tab's padding applies to the page.

**Parameters:**  
- `{Real|Array<Real>} _padding` Accepts one value or `[top, right, bottom, left]`. For example, `setPadding([0, 16, 0, 16])` adds space on the sides.


### `setGap`
Sets the spacing between children in the content layout. The padding around those children is configured separately. Use the tab group's `setTabIndent()` to space the tab headers.

**Parameters:**  
- `{real} _gap`  


### `setBorder`
Reserves layout space for the element's outer border. Theme sprites determine the visual frame. Scrollbar space is calculated independently.

**Parameters:**  
- `{Real|Array<Real>} _border` Accepts one value or `[top, right, bottom, left]`. The same formats work in theme setters and class rules.


### `setFlexDirection`
Set flexpanel direction (Default: flexpanel_flex_direction.column)

**Parameters:**  
- `{constant.flexpanel_flex_direction} [_direction]`  


### `setFlexWrap`
Set flexpanel wrap type (Default: flexpanel_wrap.no_wrap)

**Parameters:**  
- `{constant.flexpanel_wrap} [_wrap]`  


### `setFlexGrow`
Set flexpanel grow (Default: 1)

**Parameters:**  
- `{real} [_grow]`  


### `setFlexShrink`
Set flexpanel shrink type (Default: 1)

**Parameters:**  
- `{real} [_shrink]`  


### `setFlexJustifyContent`
Set flexpanel justify content (Default: flexpanel_justify.start)
Aligns items along the main axis, controlling horizontal spacing

**Parameters:**  
- `{constant.flexpanel_justify} [_flex_justify]`  


### `setFlexAlignItems`
Set flexpanel align items (Default: flexpanel_align.stretch)
Aligns items along the cross axis, affecting vertical alignment

**Parameters:**  
- `{constant.flexpanel_align} [_flex_align]`  


### `setFlexAlignContent`
Set flexpanel align content (Default: flexpanel_justify.start)
Defines the spacing between flex lines when wrapping occurs.

**Parameters:**  
- `{constant.flexpanel_justify} [_flex_justify]`  


### `setFlexAlignSelf`
Set flexpanel align self (Default: flexpanel_align.auto)
Overrides the container's alignment for this item on the cross axis

**Parameters:**  
- `{constant.flexpanel_align} [_flex_align]`  


### `setFlexDisplay`
Set flexpanel display(flex) or not(none) (Default: flexpanel_display.flex)

**Parameters:**  
- `{constant.flexpanel_display} [_flex_display]`  


### `setContainer`
Sets the inner container that receives user content. For example, a tab routes content to its page.


### `setFocus`
setFocus


### `setTooltip`
Set popup text to element when mouse on it


### `bindVariable`
Binds the object/struct variable to the element value


### `setStyle`
Set style


### `setStyleChilds`
Set style for child elements


### `setNeedToUpdateContent`
Set flag to update content


### `setVisible`
Set element visibility (only visibility not flex display)


### `allowVisibilityChanges`
Enable or disable visibility switching by function setVisible()


### `setRenderRegionOffset`
Set offset region for render content

**Parameters:**  
- `{struct, array} _region struct{left, right, top, bottom} or array [left, right, top, bottom]`  


### `setMouseIgnore`
Enables/Disables mouse ignore mode


### `setMouseIgnoreAll`
Enables/Disables mouse ignore mode for this and all nested elements


### `setDepth`
Sets a new depth value for the element and recalculates _z_order_path for itself and its children


### `bringToFront`
Brings the element to the front by setting a new maximum z value


### `flexUpdateAll`
Update position, size and z depth of all elements with depth reset


### `update`
This function updates all nested elements

**Parameters:**  
- `{Any} elements`  


### `render`
This function draws all nested elements


### `centerContent`
Centers the content. Calls setFlexJustifyContent and setFlexAlignItems with centering


### `removeFocus`
Remove focus from element


### `activate`
Activate an element


### `deactivate`
Deactivate an element


### `invalidateCache`
Mark this element's cache and its ancestor caches for redraw.


### `requestFlexLayout`
Request a Flex layout pass for the UI.


### `isMouseHovered`
Returns true if the mouse is hovered over this element


### `isPointerInsideBounds`
Test the pointer against this visible element's own bounds.


### `isPointerInsideClippedBounds`
Test the pointer against this element and all its clipping ancestors.


### `isInsideParents`
Returns true if the specified rectangle is within the parent and its parents at the same time


### `isMouseHoveredChilds`
Returns true if the mouse is hovered over the descendants of this element


### `hide`
Set visible to false and flex display to none


### `show`
Set visible to true and flex display to flex


### `destroyContent`
Destroys all nested elements


