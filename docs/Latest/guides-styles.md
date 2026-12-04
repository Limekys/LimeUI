# Styles

## Constructor

A root [LuiStyle](foundations-luistyle) supplies the colors, fonts, sprites, and spacing inherited by the UI. On the settings screen from [Adding elements](guides-adding-elements), update the shared text color using the existing `settings_style`:

```gml
game_ui.setStyle(settings_style.setColorText(c_aqua));
```

The settings title has its own color override. Change it with `setLocalStyle()`, or pass `undefined` for that key to restore the inherited color:

```gml
// Highlight the title while its section is active.
settings_title.setLocalStyle({color_text: c_yellow});

// Restore the root style when the highlight ends.
settings_title.setLocalStyle({color_text: undefined});
```

## Example of creating a style

This full theme uses assets from the LimeUI demo. Substitute assets from your project when building your own theme.

```gml
// Create a dark theme using the LimeUI demo assets.
ui_style_dark = new LuiStyle()
	.setMinSize(32, 32)
	.setPadding(16)
	.setRenderRegionOffset([0,0,1,3])
	.setFonts(fDemo, fDemo, fDebug)
	.setSprites(sUI_panel, sUI_button, sUI_panel_border, sUI_button_border)
	.setSpriteCheckbox(sUI_button, sUI_checkbox_pin, sUI_button_border)
	.setSpriteToggleSwitch(sToggleSwitch, sToggleSwitchSlider, sToggleSwitchBorder, sToggleSwitchSliderBorder)
	.setSpriteComboBoxArrow(sUI_ComboBoxArrow)
	.setSpriteRing(sRing, sRing)
	.setSpriteTabs(sUI_tabs, sUI_tab, sUI_tabs_border, sUI_tab_border)
	.setColors(#393c4f, #393c4f, merge_color(#393c4f, c_black, 0.1), #3a7d44, merge_color(#393c4f, c_black, 0.5))
	.setColorAccent(#3a7d44)
	.setColorHover(c_gray)
	.setColorText(merge_color(c_white, #393c4f, 0.2), #77726e)
	.setSounds(sndBasicClick);
```

Apply the theme to the same settings screen:

```gml
game_ui.setStyle(ui_style_dark);
```

See the [LuiStyle API reference](foundations-luistyle) for all setters.

