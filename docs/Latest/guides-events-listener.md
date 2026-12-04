# Events listener

An event handler receives the element that owns the subscription. Events with a payload also pass a second argument.

## Handle button activation

In the **Create** event, add this after the button definitions from [Adding elements](guides-adding-elements):

```gml
audio_button.addEvent(LUI_EV_CLICK, function(_button) {
	var _title = _button.main_ui.getElement("settings_title");
	_title.setText("Audio settings");
});
```

A completed left click changes the title to **Audio settings**. With keyboard navigation active, move focus to the Audio button and press Enter to trigger the same callback.

## Listen on a container

Use a routed pointer event when one container needs to observe clicks on several children. For example, attach a listener to the root settings container:

```gml
game_ui.addEvent(LUI_EV_POINTER_CLICK, function(_root, _data) {
	show_debug_message($"Pointer clicked: {_data.target.name}");
});
```

Here `_root` is the element handling the event and `_data.target` is the element originally clicked. Pointer clicks include left and right clicks. Keyboard activation sends the local `LUI_EV_CLICK` event. Set `_data.stop_propagation = true` to stop delivery to other ancestors.

## Remove a listener

If you want to unsubscribe later, use a named variable for the callback. Replace the first Audio button example with this version in **Create**:

```gml
audio_click_handler = function(_button) {
	var _title = _button.main_ui.getElement("settings_title");
	_title.setText("Audio settings");
};
audio_button.addEvent(LUI_EV_CLICK, audio_click_handler);
```

In a later event of the controller, pass the same callback reference and event type:

```gml
audio_button.removeEvent(LUI_EV_CLICK, audio_click_handler);
```

## Event payloads

The second callback argument contains the event data. Its type and fields depend on the event.

| Event | Second argument |
| --- | --- |
| `LUI_EV_POINTER_DOWN`, `LUI_EV_POINTER_CLICK` | Struct with `target` (original element), `button` (`mb_left` or `mb_right`) and `stop_propagation`. |
| `LUI_EV_POINTER_WHEEL` | Struct with `target`, signed wheel `delta`, `shift` (whether Shift is held) and `stop_propagation`. |
| `LUI_EV_DRAGGING` | Struct with `new_x` and `new_y` (proposed element position) and `mouse_x` and `mouse_y` (pointer position in GUI coordinates). |
| `LUI_EV_KEYBOARD_ADJUST` | Direction as a number, `-1` or `1`. |
| `LUI_EV_STYLE_UPDATE` | The element's effective style struct. |

## Event reference

### Lifecycle

| Event | When it runs |
| --- | --- |
| `LUI_EV_CREATE` | Triggered after the element is added to a parent |
| `LUI_EV_DESTROY` | Called when the element is deleted, e.g., to clean up resources |
| `LUI_EV_CONTENT_UPDATE` | Triggered when elements are added or removed inside |
| `LUI_EV_SHOW` | Triggered when the element becomes visible |
| `LUI_EV_HIDE` | Triggered when the element becomes invisible |

### Pointer and activation

| Event | When it runs |
| --- | --- |
| `LUI_EV_CLICK` | Local activation from a completed left click or Enter |
| `LUI_EV_MOUSE_LEFT` | Triggered while the left mouse button is held on the element |
| `LUI_EV_MOUSE_LEFT_PRESSED` | Triggered once when the left mouse button is pressed |
| `LUI_EV_MOUSE_LEFT_RELEASED` | Triggered once when the left mouse button is released |
| `LUI_EV_MOUSE_RIGHT_PRESSED` | Triggered on the element under a right press |
| `LUI_EV_MOUSE_RIGHT_RELEASED` | Triggered on the element under a right release |
| `LUI_EV_RIGHT_CLICK` | Triggered when a right press and release target the same element |
| `LUI_EV_POINTER_DOWN` | Bubbles after a left or right press |
| `LUI_EV_POINTER_CLICK` | Bubbles after a completed left or right click |
| `LUI_EV_MOUSE_WHEEL` | Triggered when the mouse wheel is scrolled |
| `LUI_EV_POINTER_WHEEL` | Bubbles with target, delta, shift, and stop_propagation |
| `LUI_EV_MOUSE_ENTER` | Triggered once when the mouse enters the element |
| `LUI_EV_MOUSE_LEAVE` | Triggered once when the mouse leaves the element |

### Keyboard and focus

| Event | When it runs |
| --- | --- |
| `LUI_EV_KEYBOARD_INPUT` | Triggered during keyboard input when the element is focused |
| `LUI_EV_KEYBOARD_RELEASE` | Triggered when a keyboard key is released while focused |
| `LUI_EV_KEYBOARD_CANCEL` | Escape targets the nearest eligible listener in the focus chain |
| `LUI_EV_KEYBOARD_ADJUST` | Triggered in keyboard edit mode with direction -1 or 1 |
| `LUI_EV_FOCUS_SET` | Triggered once when the element gains focus |
| `LUI_EV_FOCUS_REMOVE` | Triggered once when the element loses focus |

### State and layout

| Event | When it runs |
| --- | --- |
| `LUI_EV_POSITION_UPDATE` | Triggered when the element changes its position |
| `LUI_EV_VALUE_UPDATE` | Triggered when the element's value changes |
| `LUI_EV_SIZE_UPDATE` | Triggered when the element changes its size |
| `LUI_EV_STYLE_UPDATE` | Receives the applied effective style after a style change or invalidation |

### Dragging

| Event | When it runs |
| --- | --- |
| `LUI_EV_DRAG_START` | Triggered once when dragging starts |
| `LUI_EV_DRAGGING` | Triggered while the element is being dragged. Passes the proposed position and pointer coordinates to the callback. |
| `LUI_EV_DRAG_END` | Triggered once when dragging ends |

Continue with [Styles](guides-styles) to give the settings screen a shared theme.

