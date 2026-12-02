# Popup list API

## `LuiPopupList([_params])` (constructor)

<div class="tome-function">

Shared implementation and public methods inherited by LuiComboBox and LuiDropdown.  Inherits from [LuiButton](controls-luibutton).
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] |  |  |


<div class="tome-methods-header">

**Methods**

</div>

### `setPlaceholder(_placeholder)` → **{Struct}**

<div class="tome-function">

Set placeholder text 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _placeholder | {string} |  |


Returns:  This element

</div>

### `toggle()` → **{Struct}**

<div class="tome-function">

Opens or closes the popup list. 

Returns:  This element

</div>

### `addItem(_item)` → **{Struct}**

<div class="tome-function">

Appends an unattached item to the list. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _item | {Struct} | Popup item instance |


Returns:  This popup list

</div>

### `addItems(_items)` → **{Struct}**

<div class="tome-function">

Appends one or more items to the list. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _items | {Struct<span class="tome-type-separator"> *or* </span>Array} | Item or array of popup item instances |


Returns:  This popup list

</div>

### `getItem(_name)` → **{Struct<span class="tome-type-separator"> *or* </span>Undefined}**

<div class="tome-function">

Finds an item by its element name. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _name | {String} | Element name |


Returns:  Matching item, or undefined if absent

</div>

### `removeItem(index)` → **{Struct}**

<div class="tome-function">

Removes and destroys an item. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| index | {Real<span class="tome-type-separator"> *or* </span>String<span class="tome-type-separator"> *or* </span>Struct} | Zero-based index, element name, or item instance |


Returns:  This popup list

</div>

</div>

## `LuiPopupListItem([_params])` (constructor)

<div class="tome-function">

Shared item implementation inherited by LuiComboBoxItem and LuiDropdownItem.  Inherits from [LuiButton](controls-luibutton).
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] |  |  |


<div class="tome-methods-header">

**Methods**

</div>

### `chooseItem()` → **{undefined}**

<div class="tome-function">

Activates this item in its owning popup. 

</div>

</div>
