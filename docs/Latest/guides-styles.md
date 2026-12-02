# Styles

Set the root style so that its children inherit the same colors, fonts and sprites. Apply local overrides to individual elements when they need different styling.

## Set a shared theme

```gml
ui.setStyle(new LuiStyle({
	color_text: c_white,
	color_back: make_color_rgb(30, 34, 41),
	color_accent: make_color_rgb(83, 201, 111)
}));
```

`LuiStyle` fills omitted properties from its defaults. Assign `font_default` and `font_buttons` to font assets from your project. Controls with sprite-based backgrounds can use your theme assets through properties such as `sprite_panel` and `sprite_button`.

## Override one element

```gml
var _title = new LuiText({value: "Audio"});
_title.setLocalStyle({color_text: c_yellow});
ui.addContent(_title);

// Restore the inherited text color when the highlight ends.
_title.setLocalStyle({color_text: undefined});
```

Set a local style on the element that needs the override. Use `getStyle()` when you need its effective style, including inheritance and overrides.

See [LuiStyle](foundations-luistyle) for available theme setters and [LuiBase](foundations-luibase) for style inheritance and local overrides.

