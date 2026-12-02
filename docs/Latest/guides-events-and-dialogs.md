# Events and dialogs

Attach callbacks with `addEvent()`. The callback receives the element that emitted the event. Some events also supply event-specific data.

## Open a modal from a button

```gml
var _help = new LuiButton({text: "Help"});
_help.addEvent(LUI_EV_CLICK, function(_button) {
	_button.main_ui.alert({
		text: "Use the slider to adjust music volume.",
		button_text: "OK"
	});
});
ui.addContent(_help);
```

`LUI_EV_CLICK` also handles keyboard activation for a focused button. The alert accepts a string in `text` or custom UI elements in `content`. The returned [LuiMessage](containers-luimessage) has a `close()` method for programmatic dismissal.

## Respond to a value change

```gml
var _slider = new LuiSlider({value: 70, min_value: 0, max_value: 100});
_slider.addEvent(LUI_EV_VALUE_UPDATE, function(_element) {
	audio_master_gain(_element.get() / 100);
});
ui.addContent(_slider);
```

Use the element's `get()` method to read its current value. If you need to unsubscribe later, store the callback and pass that same reference to `removeEvent()` with the original event type.

## Handle routed pointer events

`LUI_EV_POINTER_DOWN`, `LUI_EV_POINTER_CLICK` and `LUI_EV_POINTER_WHEEL` can reach ancestor containers. The payload's `target` identifies the original element. Wheel events also include `delta` and `shift`. Set `stop_propagation` only when your handler consumes the event, so an enclosing scroll area can otherwise handle it.

See [LuiBase](foundations-luibase) for event registration, [LuiMain](foundations-luimain) for modal behavior and [LuiSlider](controls-luislider) for its value range.

