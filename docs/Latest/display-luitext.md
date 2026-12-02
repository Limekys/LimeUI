# LuiText

## `LuiText([_params])` (constructor)

<div class="tome-function">

Just a text.  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - value
  - text_halign
  - text_valign
  - overflow (LuiTextOverflow enum)
  - scale_to_fit (deprecated)
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `setText(_text)` → **{Struct}**

<div class="tome-function">

Set text 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _text | {string} |  |


Returns:  This element

</div>

### `setTextHalign(_halign)` → **{Struct}**

<div class="tome-function">

Set horizontal aligment of text. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _halign | {constant.HAlign} |  |


Returns:  This element

</div>

### `setTextValign(_valign)` → **{Struct}**

<div class="tome-function">

Set vertical aligment of text. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _valign | {constant.VAlign} |  |


Returns:  This element

</div>

!> **This method is deprecated**: 

### `setScaleToFit(_scale_to_fit)` → **{Struct}**

<div class="tome-function">

Set scale to fit text 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _scale_to_fit | {bool} | True is scale text to fit element size |


Returns:  This element

</div>

### `setOverflow(_mode)` → **{Struct}**

<div class="tome-function">

Set text overflow mode 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _mode | {enum.LUI_TEXT_OVERFLOW} |  |


Returns:  This element

</div>

</div>
