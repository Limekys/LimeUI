# Creating a component

Extend [LuiBase](foundations-luibase) for a new element or subclass an existing control to reuse its behavior and layout. For example, [LuiSlider](controls-luislider) extends [LuiProgressBar](display-luiprogressbar).

## Extend an existing control

```gml
///@desc A label for audio settings.
/// Available parameters:
/// value - label text
///@arg {Struct} [_params] Label parameters
function LuiAudioLabel(_params = {}) : LuiText(_params) constructor {
	// PUBLIC API

	///@desc Updates the label with a percentage.
	///@arg {Real} _percent Percentage from 0 to 100
	///@return {Struct} This label
	static setVolumeLabel = function(_percent) {
		self.setText($"Music volume: {_percent}%");
		return self;
	}
}
```

Attach it like any other element.

```gml
ui.addContent(new LuiAudioLabel().setVolumeLabel(70));
```

## Organize a larger component

Initialize state at the start of the constructor and group public methods, internal methods, update and draw logic, and event handlers in that order. Use `LUI_EV_CREATE` for work that requires an attached element, `LUI_EV_SIZE_UPDATE` for calculations that depend on layout, and `LUI_EV_DESTROY` to release resources the component owns.

Declare shared methods with `static`. Assign overridable callbacks such as `draw` on `self`. If an override needs to call the inherited implementation, capture it with `method(...)` before replacing it. In a custom `draw()`, read the effective style with `self.getStyle()` and respect the current alpha from `draw_get_alpha()`.

