# LuiStyle

## `LuiStyleDefaults()` → **{Struct}**

<div class="tome-function">

Single source of truth for all default style values.  To add a new style property, just add it here — the LuiStyle constructor picks it up automatically.
 

Returns:  Fresh struct with default values

</div>

## `LuiStyle([_style])` (constructor)

<div class="tome-function">

Style for UI. Built by merging default values with the provided ones,  so new keys can be added without changing this constructor.
  Undefined values are ignored (the default is used instead).
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_style] | {Struct} | Style data |


<div class="tome-methods-header">

**Methods**

</div>

### `setPaddingFor(value, class_names)` → **{Struct}**

<div class="tome-function">

Set padding for specific class elements 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| value | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform padding or [top, right, bottom, left] |
| class_names | {array} | Array of class names ["LuiPanel", "LuiContainer"...] |


Returns:  This element

</div>

### `setBorderFor(value, class_names)` → **{Struct}**

<div class="tome-function">

Sets the border for the specified classes. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| value | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform border or [top, right, bottom, left] |
| class_names | {Array<String>} | Component class names |


Returns:  This style

</div>

### `setMarginFor(value, class_names)` → **{Struct}**

<div class="tome-function">

Sets the margin for the specified classes. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| value | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform margin or [top, right, bottom, left] |
| class_names | {Array<String>} | Component class names |


Returns:  This style

</div>

### `setGapFor(value, class_names)` → **{Struct}**

<div class="tome-function">

Sets the gap for the specified classes. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| value | {Real} | Gap in pixels |
| class_names | {Array<String>} | Component class names |


Returns:  This style

</div>

### `setMinSizeFor(_min_width, _min_height, _class_names)` → **{Struct}**

<div class="tome-function">

Sets minimum dimensions for the specified concrete widget classes. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _min_width | {Real<span class="tome-type-separator"> *or* </span>Undefined} | Minimum width in pixels, or undefined to keep it unchanged |
| _min_height | {Real<span class="tome-type-separator"> *or* </span>Undefined} | Minimum height in pixels, or undefined to keep it unchanged |
| _class_names | {Array} | Constructor names, such as ["LuiButton", "LuiInput"] |


Returns:  This style

</div>

### `setFonts(_default, _buttons, _debug)` → **{Struct}**

<div class="tome-function">

Set fonts (_default, _buttons, _debug) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _default | {asset.GMFont} |  |
| _buttons | {asset.GMFont} |  |
| _debug | {asset.GMFont} |  |


Returns:  This element

</div>

### `setSprites(_panel, _element, [_panel_border], [_element_border])` → **{Struct}**

<div class="tome-function">

