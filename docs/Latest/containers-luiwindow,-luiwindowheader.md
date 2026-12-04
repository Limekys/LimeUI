# LuiWindow, LuiWindowHeader

## `LuiWindow([_params])` (constructor)

<div class="tome-function">

A draggable window with a header, similar to Windows windows  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - title
  - show_controls
  - control_button_size (default: 32 GUI pixels)
  - allow_resize
  - scroll_x
  - scroll_y
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `setCacheAsSurface(_enable)` → **{Struct}**

<div class="tome-function">

Enables or disables persistent caching of this window. A position-only move can reuse the surface. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _enable | {Bool} | Enable a surface cache for this window |


Returns:  This element

</div>

### `setAllowResize(_allow)` → **{Struct}**

<div class="tome-function">

Enables or disables resizing with the bottom-right handle. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _allow | {Bool} | Allow pointer resizing |


Returns:  This element

</div>

### `setTitle(_title)` → **{Struct}**

<div class="tome-function">

Set window title 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _title | {string} |  |


Returns:  This element

</div>

### `showControls(_show)` → **{Struct}**

<div class="tome-function">

Show controls buttons or not 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _show | {bool} |  |


Returns:  This element

</div>

### `getContainer()` → **{Struct}**

<div class="tome-function">

Change getContainer function for compatibility with setFlex... functions 

Returns:  The element that receives user content

</div>

### `toggleWindow()` → **{undefined}**

<div class="tome-function">

Toggle window show or hide 

</div>

### `closeWindow()` → **{undefined}**

<div class="tome-function">

Destroy window 

</div>

</div>

## `LuiWindowHeader([_params])` (constructor)

<div class="tome-function">

Header for LuiWindow, handles dragging and contains title/buttons  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - title
  - show_controls
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


</div>
