# LuiMain

## `LuiMain([_params])` (constructor)

<div class="tome-function">

Main UI container which would control and render your UI.  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - width - Initial width in pixels or as a percentage of the GUI width. Defaults to the GUI width.
  - w - Alias for width.
  - height - Initial height in pixels or as a percentage of the GUI height. Defaults to the GUI height.
  - h - Alias for height.
  - auto_fit_gui - Follow the GUI dimensions on update. Defaults to true when no initial dimensions are specified.
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Root UI parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `bindShortcut(_key, _callback)` → **{Struct}**

<div class="tome-function">

Registers or replaces a global shortcut for a key press. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _key | {Real} | GameMaker keyboard key code |
| _callback | {Function} | Callback receiving this LuiMain instance |


Returns:  This LuiMain instance

</div>

### `unbindShortcut(_key)` → **{Struct}**

<div class="tome-function">

Removes the shortcut registered for a key. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _key | {Real} | GameMaker keyboard key code |


Returns:  This LuiMain instance

</div>

### `getElement(_name, [_warn])` → **{Struct<span class="tome-type-separator"> *or* </span>Real}**

<div class="tome-function">

Get element by name 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _name | {String} | Element name |
| [_warn] | {Bool} | Log a warning when the name is absent |


Returns:  Element or -1 when absent

</div>

### `getElementsByTag(_tag)` → **{Array}**

<div class="tome-function">

Returns an independent array of elements with the given case-sensitive tag. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tag | {String} | Element tag |


Returns:  Matching elements in registration order

</div>

### `isInteracting()` → **{bool}**

<div class="tome-function">

Return true if we interacting with UI at the moment with mouse or keyboard 

Returns: 

</div>

### `isInteractingMouse()` → **{bool}**

<div class="tome-function">

Return true if we interacting with UI at the moment with mouse 

Returns: 

</div>

### `isInteractingKeyboard()` → **{bool}**

<div class="tome-function">

Return true if we interacting with UI at the moment with keyboard 

Returns: 

</div>

### `isInputAllowed(_element)` → **{Bool}**

<div class="tome-function">

Returns whether a widget can handle input with the current modal open. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _element | {Struct} | Widget requesting input |


Returns:  Whether the element can receive input

</div>

### `animate(target_element, property, end_value, duration, [easing_func])` → **{Struct.LuiTween}**

<div class="tome-function">

Animates a numeric property on an element. Replaces an existing animation of the same property. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| target_element | {Struct.LuiBase} | Element to animate |
| property | {String} | Name of the property |
| end_value | {Real} | Target value |
| duration | {Real} | Duration in seconds |
| [easing_func] | {Function} | Easing function, defaults to luiEaseOutQuad |


Returns:  The new animation

</div>

### `alert([_params])` → **{Struct}**

<div class="tome-function">

Shows a modal dialog with backdrop blur by default. Set backdrop_blur to 0 to disable it. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Message options: text, content, button_text, width, height, backdrop_blur |


Returns:  The opened LuiMessage

</div>

### `showFocusFrame([_display])` → **{undefined}**

<div class="tome-function">

Controls the focus rectangle. Arrow keys show it and a mouse press hides it. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_display] | {bool} |  |


</div>

!> **This method is deprecated**: 

### `displayFocusedElement(_display)` → **{undefined}**

<div class="tome-function">

Use showFocusFrame() to control the keyboard focus frame. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _display |  |  |


</div>

### `nextDebugMode()` → **{undefined}**

<div class="tome-function">

Cycles the diagnostic overlay through modes 0 (off) to 3 (advanced). 

</div>

### `toggleDebugGrid()` → **{undefined}**

<div class="tome-function">

Toggles the diagnostic grid for this UI. 

</div>

### `fitToGui()` → **{Struct}**

<div class="tome-function">

Sets the root size to the current GUI dimensions. 

Returns:  This LuiMain instance

</div>

### `update([_delta_time], [_metrics])` → **{undefined}**

<div class="tome-function">

Update input, layout and animations. Call once per frame in Step. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_delta_time] | {Real} | Frame delta in seconds, defaults to 1. |
| [_metrics] | {Struct} | Optional output for tree and layout CPU timings in microseconds |


</div>

	 Set measure_layout_details to true to profile visibility invalidation and screen grid updates.


### `render([_metrics])` → **{undefined}**

<div class="tome-function">

Draw the UI. Call from Draw GUI. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_metrics] | {Struct} | Optional CPU timings in microseconds and counts for first bakes, rebakes, and surface recreations |


</div>

	 Set cache_bake_target to an element to count only its bakes.


</div>
