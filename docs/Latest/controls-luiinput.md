# LuiInput

## `LuiInput([_params])` (constructor)

<div class="tome-function">

A field for entering text.  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - value
  - placeholder
  - is_masked (bool, default: false, masks text with dots)
  - max_length
  - input_mode (LUI_INPUT_MODE: text, password, numbers, sint, letters, alphanumeric)
  - excluded_chars (string of forbidden chars, e.g. "!@#")
  - allowed_chars (string of allowed chars, e.g. "!@", takes priority over excluded_chars)
 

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

### `setPlaceholder(_placeholder)` → **{Struct}**

<div class="tome-function">

Set placeholder text 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _placeholder | {string} |  |


Returns:  This element

</div>

### `setMasked(_is_masked)` → **{Struct}**

<div class="tome-function">

Set whether text is masked (displayed as dots) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _is_masked | {bool} | Enable masked mode (true) or show text (false) |


Returns:  This element

</div>

### `setMaxLength(_max_length)` → **{Struct}**

<div class="tome-function">

Set text max length 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _max_length | {real} |  |


Returns:  This element

</div>

### `setInputMode(_mode)` → **{Struct}**

<div class="tome-function">

Set input mode 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _mode | {real} | LUI_INPUT_MODE |


Returns:  This element

</div>

### `setExcludedChars(_chars)` → **{Struct}**

<div class="tome-function">

Set excluded characters (string) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _chars | {string} | Forbidden chars, e.g. "!@#" |


Returns:  This element

</div>

### `setAllowedChars(_chars)` → **{Struct}**

<div class="tome-function">

Set allowed characters (string) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _chars | {string} | Allowed chars, e.g. "!@", takes priority over excluded_chars |


Returns:  This element

</div>

### `setIncorrect(_is_incorrect)` → **{Struct}**

<div class="tome-function">

Set whether input is marked as incorrect (affects border, background, and placeholder color) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _is_incorrect | {bool} | Mark input as incorrect (true) or not (false) |


Returns:  This element

</div>

### `getReal([_default_value])` → **{real}**

<div class="tome-function">

Return real number or _default_value 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_default_value] | {real} | Value to return if string is not a valid number, default is 0 |


Returns: 

</div>

</div>
