# Creating a component

Start with composition when a widget can be built from existing controls. The settings screen in [Adding elements](guides-adding-elements) is a row of buttons. Use inheritance when a reusable component needs its own behavior, state, or drawing.

## Component structure
You can design your components however you like, but I prefer to stick to this structure for each component. Each component inherits from `LuiBase` directly or through another component.

```gml
///@desc Component description.
/// Available parameters:
/// indicator_active
///@arg {Struct} [_params] Struct with parameters
function LuiComponent(_params = {}) : LuiBase(_params) constructor {
	// STATE

	self._indicator_active = _params[$ "indicator_active"] ?? true;

	// PUBLIC API

	///@desc Change whether the indicator is highlighted.
	///@arg {Bool} _active Whether to highlight the indicator
	///@return {Struct} This component
	static setIndicatorActive = function(_active) {
		self._indicator_active = _active;
		self.invalidateCache();
		return self;
	}

	// INTERNALS

	///@ignore
	static _indicatorColor = function() {
		return self._indicator_active ? self.getStyle().color_accent : self.getStyle().color_deactivated;
	}

	// UPDATE AND DRAW

	self.draw = function() {
		var _color = self._indicatorColor();
		draw_rectangle_color(self.x, self.y, self.x + self.width, self.y + self.height,
			_color, _color, _color, _color, false);
	}

	// EVENT HANDLERS

	self.addEvent(LUI_EV_CREATE, function(_e) {
		// Initialize resources that require an attached element.
	});

	self.addEvent(LUI_EV_DESTROY, function(_e) {
		// Release resources owned by the component.
	});
}
```

## Inheritance
You can inherit components from each other, as implemented, for example, with LuiSlider, which inherits from LuiProgressBar. The inherited component naturally inherits all parent variables, as well as its events, so there is no need to call the logic in the events of the inherited component.
```gml
function LuiSlider(_params = {}) : LuiProgressBar(_params) constructor {
    ...
}
```

## Custom container
A widget can redirect its content to an inner container, as `LuiPanel` does when scrolling is enabled. Use `setContainer()` to choose where `addContent()` sends children. Attach the inner container with `addContentDirect()` so it becomes an actual child of the widget.

```gml
function LuiCustomContainer(_params = {}) : LuiBase(_params) constructor {
	var _body = new LuiColumn();
	self.setContainer(_body);
	self.addContentDirect(_body);
}
```

Use the custom container in your settings screen. The Audio button is added to its inner column.

```gml
var _group = new LuiCustomContainer({width: 240});
_group.addContent(new LuiButton({text: "Audio", height: 32}));
game_ui.addContent(_group);
```

For built-in scrolling, use `new LuiPanel({scroll_y: true})`.

