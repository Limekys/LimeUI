# LuiScrollArea, LuiScrollBar, LuiScrollThumb

## `LuiScrollArea([_params])` (constructor)

<div class="tome-function">

A transparent viewport with optional horizontal and vertical scrolling.  Inherits from [LuiBase](foundations-luibase).
  During vertical scrolling, offscreen rows in an ordered list refresh their screen position when they enter the viewport.
  Use getLayoutBounds() to query the current position of an offscreen row.
 
  Available parameters:
 
  - scroll_x
  - scroll_y
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `scrollTo([_offset_x], [_offset_y], [_immediate])` → **{Struct}**

<div class="tome-function">

Scrolls to offsets in GUI pixels. Zero starts at the beginning and negative values advance through the content. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_offset_x] | {Real<span class="tome-type-separator"> *or* </span>Undefined} | Horizontal offset or undefined to keep the current target |
| [_offset_y] | {Real<span class="tome-type-separator"> *or* </span>Undefined} | Vertical offset or undefined to keep the current target |
| [_immediate] | {Bool} | Applies the requested offsets without smoothing |


Returns:  This scroll area

</div>

</div>

## `LuiScrollBar(_params)` (constructor)

<div class="tome-function">

Scroll track with a draggable thumb, attached to a scroll area.  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - area
  - horizontal
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _params | {Struct} | Scroll area and orientation |


</div>

## `LuiScrollThumb([_params])` (constructor)

<div class="tome-function">

Draggable button used as the thumb of a scroll bar.  Inherits from [LuiButton](controls-luibutton).
 
  Available parameters:
 
  - panel
  - horizontal
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


</div>