Set default sprites for almost all components (_panel, _element, _panel_border, _element_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _panel | {asset.GMSprite} |  |
| _element | {asset.GMSprite} |  |
| [_panel_border] | {asset.GMSprite} |  |
| [_element_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteCheckbox(_checkbox, _checkbox_pin, [_checkbox_border])` → **{Struct}**

<div class="tome-function">

Set sprites for CheckBox component (_checkbox, _checkbox_pin, _checkbox_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _checkbox | {asset.GMSprite} |  |
| _checkbox_pin | {asset.GMSprite} |  |
| [_checkbox_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteToggleSwitch(_toggleswitch, _toggleswitch_slider, [_toggleswitch_border], [_toggleswitch_slider_border])` → **{Struct}**

<div class="tome-function">

Set sprites for ToggleSwitch component (_toggleswitch, _toggleswitch_slider, _toggleswitch_border, _toggleswitch_slider_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _toggleswitch | {asset.GMSprite} |  |
| _toggleswitch_slider | {asset.GMSprite} |  |
| [_toggleswitch_border] | {asset.GMSprite} |  |
| [_toggleswitch_slider_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteProgressBar(_progressbar, _progressbar_value, [_progressbar_border])` → **{Struct}**

<div class="tome-function">

Set sprites for ProgressBar component (_progressbar, _progressbar_value, _progressbar_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _progressbar | {asset.GMSprite} |  |
| _progressbar_value | {asset.GMSprite} |  |
| [_progressbar_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteSliderKnob(_slider_knob, [_slider_knob_border])` → **{Struct}**

<div class="tome-function">

Set sprites for SliderKnob component (_slider_knob, _slider_knob_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _slider_knob | {asset.GMSprite} |  |
| [_slider_knob_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteTabs(_tabs, _tab, [_tabs_border], [_tab_border])` → **{Struct}**

<div class="tome-function">

Set sprites for Tabs component (_tabs, _tab, _tabs_border, _tab_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tabs | {asset.GMSprite} |  |
| _tab | {asset.GMSprite} |  |
| [_tabs_border] | {asset.GMSprite} |  |
| [_tab_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteComboBoxArrow([_combobox_arrow])` → **{Struct}**

<div class="tome-function">

Set sprite for ComboBox arrow (_combobox_arrow) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_combobox_arrow] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteRing(_ring, _ring_value, [_ring_border])` → **{Struct}**

<div class="tome-function">

Set sprites for ProgressRing component (_ring, _ring_value, _ring_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _ring | {asset.GMSprite} |  |
| _ring_value | {asset.GMSprite} |  |
| [_ring_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteScrollSlider(_scroll_slider, _scroll_pin, [_scroll_pin_border])` → **{Struct}**

<div class="tome-function">

Set sprites for Scroll slider (_scroll_slider, _scroll_pin, _scroll_pin_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _scroll_slider | {asset.GMSprite} |  |
| _scroll_pin | {asset.GMSprite} |  |
| [_scroll_pin_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setSpriteTooltip(_tooltip, [_tooltip_border])` → **{Struct}**

<div class="tome-function">

Set sprites for tooltip (_tooltip, _tooltip_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _tooltip | {asset.GMSprite} |  |
| [_tooltip_border] | {asset.GMSprite} |  |


Returns:  This element

</div>

### `setColors([_primary], [_secondary], [_back], [_accent], [_border])` → **{Struct}**

<div class="tome-function">

Sets the primary, secondary, accent, and border colors for UI elements. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_primary] | {Real} | The primary color for elements (default: c_white). |
| [_secondary] | {Real} | The secondary color for interactive elements (default: c_ltgray). |
| [_back] | {Real} | The back color for interactive elements (default: c_ltgray). |
| [_accent] | {Real} | The accent color for active states (default: c_green). |
| [_border] | {Real} | The border color for elements (default: c_gray). |


Returns:  This element

</div>

### `setColorAccent([_color])` → **{Struct}**

<div class="tome-function">

Sets the accent color for interactive elements. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_color] | {Real} | The accent color for active states (default: c_green). |


Returns:  This element

</div>

### `setColorHover([_hover])` → **{Struct}**

<div class="tome-function">

Sets the hover color for UI elements. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_hover] | {Real} | The hover color to be mixed with element colors (default: c_gray). |


Returns:  This element

</div>

### `setColorText([_font], [_font_hint])` → **{Struct}**

<div class="tome-function">

Sets the text and text hint colors for UI elements. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_font] | {Real} | The color for text (default: c_black). |
| [_font_hint] | {Real} | The color for text hints (default: c_gray). |


Returns:  This element

</div>

!> **This method is deprecated**: 

### `setColorTooltip([_tooltip], [_tooltip_border])` → **{Struct}**

<div class="tome-function">

[DEPRECATED] Previously set the tooltip colors (no longer used). 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_tooltip] | {Real} | The tooltip background color (default: c_white). |
| [_tooltip_border] | {Real} | The tooltip border color (default: c_black). |


Returns:  This element

</div>

### `setColorDeactivated([_color])` → **{Struct}**

<div class="tome-function">

Sets the color for deactivated elements, which can be mixed with active colors. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_color] | {Real} | The base color for deactivated elements (default: c_gray). |


Returns:  This element

</div>

### `setColorSemantic([_success], [_warning], [_error])` → **{Struct}**

<div class="tome-function">

Sets the semantic colors for success, error, and warning states. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_success] | {Real} | The color for success (default: #4CAF50). |
| [_warning] | {Real} | The color for warning (default: #FF9800). |
| [_error] | {Real} | The color for error (default: #F44336). |


Returns:  This element

</div>

### `setColorShadow([_color])` → **{Struct}**

<div class="tome-function">

Sets the optional shadow color for UI elements (default: undefined). 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_color] | {Real} | The shadow color (default: undefined). |


Returns:  This element

</div>

### `setSounds([_click])` → **{Struct}**

<div class="tome-function">

Set sounds (_click) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_click] | {asset.GMSound} |  |


Returns:  This element

</div>

### `setMinSize([_min_width], [_min_height])` → **{Struct}**

<div class="tome-function">

Set default min size for all elements (_min_width, _min_height) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_min_width] | {real} |  |
| [_min_height] | {real} |  |


Returns:  This element

</div>

### `setMargin(_margin)` → **{Struct}**

<div class="tome-function">

Set default margin for all elements (_margin) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _margin | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform value or [top, right, bottom, left] |


Returns:  This element

</div>

### `setPadding(_padding)` → **{Struct}**

<div class="tome-function">

Set default padding for all elements (_padding) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _padding | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform value or [top, right, bottom, left] |


Returns:  This element

</div>

### `setGap(_gap)` → **{Struct}**

<div class="tome-function">

Set default gap for all elements (_gap) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_gap] | {real} |  |


Returns:  This element

</div>

### `setBorder(_border)` → **{Struct}**

<div class="tome-function">

Set default border for all elements (_border) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _border | {Real<span class="tome-type-separator"> *or* </span>Array<Real>} | Uniform value or [top, right, bottom, left] |


Returns:  This element

</div>

### `setScrollStep([_scroll_step])` → **{Struct}**

<div class="tome-function">

Sets the wheel scroll step for scrollable areas. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_scroll_step] | {real} |  |


Returns:  This element

</div>

### `setScrollSliderWidth([_width])` → **{Struct}**

<div class="tome-function">

Sets the scrollbar width for scrollable areas. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_width] | {real} |  |


Returns:  This element

</div>

### `setResizeHandleSize(_size)` → **{Struct}**

<div class="tome-function">

Sets the square resize handle size in GUI units. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _size | {Real} | Handle size |


Returns:  This style

</div>

### `setWindowTitleInset(_inset)` → **{Struct}**

<div class="tome-function">

Sets the left inset of window titles in pixels. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _inset | {Real} | Left inset (default: 8) |


Returns:  This style

</div>

### `setRenderRegionOffset([_region], right : 0, top : 0, bottom : 0})` → **{Struct}**

<div class="tome-function">

Set default render region offset for elements 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_region] | {struct, array} | struct{left, right, top, bottom} or array [left, right, top, bottom] |
| right:0 |  |  |
| top:0 |  |  |
| bottom:0} |  |  |


Returns:  This element

</div>

### `setTextCursor([_text_cursor])` → **{Struct}**

<div class="tome-function">

Set text cursor for LuiInput (_text_cursor) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_text_cursor] | {string} |  |


Returns:  This element

</div>

### `setSymbolPassword([_symbol_password])` → **{Struct}**

<div class="tome-function">

Set password symbol (_symbol_password) 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_symbol_password] | {string} |  |


Returns:  This element

</div>

</div>
