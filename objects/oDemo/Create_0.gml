///@desc CREATE STYLES AND UI

LIME_RESOLUTION.init();

// Init debug variables
debug_overlay = false;
debug_grid = false;
enable_alpha_test = true; // true makes UI blinking if LUI_FORCE_ALPHA_1 setted to false

// Init demo variables
demo_login = "";
demo_password = "";
long_text = "This is a really long text that probably won't fit in this element at all, so it will overflow!";
demo_loading_value = 0;
demo_loading_state = false;
scrolling_test_enabled = true;
demo_surface = -1;

// Create Light style theme
demo_style_light = new LuiStyle()
	.setPaddingFor([0, 16, 0, 16], ["LuiButton", "LuiToggleButton"])
	.setMinSize(32, 32)
	.setGapFor(16, ["LuiMain", "LuiPanel", "LuiColumn", "LuiRow", "LuiTab", "LuiWindow"])
	.setPaddingFor(16, ["LuiMain", "LuiPanel", "LuiMessage", "LuiWindow", "LuiTab"])
	.setPaddingFor([0, 12, 0, 12], ["LuiInput"])
	.setRenderRegionOffset([0,0,1,3])
	.setFonts(fDemo, fDemo, fDebug)
	.setSprites(sUI_panel, sUI_button, sUI_panel_border, sUI_button_border)
	.setSpriteCheckbox(sUI_button, sUI_checkbox_pin, sUI_button_border)
	.setSpriteToggleSwitch(sToggleSwitch, sToggleSwitchSlider, sToggleSwitchBorder, sToggleSwitchSliderBorder)
	.setSpriteComboBoxArrow(sUI_ComboBoxArrow)
	.setSpriteRing(sRing, sRing)
	.setSpriteTabs(sUI_tabs, sUI_tab, sUI_tabs_border, sUI_tab_border)
	.setColors(c_white, c_white, merge_color(c_white, c_black, 0.05), #45C952, merge_color(c_white, c_black, 0.5)) //_primary, _secondary, _back, _accent, _border
	.setColorAccent(#45C952)
	.setColorHover(c_gray)
	.setColorText(merge_color(c_black, c_white, 0.2), c_gray)
	.setSounds(sndBasicClick);

// Create Dark style theme
demo_style_dark = new LuiStyle()
	.setPaddingFor([0, 16, 0, 16], ["LuiButton", "LuiToggleButton"])
	.setMinSize(32, 32)
	.setGapFor(16, ["LuiMain", "LuiPanel", "LuiColumn", "LuiRow", "LuiTab", "LuiWindow"])
	.setPaddingFor(16, ["LuiMain", "LuiPanel", "LuiMessage", "LuiWindow", "LuiTab"])
	.setPaddingFor([0, 12, 0, 12], ["LuiInput"])
	.setRenderRegionOffset([0,0,1,3])
	.setFonts(fDemo, fDemo, fDebug)
	.setSprites(sUI_panel, sUI_button, sUI_panel_border, sUI_button_border)
	.setSpriteCheckbox(sUI_button, sUI_checkbox_pin, sUI_button_border)
	.setSpriteToggleSwitch(sToggleSwitch, sToggleSwitchSlider, sToggleSwitchBorder, sToggleSwitchSliderBorder)
	.setSpriteComboBoxArrow(sUI_ComboBoxArrow)
	.setSpriteRing(sRing, sRing)
	.setSpriteTabs(sUI_tabs, sUI_tab, sUI_tabs_border, sUI_tab_border)
	.setColors(#393c4f, #393c4f, merge_color(#393c4f, c_black, 0.1), #3a7d44, merge_color(#393c4f, c_black, 0.5)) //_primary, _secondary, _back, _accent, _border
	.setColorAccent(#3a7d44)
	.setColorHover(c_gray)
	.setColorText(merge_color(c_white, #393c4f, 0.2), #77726e)
	.setSounds(sndBasicClick)
	//.setPaddingFor(4, ["LuiPanel"])

// Create Modern style theme
demo_style_modern = new LuiStyle()
	.setPaddingFor([0, 16, 0, 16], ["LuiButton", "LuiToggleButton"])
	.setMinSize(32, 32)
	.setGapFor(16, ["LuiMain", "LuiPanel", "LuiColumn", "LuiRow", "LuiTab", "LuiWindow"])
	.setPaddingFor(16, ["LuiMain", "LuiPanel", "LuiMessage", "LuiWindow", "LuiTab"])
	.setPaddingFor([0, 12, 0, 12], ["LuiInput"])
	.setSymbolPassword("*")
	.setFonts(fModern, fModern, fDebug)
	.setSprites(sUI_Square_21r, sUI_Square_6r)
	.setSpriteCheckbox(sUI_button, sUI_checkbox_pin)
	.setSpriteToggleSwitch(sToggleSwitch, sToggleSwitchSlider)
	.setSpriteComboBoxArrow(sUI_ComboBoxArrow)
	.setSpriteRing(sRing, sRing)
	.setSpriteScrollSlider(sUI_Square_6r, sUI_Square_6r)
	.setColors(#393a44, merge_color(#393a44, c_white, 0.1), merge_color(#393a44, c_black, 0.2), #64d0b9) //_primary, _secondary, _back, _accent, _border
	.setColorAccent(#64d0b9)
	.setColorHover(c_gray)
	.setColorText(#ffffff, #9a9daf)
	.setSounds(sndBasicClick);

// Create the main ui container
my_ui = new LuiMain().setStyle(demo_style_dark);
my_ui.addEvent(LUI_EV_POINTER_CLICK, function(_e, _data) {
	if _data.button == mb_right {
		audio_play_sound(sndBasicClick, 1, false);
	}
});

//Create some panels
my_panel = new LuiPanel();
my_panel_2 = new LuiPanel();
my_panel_3 = new LuiPanel();

// Create Tabs with absolute position on the screen
tabs = new LuiTabs({name: "LuiTabs"});

// Add panels to main ui container
my_ui.addContent([
	new LuiRow({height: 512}).addContent([
		my_panel, my_panel_2, my_panel_3, [0.4, 0.4, 0.2] // Add panels with a width ratio of 40% 40% and 20%
	]),
	new LuiRow().setFlexGrow(1).addContent([
		tabs
	])
]);

// Create tab's
tab_panels = new LuiTab({text: "Home"});
tab_search = new LuiTab({text: "Search"});
tab_sprites = new LuiTab({text: "Sprites"});
tab_inventory = new LuiTab({text: "Inventory"});
tab_list_benchmark = new LuiTab({text: "Benchmark"});
tab_stress_test = new LuiTab({text: "Stress Test"});
stress_test_panel = undefined;
tab_about = new LuiTab({text: "About"});

// Add tab's to Tabs
tabs.addTabs([tab_panels, tab_search, tab_sprites, tab_inventory, tab_list_benchmark, tab_stress_test, tab_about]);
demoBuildInventory(tab_inventory);
my_ui.bindShortcut(ord("I"), function(_ui) {
	oDemo.tabs.switchTab(oDemo.tab_inventory);
});

// Create some elements
demo_loading = new LuiProgressBar({value: demo_loading_value, rounding: 1}).bindVariable(self, "demo_loading_value");
btn_show_msg = new LuiButton({text: "Show message"}).setColor(merge_color(#FFFF77, c_black, 0.5)).setIcon(sIconInfo, 1).addEvent(LUI_EV_CLICK, function(_e) {
	oDemo.my_ui.alert({text: "Login: " + oDemo.demo_login + "\n" + "Password: " + oDemo.demo_password, button_text: "Got it!", height: 150});
});
btn_show_msg.setShortcut(ord("M"));
btn_restart = new LuiButton({text: "Restart"}).setColor(merge_color(#FF7777, c_black, 0.5)).addEvent(LUI_EV_CLICK, function() {
	game_restart();
});

// Create a cached draggable window for the render demo.
createNewLoginWindow = function() {
	var _image = new LuiImage({value: sIconKey, width: 64, height: 64});
	//_image.visual_scale_x = 6;
	//_image.visual_scale_y = 6;

	my_ui.addContent([
		new LuiWindow({x: 500 + irandom(100), y: 340 + irandom(100), width: 300, height: 300, min_width: 300, min_height: 300, title: "Secret database", allow_resize: true}).setCacheAsSurface(true).centerContent().addContent([
			_image,
			new LuiRow().addContent([
				new LuiInput({placeholder: "login"})
			]),
			new LuiRow().addContent([
				new LuiInput({placeholder: "password", is_masked: true, input_mode: LUI_INPUT_MODE.password})
			]),
			new LuiButton({text: "Login", width: 150}).addEvent(LUI_EV_CLICK, function() {
				oDemo.my_ui.alert({text: "Wrong password!"});
			})
		])
	]);
}

// Open a window with content that overflows the viewport on both axes.
createNewScrollWindow = function() {
	var _content = new LuiColumn({width: 600}).setGap(12).setFlexShrink(0).addContent([
		new LuiText({value: "Scroll down with the wheel, or hold Shift to scroll across.", height: 32}),
		new LuiRow({height: 64}).setFlexShrink(0).addContent([
			new LuiImage({value: sIconKey, width: 64, height: 64}),
			new LuiInput({placeholder: "Type here"}),
			new LuiCheckbox({text: "Enable option"}),
			new LuiToggleButton({text: "Top right"})
		]),
		new LuiSlider({value: 40, height: 40}).setFlexShrink(0),
		new LuiProgressBar({value: 65, height: 32}).setFlexShrink(0),
		new LuiBox({height: 120, color: #304A64, alpha: 1}).setFlexShrink(0),
		new LuiText({value: "Bottom row", height: 32}).setFlexShrink(0),
		new LuiRow({height: 48}).setFlexShrink(0).addContent([
			new LuiCheckbox({text: "Bottom left"}),
			new LuiToggleSwitch({text: "Bottom right"})
		])
	]);
	my_ui.addContent(
		new LuiWindow({x: 500 + irandom(100), y: 340 + irandom(100), width: 300, height: 300,
			min_width: 300, min_height: 300, title: "Two-axis scrolling", allow_resize: true, scroll_x: true, scroll_y: true})
			.setCacheAsSurface(true).setPadding(8).addContent(_content)
	);
}

// Add elements to first panel and init some new here
my_panel.addContent([
	new LuiText({value: "First panel", text_halign: fa_center, scale_to_fit: true}),
	new LuiRow().addContent([
		new LuiText({value: "ProgressBar"}), demo_loading, [0.3, 0.7]
	]),
	new LuiRow().addContent([
		new LuiText({value: "Slider"}), new LuiSlider(), [0.3, 0.7]
	]),
	new LuiRow().addContent([
		new LuiText({value: "Slider with rounding"}), new LuiSlider({name: "SliderRounding", value: 75, rounding: 25, bar_height: 16}), [0.3, 0.7]
	]),
	new LuiRow().addContent([
		new LuiText({value: "Login: "}), new LuiInput({placeholder: "admin", max_length: 32}).bindVariable(self, "demo_login"), [0.3, 0.7]
	]),
	new LuiRow().addContent([
		new LuiText({value: "Password: "}), new LuiInput({placeholder: "password", max_length: 32, is_masked: true, input_mode: LUI_INPUT_MODE.password}).bindVariable(self, "demo_password"), [0.3, 0.7]
	]),
	new LuiRow().addContent([
		new LuiCheckbox({text: "Checkbox"}), new LuiToggleSwitch({text: "ToggleSwitch"}).bindVariable(self, "demo_loading_state"), new LuiToggleButton({text: "ToggleButton"})
	]),
	new LuiRow().addContent([
		new LuiButton({text: "Create login window"}).addEvent(LUI_EV_CLICK, function() {
			oDemo.createNewLoginWindow();
		}),
		new LuiButton({text: "Create scroll window"}).addEvent(LUI_EV_CLICK, function() {
			oDemo.createNewScrollWindow();
		})
	]),
	new LuiRow().setFlexGrow(1).setFlexAlignItems(flexpanel_align.flex_end).addContent([
		btn_show_msg, btn_restart
	])
]);

// Create deactivated button
deactivated_button = new LuiButton({text: "DEACTIVATED"}).deactivate().addEvent(LUI_EV_CLICK, function(_e) {
	_e.destroy();
	oDemo.deactivated_button = -1;
});

activate_button = new LuiButton({text: "ACTIVATE"}).addEvent(LUI_EV_CLICK, function() {
	if oDemo.deactivated_button != -1 {
		oDemo.deactivated_button.activate();
		oDemo.deactivated_button.setText("DELETE");
	}
});

// Create sprite buttons and function to change its color
changeImageButtonColor = function(_e) {
	_e.setColor(merge_color(make_color_hsv(random(255), 255, 255), c_white, 0.5));
}
var _sprite_buttons = [];
for (var i = 0; i < 7; ++i) {
	var _button = new LuiImageButton({width: 80, height: 56, value: sLogoDemo, maintain_aspect: i mod 2 == 0 ? true : false});
	_button.addEvent(LUI_EV_CLICK, function(_e) {oDemo.changeImageButtonColor(_e);});
	array_push(_sprite_buttons, _button);
}

// Add array with sprite buttons to panel with sprites
panel_with_sprites = new LuiPanel().addContent([
	new LuiText({value: "Panel with sprites buttons"}),
	new LuiRow().setFlexJustifyContent(flexpanel_justify.space_around).setFlexWrap(flexpanel_wrap.wrap).addContent(
		_sprite_buttons
	)
]);

// Then add all together to second panel
my_panel_2.addContent([
	new LuiText({value: "Second panel", scale_to_fit: true}).setTextHalign(fa_center),
	new LuiPanel().addContent([
		new LuiText({value: "Panel in panel"}).setTextHalign(fa_center),
		new LuiRow().addContent([
			activate_button, deactivated_button
		]),
		new LuiButton({text: "Visible"}).addEvent(LUI_EV_CLICK, function() {
			oDemo.panel_with_sprites.setVisible(!oDemo.panel_with_sprites.visible);
		}),
		new LuiButton().setText(long_text).setTooltip(long_text),
	]),
	panel_with_sprites
]);

// Create drop down menu and some items in it
combobox_theme = new LuiComboBox({placeholder: "Select theme..."}).setTooltip("Change UI theme\nWIP");
combobox_item_1 = new LuiComboBoxItem({text: "Dark"}).addEvent(LUI_EV_CLICK, function() {
	with(oDemo) {
		// Change ui style
		my_ui.setStyle(demo_style_dark);
		// Change background
		var _b = layer_background_get_id("bgColor");
		layer_background_blend(_b, #191919);
		// Set colors to buttons
		btn_show_msg.setColor(merge_color(#ffff77, c_black, 0.5));
		btn_restart.setColor(merge_color(#ff7777, c_black, 0.5));
		// Tabs settings
		tabs.setTabHeight(32).setTabIndent(0);
		tab_panels.setIcon(-1);
		tab_search.setIcon(-1);
		tab_sprites.setIcon(-1);
		tab_about.setIcon(-1);
	}
});
combobox_item_2 = new LuiComboBoxItem({text: "Light"}).addEvent(LUI_EV_CLICK, function() {
	with(oDemo) {
		// Change ui style
		my_ui.setStyle(demo_style_light);
		// Change background
		var _b = layer_background_get_id("bgColor");
		layer_background_blend(_b, c_ltgray);
		// Set colors to buttons
		btn_show_msg.setColor(merge_color(#ffff77, c_black, 0.1));
		btn_restart.setColor(merge_color(#ff7777, c_black, 0.1));
		// Tabs settings
		tabs.setTabHeight(32).setTabIndent(0);
		tab_panels.setIcon(-1);
		tab_search.setIcon(-1);
		tab_sprites.setIcon(-1);
		tab_about.setIcon(-1);
	}
});
combobox_item_3 = new LuiComboBoxItem({text: "Modern"}).addEvent(LUI_EV_CLICK, function() {
	with(oDemo) {
		// Change ui style
		my_ui.setStyle(demo_style_modern);
		// Change background
		var _b = layer_background_get_id("bgColor");
		layer_background_blend(_b, #32333d);
		// Set colors to buttons
		btn_show_msg.setColor(merge_color(#fa9a31, c_white, 0.25));
		btn_restart.setColor(merge_color(#e5538d, c_white, 0.25));
		// Tabs settings
		tabs.setTabHeight(48).setTabIndent(16);
		tab_panels.setIcon(sIconHome, 1);
		tab_search.setIcon(sIconSearch, 1);
		tab_sprites.setIcon(sIconPalette, 1);
		tab_about.setIcon(sIconInfo, 1);
	}
});
combobox_theme.addItems([combobox_item_1, combobox_item_2, combobox_item_3]);

// Create big buttons with sprite and text
// In each button we adding sprite and text with ignore mouse hovering
// And we get big buttons with icon and text
changeRingValue = function() {
	oDemo.my_ui.getElement("luiRing").set(irandom(100));
}
big_button_1 = new LuiButton().setPadding([0, 8, 0, 8]).addEvent(LUI_EV_CLICK, function(_e) {
	oDemo.changeRingValue();
}).addContent([
	new LuiRow().setGap(8).setMouseIgnore().addContent([
		new LuiImage({value: sHamburger, width: 32, height: 32}), new LuiText({value: "Hamburger!"}).setMouseIgnore()
	])
]);
big_button_2 = new LuiButton().setPadding(16).addEvent(LUI_EV_CLICK, function(_e) {oDemo.changeRingValue();}).addContent([
	new LuiRow().setGap(8).setMouseIgnore().addContent([
		new LuiImage({value: sBoxDemo, width: 32, height: 32}).setMouseIgnore(), new LuiText({value: "A box!"}).setMouseIgnore()
	])
]);
big_button_3 = new LuiButton().setPadding(16).addEvent(LUI_EV_CLICK, function(_e) {oDemo.changeRingValue();}).addContent([
	new LuiRow().setGap(8).setMouseIgnore().addContent([
		new LuiImage({value: sLogoDemo, width: 32, height: 32}).setMouseIgnore(), new LuiText({value: "Game Maker!"}).setMouseIgnore()
	])
]);

// Add elements to third main panel
my_panel_3.addContent([
	new LuiText({value: "Third panel", scale_to_fit: true}).setTextHalign(fa_center),
	combobox_theme,
	new LuiDropdown({text: "Ring actions"}).addItems([
		new LuiDropdownItem({text: "Empty ring"}).addEvent(LUI_EV_CLICK, function(_e) {
			_e.main_ui.getElement("luiRing").set(0);
		}),
		new LuiDropdownItem({text: "Fill ring"}).addEvent(LUI_EV_CLICK, function(_e) {
			_e.main_ui.getElement("luiRing").set(100);
		})
	]),
	new LuiText({value: long_text}).setTooltip(long_text),
	big_button_1,
	big_button_2,
	big_button_3,
	new LuiProgressRing({name: "luiRing", value: 65, rounding: 1}).setFlexGrow(1)
]);

#region Fill all tab's in Tabs

	#region Add elements in tab_panels

		tab_panels.addContent([
			new LuiText({value: "Scroll panel with different elements", scale_to_fit: true}).setTextHalign(fa_center),
			new LuiPanel({name: "firstScrollPanel", scroll_y: true}).setCacheAsSurface(true).addContent([
				
				new LuiInput({placeholder: "only numbers allowed", input_mode: LUI_INPUT_MODE.numbers, allowed_chars: "-."}).addEvent(LUI_EV_VALUE_UPDATE, function(_e) {
					if _e.get() == "" {
						_e.setIncorrect(true);
					} else {
						_e.setIncorrect(false);
					}
				}),
				new LuiPanel().addContent([
					new LuiText({value: "Nested panel 1.1"}),
					new LuiCheckbox({text: "Check me!"}).addEvent(LUI_EV_CLICK, function(_e) {
						oDemo.my_ui.alert({text: _e.get() ? "Checkbox in nested panel of scroll panel!" : ":("});
					}),
					new LuiPanel().addContent([
						new LuiText({value: "Nested panel 2.1"}),
						new LuiRow().addContent([
							new LuiSlider({value: 25, rounding: 1}),
							new LuiText({value: "Slide me!"}),
						]),
						new LuiPanel().addContent([
							new LuiText({value: "Nested panel 3.1"}),
							new LuiText({value: "Updateble text with binded variable below"}).setTooltip("Try to change login in first panel"),
							new LuiText().bindVariable(self, "demo_login")
						])
					]),
					new LuiPanel().addContent([
						new LuiText({value: "Nested panel 2.2"}),
						new LuiButton({text: "Change cached text"}).addEvent(LUI_EV_CLICK, function(_e) {
							_e.setText(_e.text == "Change cached text" ? "Cached text changed" : "Change cached text");
						}),
						new LuiPanel().addContent([
							new LuiText({value: "Nested panel 3.2"}),
							new LuiRow().addContent([
								new LuiImageButton({value: sLogoDemo, width: 56, height: 56}).addEvent(LUI_EV_CLICK, function(_e) {oDemo.changeImageButtonColor(_e)}),
								new LuiText({value: "Press me!"}),
							]),
							new LuiSurface({height: 100, name: "LuiSurface", alpha: 0.5, maintain_aspect: false}).addContent([
								new LuiText().set("LuiSurface example")
							])
						])
					])
				])
			])
		]);
		
	#endregion

	#region Add elements in tab_search
		
		// Function for search system
		filterElements = function() {
			with(oDemo) {
				// Hide all
				array_foreach(search_panel.getContent(), function(_elm) {
					_elm.hide();
				});
				// Filter
				var _filtered_elements = array_filter(search_panel.getContent(), function(_elm, _ind) {
					var _elm_name = _elm.text;
					var _search_string = input_search.get();
					var _founded = string_pos(string_lower(_search_string), string_lower(_elm_name));
					if _founded != 0 return true;
					return false;
				});
				// Show filtered elements
				for (var i = 0, n = array_length(_filtered_elements); i < n; ++i) {
					var _element = _filtered_elements[i];
					_element.show();
				}
			}
		}
		// Create search panel
		search_panel = new LuiPanel({name: "searchPanel", scroll_y: true});
		// Add random buttons to search panel
		for (var i = 1; i <= 10; i++) {
			var _btn_text = string(i) + ". " + choose("Aboba", "Microba", "Foo", "Bar", "Game maker!", "777", "123");
			search_panel.addContent([
				new LuiButton().setText(_btn_text).addEvent(LUI_EV_CLICK, function(_e) {
					_e.destroy();
				})
			]);
		}
		// Add other control elements
		input_search = new LuiInput({placeholder: "Search..."}).addEvent(LUI_EV_VALUE_UPDATE, function() {
			oDemo.filterElements();
		});
		panel_control = new LuiPanel();
		input_control = new LuiInput({placeholder: "new element name"});
		control_btn_add = new LuiButton({text: "Add element"}).addEvent(LUI_EV_CLICK, function() {
			var _button_name = oDemo.input_control.get();
			oDemo.input_control.set("");
			oDemo.search_panel.addContent([
				new LuiButton().setText(_button_name).addEvent(LUI_EV_CLICK, function(_e) {
					_e.destroy();
				})
			]);
			oDemo.filterElements();
		});
		control_btn_clear = new LuiButton().setText("Clear list").addEvent(LUI_EV_CLICK, function() {oDemo.search_panel.destroyContent()});
		panel_control.addContent([
			input_control,
			control_btn_add,
			control_btn_clear
		]);
		tab_search.addContent([
			new LuiRow().setFlexGrow(1).addContent([
				new LuiColumn().addContent([
					input_search,
					search_panel,
				]),
				panel_control
			])
		]);
		
	#endregion

	#region Add some sprites in tab_sprites
	
		spr_test_1 = new LuiImage({value: sCar, name: "sCar"}).addEvent(LUI_EV_CLICK, function(_e) {print($"Clicked on image {_e.name}!")});
		spr_test_2 = new LuiImage({value: sCar, maintain_aspect: false, name: "sCar_stretched"}).addEvent(LUI_EV_CLICK, function(_e) {print($"Clicked on image {_e.name}!")});
		spr_test_3 = new LuiImage({value: sHamburger, name: "sHamburger"}).addEvent(LUI_EV_CLICK, function(_e) {print($"Clicked on image {_e.name}!")});
		spr_test_4 = new LuiImage({value: sHamburger, maintain_aspect: false, name: "sHamburger_stretched"}).addEvent(LUI_EV_CLICK, function(_e) {print($"Clicked on image {_e.name}!")});
		tab_sprites.addContent([
			new LuiRow().setFlexGrow(1).addContent([
				spr_test_1, spr_test_2, spr_test_3, spr_test_4
			])
		]);
	
	#endregion

	#region Add info about me in tab_about
	
		sprite_limekys = new LuiImage({value: sLimekysAvatar, width: 64});
		text_about = new LuiText({value: "Hi, i am Limekys, and this is my UI system!"});
		sprite_discord = new LuiImageButton({value: sDiscord_64px, width: 64, height: 64}).setTooltip("My Discord server").addEvent(LUI_EV_CLICK, function() { url_open("https://discord.gg/3bfQdhDVkC"); });
		sprite_telegram = new LuiImageButton({value: sTelegram_64px, width: 64, height: 64}).setTooltip("My Telegram channel").addEvent(LUI_EV_CLICK, function() { url_open("https://t.me/+iOeTrZOG8QhiZTQ6"); });
		sprite_twitch = new LuiImageButton({value: sTwitch_64px, width: 64, height: 64}).setTooltip("My Twitch channel").addEvent(LUI_EV_CLICK, function() { url_open("https://www.twitch.tv/limekys"); });
		sprite_twitter = new LuiImageButton({value: sTwitter_64px, width: 64, height: 64}).setTooltip("My X (Twitter)").addEvent(LUI_EV_CLICK, function() { url_open("https://x.com/Limekys"); });
		sprite_vk = new LuiImageButton({value: sVkontakte_64px, width: 64, height: 64}).setTooltip("My VK group").addEvent(LUI_EV_CLICK, function() { url_open("https://vk.com/limekys_games"); });
		sprite_youtube = new LuiImageButton({value: sYoutube_64px, width: 64, height: 64}).setTooltip("My Youtube channel").addEvent(LUI_EV_CLICK, function() { url_open("https://www.youtube.com/@Limekys"); });
		sprite_donate = new LuiImageButton({value: sDonate, width: 64, height: 64}).setTooltip("Donate!").addEvent(LUI_EV_CLICK, function() { url_open("https://www.donationalerts.com/r/limekys"); });
		text_version = new LuiText({value: "LimeUI version: " + LIMEUI_VERSION}).setFlexGrow(1).setTextValign(fa_bottom).setTextHalign(fa_right);
		
		tab_about.addContent([
			new LuiRow({height: 64}).addContent([
				sprite_limekys, text_about
			]),
			new LuiRow().setFlexJustifyContent(flexpanel_justify.space_around).setFlexWrap(1).addContent([
				sprite_discord, sprite_telegram, sprite_twitch, sprite_twitter, sprite_vk, sprite_youtube, sprite_donate
			]),
			text_version
		]);
	
	#endregion

#endregion

// Create buttons to go another demo room
my_ui.addContent([
	new LuiRow().addContent([
		new LuiButton({text: "Next demo -->", width: "25%"}).alignRight().addEvent(LUI_EV_CLICK, function() {
			room_goto(rDemo2);
		})
	])
]);

// Compare cache modes on the opaque first panel.
render_benchmark_panel = my_panel;
render_benchmark_original_cache = render_benchmark_panel.cache_as_surface;
render_benchmark_mode = 0;
render_benchmark_label = "";
inventory_inspect_message = undefined;
render_benchmark_metrics = {};
render_benchmark_tree_us = 0;
render_benchmark_layout_us = 0;
render_benchmark_frames = 0;
render_benchmark_cache_us = 0;
render_benchmark_draw_us = 0;
render_benchmark_bakes = 0;
render_benchmark_result = "";
list_benchmark_panel = undefined;
list_benchmark_scroll = false;
list_benchmark_direction = -1;
list_benchmark_saved_alpha = undefined;

alarm[0] = 1;
