# LuiTabs, LuiTab

## `LuiTabs([_params])` (constructor)

<div class="tome-function">

Panel with tabs  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - tab_height
  - tab_indent
  - scroll_x
  - scroll_y
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `getContainer()` → **{Struct}**

<div class="tome-function">

Returns the container that holds the tab pages. 

Returns:  The element that receives user content

</div>

### `setTabHeight(_tab_height)` → **{Struct}**

<div class="tome-function">

Set tabs height 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tab_height | {real} |  |


Returns:  This element

</div>

### `setTabIndent(_tab_indent)` → **{Struct}**

<div class="tome-function">

Set tabs indent 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tab_indent | {real} |  |


Returns:  This element

</div>

### `addTab(_tab)` → **{Struct}**

<div class="tome-function">

Appends a tab to this group. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tab | {Struct} | LuiTab instance |


Returns:  This tab group

</div>

### `addTabs(_tabs)` → **{Struct}**

<div class="tome-function">

Appends one or more tabs. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tabs | {Struct<span class="tome-type-separator"> *or* </span>Array} | Tab or array of tabs |


Returns:  This tab group

</div>

### `getTab(_name)` → **{Struct<span class="tome-type-separator"> *or* </span>Undefined}**

<div class="tome-function">

Finds a tab by its element name. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _name | {String} | Tab name |


Returns:  Matching tab, or undefined if absent

</div>

### `switchTab(_new_tab)` → **{undefined}**

<div class="tome-function">

Switches to a tab belonging to this group. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _new_tab | {String<span class="tome-type-separator"> *or* </span>Struct} | Tab name or LuiTab instance |


</div>

### `deactivateAllTabs()` → **{undefined}**

<div class="tome-function">

Deactivates every tab in this group. 

</div>

!> **This method is deprecated**: 

### `tabDeactivateAll()` → **{undefined}**

<div class="tome-function">

Use deactivateAllTabs() to clear the active tab. 

</div>

### `removeTab(index)` → **{Struct}**

<div class="tome-function">

Removes and destroys a tab and its contents. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| index | {Real<span class="tome-type-separator"> *or* </span>String<span class="tome-type-separator"> *or* </span>Struct} | Zero-based index, name, or tab instance |


Returns:  This tab group

</div>

</div>

## `LuiTab([_params])` (constructor)

<div class="tome-function">

Tab, used for LuiTabs.  Inherits from [LuiButton](controls-luibutton).
 
  Available parameters:
 
  - text
  - color
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `getContainer()` → **{Struct}**

<div class="tome-function">

Change getContainer function for compatibility with setFlex... functions 

Returns:  The element that receives user content

</div>

### `setActiveState(_is_active)` → **{undefined}**

<div class="tome-function">

Set active state of tab 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _is_active | {bool} |  |


</div>

### `tabActivate()` → **{undefined}**

<div class="tome-function">

Activate current tab 

</div>

### `tabDeactivate()` → **{undefined}**

<div class="tome-function">

Deactivate current tab 

</div>

</div>
