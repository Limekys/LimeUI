# Layout

Use a row for horizontal layout, a column for vertical layout, and a scrollable panel when the content can exceed its available space.

## Build a settings panel

Assuming `ui` is the [LuiMain](foundations-luimain) created in [Getting started](README), add the following in the Create event.

```gml
var _panel = new LuiPanel({width: "80%", height: 240, scroll_y: true});
_panel.setPadding(12).setGap(8);

var _row = new LuiRow().setGap(8);
_row.addContent([
	new LuiText({value: "Music volume"}).setFlexGrow(1),
	new LuiSlider({width: 120, value: 70, min_value: 0, max_value: 100})
]);

_panel.addContent(_row);
ui.addContent(_panel);
```

`setFlexGrow(1)` lets the label use the space left by the fixed-width slider. For a panel inside a larger layout, its percentage width is relative to the parent. Spacing accepts a single number or four values in top, right, bottom, left order where supported. Use `setGap()` for spacing between children.

## Add children and set proportions

`addContent()` accepts one element or an array of elements. It returns the receiving element, so you can construct nested containers in a chain. A final array of numbers in a row's content assigns Flex proportions to the preceding children.

```gml
ui.addContent(new LuiRow().addContent([
	new LuiButton({text: "Audio"}),
	new LuiButton({text: "Video"}),
	new LuiButton({text: "Controls"}),
	[0.3, 0.3, 0.4]
]));
```

## Read the calculated layout

`getLayoutBounds()` returns the last Flex result as `left`, `top`, `width` and `height` in GUI units. Pass `true` for coordinates relative to the Flex parent. Read the bounds after the UI has run a layout pass. A size setter queues a layout change, so the bounds may still describe the previous frame. Visual transforms such as animation scale are separate from layout bounds.

For layout debugging, call `ui.nextDebugMode()` to cycle through diagnostic views or `ui.toggleDebugGrid()` to show the grid. A root created with `new LuiMain()` follows the GUI size by default. Use `ui.fitToGui()` for a one-time fit when automatic resizing is off.

See [LuiBase](foundations-luibase), [layout containers](containers-luicontainer,-luirow,-luicolumn,-luiabsolutecontainer) and [LuiPanel](containers-luipanel).

