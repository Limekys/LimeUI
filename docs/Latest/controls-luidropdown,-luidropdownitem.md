# LuiDropdown, LuiDropdownItem

## `LuiDropdown([_params])` (constructor)

<div class="tome-function">

A pop-up menu of action buttons whose label stays the same after activation.  Inherits from [LuiPopupList](controls-popup-list-api).
 
  Available parameters:
 
  - text
  - color
  - placeholder
  - popup_max_height (default: 512 GUI pixels)
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Dropdown parameters |


</div>

## `LuiDropdownItem([_params])` (constructor)

<div class="tome-function">

An action button for LuiDropdown. Register its action with addEvent(LUI_EV_CLICK, callback).  Inherits from [LuiPopupListItem](controls-popup-list-api).
 
  Available parameters:
 
  - text
  - color
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Item parameters |


</div>
