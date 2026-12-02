# LuiProgressBar

## `LuiProgressBar([_params])` (constructor)

<div class="tome-function">

A progress bar for display loading/filling anything  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - value
  - min_value
  - max_value
  - rounding
  - display_value
  - bar_height
  - color - custom bar accent color
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `setMinValue(_min_value)` → **{Struct}**

<div class="tome-function">

Set min value 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _min_value | {real} |  |


Returns:  This element

</div>

### `setMaxValue(_max_value)` → **{Struct}**

<div class="tome-function">

Set max value 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _max_value | {real} |  |


Returns:  This element

</div>

### `setDisplayValue(_display_value)` → **{Struct}**

<div class="tome-function">

Set state of value (show/hide) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _display_value | {bool} | True - show value, False - hide value |


Returns:  This element

</div>

### `setRounding(_rounding)` → **{Struct}**

<div class="tome-function">

Sets the rounding rule for the value (0 - no rounding, 0.1 - round to tenths...). 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _rounding | {real} |  |


Returns:  This element

</div>

### `setBarHeight(_height)` → **{Struct}**

<div class="tome-function">

Sets bar height 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _height | {real} |  |


Returns:  This element

</div>

### `setColor(_color)` → **{Struct}**

<div class="tome-function">

Set custom bar color 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _color | {any} |  |


Returns:  This element

</div>

</div>
