LIME_RESOLUTION.init();

// Create Dark style theme
self.demo_style_dark = new LuiStyle()
	.setRenderRegionOffset([1,1,1,3])	
	.setMinSize(32, 32)
	.setPaddingFor([0, 12, 0, 12], ["LuiInput"])
	.setPaddingFor([0, 16, 0, 16], ["LuiButton", "LuiToggleButton"])
	.setPaddingFor(16, ["LuiMessage", "LuiPanel", "LuiTab", "LuiWindow"])
	.setGapFor(16, ["LuiPanel", "LuiColumn", "LuiTab", "LuiWindow"])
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
	.setSounds(sndBasicClick);

// Modern theme from the main demo
self.demo_style_modern = new LuiStyle()
	.setPaddingFor([0, 16, 0, 16], ["LuiButton", "LuiToggleButton"])
	.setMinSize(32, 32)
	.setPaddingFor(16, ["LuiPanel", "LuiTab"])
	.setGapFor(16, ["LuiPanel", "LuiTab"])
	.setSymbolPassword("*")
	.setFonts(fModern, fModern, fDebug)
	.setSprites(sUI_Square_21r, sUI_Square_6r)
	.setSpriteCheckbox(sUI_button, sUI_checkbox_pin)
	.setSpriteToggleSwitch(sToggleSwitch, sToggleSwitchSlider)
	.setSpriteComboBoxArrow(sUI_ComboBoxArrow)
	.setSpriteRing(sRing, sRing)
	.setSpriteScrollSlider(sUI_Square_6r, sUI_Square_6r)
	.setColors(#393a44, merge_color(#393a44, c_white, 0.1), merge_color(#393a44, c_black, 0.2), #64d0b9)
	.setColorAccent(#64d0b9)
	.setColorHover(c_gray)
	.setColorText(#ffffff, #9a9daf)
	.setSounds(sndBasicClick);
	
self.my_ui = new LuiMain().setStyle(self.demo_style_dark);

// SHOWCASE STATE

self._showcase_surface = -1;
self._showcase_surface_views = [];
self._showcase_active_button = undefined;
self._showcase_bound_value = false;
self._showcase_benchmark = undefined;
self._showcase_stress_windows = [];
self._showcase_window_cache = undefined;

// PAGE HELPERS

self._showcaseText = function(_text, _height = 32) {
	return new LuiText({value: _text, height: _height, overflow: LUI_TEXT_OVERFLOW.WrapScale});
}

self._showcaseScrollRows = function(_panel, _width) {
	var _rows = [];
	for (var i = 1; i <= 12; i++) {
		array_push(_rows, new LuiButton({text: $"Scrollable row {i}", width: _width, height: 36}));
	}
	return _panel.addContent(_rows);
}

self._showcaseOpenPage = function(_button) {
	if self._showcase_active_button == _button return;
	if !is_undefined(self._showcase_active_button) {
		self._showcase_active_button.setColor(undefined);
	}
	self._showcase_active_button = _button;
	_button.setColor(#2A7567);

	var _page = _button.getData("page");
	var _content = self._showcase_content;
	if !is_undefined(self._showcase_benchmark) {
		self._showcase_benchmark.stop();
	}
	self._showcase_benchmark = undefined;
	if !is_undefined(self._showcase_window_cache) {
		self.my_ui._cache_probe = undefined;
		self._showcase_window_cache.window.destroy();
		self._showcase_window_cache = undefined;
	}
	for (var i = 0; i < array_length(self._showcase_stress_windows); i++) {
		self._showcase_stress_windows[i].destroy();
	}
	self._showcase_stress_windows = [];
	self._showcase_surface_views = [];
	_content.destroyContent();
	_content.scrollTo(undefined, 0, true);

	_content.addContent(self._showcaseText(_page.title, 46).setLocalStyle({color_text: #9BE7D5}));
	var _description = _page[$ "description"];
	if !is_undefined(_description) {
		_content.addContent(self._showcaseText(_description, 64));
	}
	_content.addContent(_page.build(id));
}

// SECTIONS

var _sections = [
	{group: "LAYOUT"},
	{
		title: "LuiBase",
		description: "The foundation of every element. Try named lookup, tags, custom data, visibility, and events.",
		build: function(_demo) {
			var _label = _demo._showcaseText("Tagged element", 40).setName("showcase_tagged").addTag("showcase-example");
			return [
				_label,
				new LuiButton({text: "Toggle visibility"}).setData("label", _label).addEvent(LUI_EV_CLICK, function(_e) {
					var _target = _e.getData("label");
					_target.setVisible(!_target.visible);
				}),
				new LuiButton({text: "Find by name and tag"}).addEvent(LUI_EV_CLICK, function(_e) {
					var _ui = _e.main_ui;
					var _target = _ui.getElement("showcase_tagged");
				var _count = array_length(_ui.getElementsByTag("showcase-example"));
				_ui.alert({text: $"Found {_target.name}. Tagged elements: {_count}."});
				})
			];
		}
	},
	{
		title: "LuiContainer",
		description: "Invisible containers arrange content. Rows can wrap, columns stack vertically, and absolute children anchor to edges.",
		build: function(_demo) {
			var _stack = new LuiColumn().setGap(16).addContent([
				_demo._showcaseText("Vertical stack"),
				new LuiBox({height: 32, color: #487AD9, alpha: 1}),
				new LuiBox({width: "50%", height: 32, color: #58BFA5, alpha: 1}).alignRight()
			]);
			var _row = new LuiRow().setGap(16).setFlexWrap(flexpanel_wrap.wrap).addContent([
				new LuiBox({width: 128, height: 48, color: #487AD9, alpha: 1}).setFlexShrink(1),
				new LuiBox({width: 128, height: 48, color: #58BFA5, alpha: 1}).setFlexShrink(1),
				new LuiBox({width: 128, height: 48, color: #BB85E8, alpha: 1}).setFlexShrink(1)
			]);
			var _anchor = new LuiPanel({height: 144}).addContent(
				new LuiAbsoluteContainer({x: 0, y: 0, r: 0, b: 0}).addContent(
					new LuiButton({text: "Bottom right", r: 12, b: 12, width: "80%", height: 40})
						.setMaxWidth(144).setPositionAbsolute()
				)
			);
			return [new LuiContainer().setGap(16).addContent([_stack, _demo._showcaseText("Wrapping row"), _row, _anchor])];
		}
	},
	{
		title: "LuiPanel",
		description: "Compare panels with vertical, horizontal, and two-axis scrolling. Drag the thumbs, use the wheel, or use Shift plus wheel to scroll horizontally.",
		build: function(_demo) {
			var _vertical = _demo._showcaseScrollRows(new LuiPanel({height: 224, scroll_y: true}), LUI_AUTO);
			var _horizontal = new LuiPanel({height: 104, scroll_x: true});
			var _item_width = 176;
			var _count = max(12, ceil(_demo.my_ui.width / _item_width) + 2);
			var _cards = [];
			for (var i = 1; i <= _count; i++) {
				array_push(_cards, new LuiButton({text: $"Item {i}", width: _item_width, height: 44}).setFlexShrink(0));
			}
			var _row_width = _count * _item_width + (_count - 1) * 16;
			_horizontal.addContent(new LuiRow({width: _row_width}).setGap(16).addContent(_cards));
			var _both = _demo._showcaseScrollRows(new LuiPanel({height: 224, scroll_x: true, scroll_y: true}), max(840, _demo.my_ui.width));
			return [
				_demo._showcaseText("Framed panel"), new LuiPanel({height: 96}).centerContent().addContent(_demo._showcaseText("No scrolling")),
				_demo._showcaseText("Vertical scrolling"), _vertical,
				_demo._showcaseText("Horizontal scrolling"), _horizontal,
				_demo._showcaseText("Both axes"), _both
			];
		}
	},
	{group: "CONTROLS"},
	{
		title: "LuiButton",
		description: "Press an action button, hover for a tooltip, or use Enter when focused. The disabled button ignores input.",
		build: function(_demo) {
			var _status = _demo._showcaseText("Activations: 0");
			var _button = new LuiButton({text: "Press me"}).setTooltip("Click or press Enter")
				.setData({status: _status, count: 0}).addEvent(LUI_EV_CLICK, function(_e) {
					var _count = _e.getData("count") + 1;
					_e.setData("count", _count);
					_e.getData("status").setText($"Activations: {_count}");
				});
			return [_button, new LuiButton({text: "Custom color and icon", color: #356C8C}).setIcon(sIconPalette, 0.5),
				new LuiButton({text: "Long label with padding", height: 48}).setMaxWidth(168).setIcon(sIconPalette, 0.5),
				new LuiButton({text: "Asymmetric padding", height: 56}).setMaxWidth(216).setPadding([20, 8, 4, 32]),
				new LuiButton({text: "Disabled"}).deactivate(), _status];
		}
	},
	{
		title: "LuiCheckbox",
		description: "A boolean control with a clickable label. Try the unchecked, checked, and disabled examples.",
		build: function(_demo) {
			return [
				new LuiCheckbox({text: "Unchecked", value: false}),
				new LuiCheckbox({text: "Checked", value: true}),
				new LuiCheckbox({text: "Disabled", value: true}).deactivate()
			];
		}
	},
	{
		title: "LuiToggleButton",
		description: "A button that keeps an on/off state. The accent color marks the active state.",
		build: function(_demo) {
			return [
				new LuiToggleButton({text: "Off initially", value: false}),
				new LuiToggleButton({text: "On initially", value: true}),
				new LuiToggleButton({text: "Disabled", value: true}).deactivate()
			];
		}
	},
	{
		title: "LuiToggleSwitch",
		description: "A horizontal on/off switch with an optional text label.",
		build: function(_demo) {
			return [
				new LuiToggleSwitch({text: "Off initially", value: false}),
				new LuiToggleSwitch({text: "On initially", value: true, icon_spacing: 16}),
				new LuiToggleSwitch({text: "Disabled", value: true}).deactivate()
			];
		}
	},
	{
		title: "LuiInput",
		description: "Enter text, try the numeric filter, and reveal or mask the password. The last field shows the incorrect state.",
		build: function(_demo) {
			var _password = new LuiInput({value: "limeui", is_masked: true, input_mode: LUI_INPUT_MODE.password});
			return [
				new LuiInput({placeholder: "Type up to 20 characters", max_length: 20}),
				new LuiInput({placeholder: "Digits only", input_mode: LUI_INPUT_MODE.numbers}),
				_password,
				new LuiToggleButton({text: "Reveal password"}).setData("field", _password).addEvent(LUI_EV_VALUE_UPDATE, function(_e) {
					_e.getData("field").setMasked(!_e.get());
				}),
				new LuiInput({value: "Invalid entry"}).setIncorrect(true),
				new LuiInput({value: "Disabled"}).deactivate()
			];
		}
	},
	{
		title: "LuiSlider",
		description: "Drag a slider, scroll over it, or press Enter on a focused slider and adjust with the arrow keys.",
		build: function(_demo) {
			return [
				_demo._showcaseText("Continuous"), new LuiSlider({height: 48, value: 35, rounding: 0}),
				_demo._showcaseText("Steps of 25"), new LuiSlider({height: 48, value: 25, rounding: 25, bar_height: 16}),
				_demo._showcaseText("Disabled"), new LuiSlider({height: 48, value: 75}).deactivate()
			];
		}
	},
	{
		title: "LuiComboBox",
		description: "Choose from 50 options to update the button label. Reopen the list to return to the selected option.",
		build: function(_demo) {
			var _picker = new LuiComboBox({placeholder: "Choose an option"});
			for (var i = 1; i <= 50; i++) {
				_picker.addItem(new LuiComboBoxItem({text: $"Option {i}"}));
			}
			return [
				_picker,
				new LuiButton({text: "Add bonus option"}).setData("picker", _picker).addEvent(LUI_EV_CLICK, function(_e) {
					var _menu = _e.getData("picker");
					if !is_undefined(_menu.getItem("bonus")) return;
					_menu.addItem(new LuiComboBoxItem({name: "bonus", text: "Bonus option"}));
				}),
				new LuiButton({text: "Remove bonus option"}).setData("picker", _picker).addEvent(LUI_EV_CLICK, function(_e) {
					_e.getData("picker").removeItem("bonus");
				}),
				new LuiComboBox({text: "Disabled"}).deactivate()
			];
		}
	},
	{
		title: "LuiDropdown",
		description: "Each menu button runs its own action. The dropdown title stays the same after use.",
		build: function(_demo) {
			var _status = _demo._showcaseText("Choose an action");
			var _menu = new LuiDropdown({text: "Actions"}).addItems([
				new LuiDropdownItem({text: "Set cooldown"}).setData("status", _status).addEvent(LUI_EV_CLICK, function(_e) {
					_e.getData("status").setText("Cooldown set");
				}),
				new LuiDropdownItem({text: "Clear cooldown"}).setData("status", _status).addEvent(LUI_EV_CLICK, function(_e) {
					_e.getData("status").setText("Cooldown cleared");
				})
			]);
			return [_menu, _status];
		}
	},
	{group: "DISPLAY"},
	{
		title: "LuiText",
		description: "Compare how the same label behaves in the same space with clipping, wrapping, scaling, and wrap plus scale.",
		build: function(_demo) {
			var _value = "The quick brown fox jumps over the lazy dog. Resize the game window to compare the overflow modes.";
			var _cases = [
				["Clip", LUI_TEXT_OVERFLOW.Clip],
				["Wrap", LUI_TEXT_OVERFLOW.Wrap],
				["Scale", LUI_TEXT_OVERFLOW.Scale],
				["WrapScale", LUI_TEXT_OVERFLOW.WrapScale]
			];
			var _examples = [];
			for (var i = 0; i < array_length(_cases); i++) {
				var _mode = _cases[i];
				array_push(_examples, _demo._showcaseText(_mode[0]));
				array_push(_examples, new LuiPanel({height: 70}).setMaxWidth(512).addContent(
					new LuiText({value: _value, overflow: _mode[1]}).setFullSize()
				));
			}
			return _examples;
		}
	},
	{
		title: "LuiBox",
		description: "A colored box with adjustable opacity and corner radius. It can also host other elements.",
		build: function(_demo) {
			return [
				new LuiBox({height: 72, color: #38758B, alpha: 1}).centerContent().addContent(_demo._showcaseText("Solid")),
				new LuiBox({height: 72, color: #38758B, alpha: 0.4}).centerContent().addContent(_demo._showcaseText("40% fill")),
				new LuiBox({height: 72, color: #38758B, alpha: 1, corner_radius: 16})
					.centerContent().addContent(_demo._showcaseText("16 px radius")),
				new LuiBox({height: 72, color: #38758B, alpha: 0.4, corner_radius: 64})
					.centerContent().addContent(_demo._showcaseText("64 px radius, clamped to fit"))
			];
		}
	},
	{
		title: "LuiImage",
		description: "Display a sprite with aspect ratio preserved, a stretched sprite, or a tinted transparent image.",
		build: function(_demo) {
			return [
				_demo._showcaseText("Original aspect"),
				new LuiImage({value: sHamburger, height: 112}).setMaxWidth(176),
				_demo._showcaseText("Stretched"),
				new LuiImage({value: sHamburger, height: 72, maintain_aspect: false}).setMaxWidth(224),
				_demo._showcaseText("Tinted at 60% opacity"),
				new LuiImage({value: sHamburger, height: 112, color: #93D7FC, alpha: 0.6}).setMaxWidth(176)
			];
		}
	},
	{
		title: "LuiImageButton",
		description: "An interactive sprite with focus and click support. Click either image to see its action.",
		build: function(_demo) {
			var _status = _demo._showcaseText("Click an image");
			return [
				new LuiImageButton({value: sHamburger, height: 92}).setMaxWidth(100).setTooltip("Hamburger")
					.setData("status", _status).addEvent(LUI_EV_CLICK, function(_e) {
						_e.getData("status").setText("Hamburger selected");
					}),
				new LuiImageButton({value: sBoxDemo, height: 92}).setMaxWidth(100).setTooltip("Box")
					.setData("status", _status).addEvent(LUI_EV_CLICK, function(_e) {
						_e.getData("status").setText("Box selected");
					}),
				new LuiImageButton({value: sLogoDemo, height: 92}).setMaxWidth(100).deactivate(),
				_status
			];
		}
	},
	{
		title: "LuiSurface",
		description: "Display a GameMaker surface at different sizes and opacities. The patterned source is rendered once and restored if it is lost.",
		build: function(_demo) {
			var _normal = new LuiSurface({height: 112}).setMaxWidth(224);
			var _stretch = new LuiSurface({height: 64, alpha: 0.55, maintain_aspect: false}).setMaxWidth(276);
			_demo._showcase_surface_views = [_normal, _stretch];
			return [_demo._showcaseText("Original aspect"), _normal, _demo._showcaseText("Stretched at 55% opacity"), _stretch];
		}
	},
	{
		title: "LuiProgressBar",
		description: "A linear indicator for a bounded value. Drag the slider to update the bar through a value-change event.",
		build: function(_demo) {
			var _bar = new LuiProgressBar({height: 48, value: 40, rounding: 1, display_value: true});
			return [
				_bar,
				new LuiSlider({height: 48, value: 40, rounding: 1}).setData("progress", _bar).addEvent(LUI_EV_VALUE_UPDATE, function(_e) {
					_e.getData("progress").set(_e.get());
				}),
				new LuiProgressBar({height: 48, value: 100, color: #629AE5})
			];
		}
	},
	{
		title: "LuiProgressRing",
		description: "A circular progress indicator. Compare an empty ring, a partially filled ring, and a complete ring.",
		build: function(_demo) {
			return [new LuiRow().setGap(16).setFlexWrap(flexpanel_wrap.wrap).addContent([
				new LuiProgressRing({width: 100, height: 100, value: 0, display_value: true}).setFlexShrink(1),
				new LuiProgressRing({width: 100, height: 100, value: 65, color: #69BAEB, display_value: true}).setFlexShrink(1),
				new LuiProgressRing({width: 100, height: 100, value: 100, display_value: true}).setFlexShrink(1)
			])];
		}
	},
	{group: "WIDGETS"},
	{
		title: "LuiTabs",
		description: "The default tabs sit flush. The Modern theme below uses 16 pixels between tabs. Add or remove a page in the first example.",
		build: function(_demo) {
			var _overview = new LuiTab({name: "overview", text: "Overview"}).addContent(_demo._showcaseText("Overview page"));
			var _controls = new LuiTab({name: "controls", text: "Controls"}).addContent(new LuiCheckbox({text: "Inside a tab"}));
			var _tabs = new LuiTabs({height: 168, tab_height: 38, scroll_y: true}).addTabs([_overview, _controls]);
			var _modern_tabs = new LuiTabs({height: 168, scroll_y: true})
				.setStyle(_demo.demo_style_modern).setTabHeight(48).setTabIndent(16).addTabs([
					new LuiTab({text: "Overview"}).addContent(_demo._showcaseText("Modern overview")),
					new LuiTab({text: "Controls"}).addContent(new LuiCheckbox({text: "Inside a Modern tab"}))
				]);
			return [
				_tabs,
				new LuiButton({text: "Add page"}).setData("tabs", _tabs).addEvent(LUI_EV_CLICK, function(_e) {
					var _owner = _e.getData("tabs");
					if !is_undefined(_owner.getTab("extra")) return;
					_owner.addTab(new LuiTab({name: "extra", text: "Extra"}).addContent(new LuiText({value: "Added at runtime", height: 40})));
					_owner.switchTab("extra");
				}),
				new LuiButton({text: "Remove extra page"}).setData("tabs", _tabs).addEvent(LUI_EV_CLICK, function(_e) {
					_e.getData("tabs").removeTab("extra");
				}),
				_demo._showcaseText("Modern theme"),
				_modern_tabs
			];
		}
	},
	{
		title: "LuiWindow",
		description: "Drag and resize a floating window. Open the cached test window to see which interactions redraw its surface.",
		build: function(_demo) {
			var _status = _demo._showcaseText("Open the cached test window to see bake counts.", 52);
			var _direct = new LuiButton({text: "Open window", width: 144}).setFlexShrink(1).addEvent(LUI_EV_CLICK, function(_e) {
				var _ui = _e.main_ui;
				var _window = new LuiWindow({title: "Showcase window", x: _ui.width * 0.35, y: _ui.height * 0.25,
					width: 360, height: 260, min_width: 240, min_height: 160, scroll_y: true, allow_resize: true});
				_window.addContent([
					new LuiText({value: "Drag the title or resize from the corner.", height: 42, overflow: LUI_TEXT_OVERFLOW.WrapScale}),
					new LuiInput({placeholder: "Window input"}),
					new LuiCheckbox({text: "A control inside the window"}),
					new LuiButton({text: "Show modal alert"}).addEvent(LUI_EV_CLICK, function(_e) {
						_e.main_ui.alert({text: "This alert is modal. The window stays open."});
					})
				]);
				_ui.addContent(_window);
			});
			var _cached = new LuiButton({text: "Open cached test window", width: 232}).setFlexShrink(1)
				.setData({demo: _demo, status: _status})
				.addEvent(LUI_EV_CLICK, function(_e) {
					var _demo = _e.getData("demo");
					var _check = _demo._showcase_window_cache;
					if !is_undefined(_check) && !_check.window.is_destroyed return;

					var _ui = _e.main_ui;
					var _window = new LuiWindow({title: "Cached window test", x: max(0, _ui.width - 380), y: _ui.height * 0.25,
						width: 360, height: 320, min_width: 240, min_height: 180, scroll_y: true, allow_resize: true});
					var _count = _demo._showcaseText("Clicks 0").setData("clicks", 0).setFlexShrink(0);
					var _button = new LuiButton({text: "Hover or click"}).setData("counter", _count).setFlexShrink(0)
						.addEvent(LUI_EV_CLICK, function(_element) {
							var _counter = _element.getData("counter");
							var _clicks = _counter.getData("clicks") + 1;
							_counter.setData("clicks", _clicks).setText($"Clicks {_clicks}");
						});
					_window.addContent([
						_button, _count,
						new LuiInput({placeholder: "Type here"}).setFlexShrink(0),
						new LuiCheckbox({text: "Toggle checkbox"}).setFlexShrink(0)
					]);
					for (var i = 1; i <= 12; i++) {
						_window.addContent(new LuiButton({text: $"Scroll row {i}", height: 36}).setFlexShrink(0));
					}
					_window.setCacheAsSurface(true);
					_ui.addContent(_window);
					_demo._showcase_window_cache = {
						window: _window, status: _e.getData("status"), metrics: {cache_bake_target: _window},
						first: 0, rebaked: 0, recreated: 0, x: _window.x, y: _window.y,
						drag_moves: 0, drag_reuses: 0, reason: undefined, source: undefined, logged_causes: {},
						layout_revision: _ui._layout_revision
					};
					_ui._cache_probe = _demo._showcase_window_cache;
				});
			return [new LuiRow().setGap(8).setFlexWrap(flexpanel_wrap.wrap).addContent([_direct, _cached]), _status];
		}
	},
	{
		title: "LuiMessage",
		description: "Alerts block input behind them. Compare the default blur with a dim backdrop and custom dialog content.",
		build: function(_demo) {
			return [
				new LuiButton({text: "Open blurred alert"}).addEvent(LUI_EV_CLICK, function(_e) {
					_e.main_ui.alert({text: "A modal alert with the default backdrop blur."});
				}),
				new LuiButton({text: "Open custom dialog"}).addEvent(LUI_EV_CLICK, function(_e) {
					_e.main_ui.alert({backdrop_blur: 0, button_text: "Done", content: [
						new LuiText({value: "Custom dialog content", height: 40}),
						new LuiCheckbox({text: "Interactive content"})
					]});
				})
			];
		}
	},
	{group: "FRAMEWORK"},
	{
		title: "LuiStyle",
		description: "Styles inherit through the tree. A local override can change one element and a class rule can style matching elements.",
		build: function(_demo) {
			var _theme = new LuiStyle(_demo.demo_style_dark)
				.setColorAccent(#8557B2).setMinSizeFor(48, 48, ["LuiToggleButton"]);
			return [
				new LuiPanel().setStyle(_theme).setPadding(12).setGap(16).addContent([
					new LuiToggleButton({text: "Class minimum and inherited accent", value: true}),
					new LuiToggleButton({text: "Local accent override", value: true}).setLocalStyle({color_accent: #2A7567})
				]),
				_demo._showcaseText("The surrounding showcase keeps its own theme.")
			];
		}
	},
	{
		title: "Layout spacing",
		description: "Margin goes outside an element. Border reserves layout space. Padding insets content. Gap separates children. Use the spacing diagnostics to see each edge.",
		build: function(_demo) {
			var _first = new LuiButton({text: "First child", width: "70%", height: 64}).setMargin(8).setPadding(8);
			var _panel = new LuiPanel().setBorder(8).setPadding(16).setGap(16).addContent([
				_first,
				new LuiButton({text: "Right-aligned child", width: "70%", height: 40})
					.setMargin([0, 16, 0, 0]).alignRight()
			]);
			var _values = _demo._showcaseText("Panel: border 8, padding 16. First child: margin 8, padding 8.", 48);
			var _toggle = new LuiToggleButton({text: "Use per-side values"})
				.setData({panel: _panel, first: _first, label: _values})
				.addEvent(LUI_EV_VALUE_UPDATE, function(_e) {
					var _per_side = _e.get();
					_e.getData("panel").setBorder(_per_side ? [8, 16, 32, 8] : 8)
						.setPadding(_per_side ? [16, 8, 16, 32] : 16);
					_e.getData("first").setMargin(_per_side ? [8, 16, 8, 32] : 8)
						.setPadding(_per_side ? [32, 8, 0, 16] : 8);
					var _summary = _per_side
						? "T/R/B/L. Panel border [8, 16, 32, 8], padding [16, 8, 16, 32]. First child margin [8, 16, 8, 32], padding [32, 8, 0, 16]."
						: "Panel: border 8, padding 16. First child: margin 8, padding 8.";
					_e.getData("label").setText(_summary);
				});
			var _gap = new LuiSlider({value: 16, min_value: 0, max_value: 64, rounding: 1, height: 44})
				.setData("panel", _panel).addEvent(LUI_EV_VALUE_UPDATE, function(_e) {
					_e.getData("panel").setGap(_e.get());
				});

			var _theme = new LuiStyle()
				.setFonts(fDemo, fDemo, fDebug)
				.setSprites(sUI_panel, sUI_button, sUI_panel_border, sUI_button_border)
				.setColors(#393C4F, #393C4F)
				.setColorText(c_white)
				.setBorderFor([8, 8, 16, 8], ["LuiPanel"])
				.setPaddingFor([8, 16, 32, 8], ["LuiPanel"])
				.setGapFor(8, ["LuiPanel"])
				.setMarginFor([0, 8, 0, 16], ["LuiButton"])
				.setPaddingFor([0, 16, 0, 16], ["LuiButton"]);
			var _themed_panel = new LuiPanel({height: 148, scroll_y: true}).setStyle(_theme);
			for (var i = 1; i <= 5; i++) {
				var _row = new LuiButton({text: $"Themed row {i}", width: "85%", height: 36});
				if i == 2 {
					_row.setMargin([0, 8, 0, 32]);
				}
				_themed_panel.addContent(_row);
			}

			return [
				_demo._showcaseText("Uniform and per-side spacing"),
				_toggle, _values, _panel,
				_demo._showcaseText("Gap between children (0-64 px)"), _gap,
				_demo._showcaseText("Class rules inside a scrollable panel"),
				_demo._showcaseText("The panel and rows get their spacing from the theme. Row 2 overrides its margin locally. Scroll down to check the bottom padding.", 52),
				_themed_panel
			];
		}
	},
	{
		title: "LuiLayer",
		description: "A cached layer composites its children together. Change the group opacity and compare the overlapping shapes.",
		build: function(_demo) {
			var _stage = new LuiPanel({height: 176}).setMaxWidth(224);
			var _layer = new LuiLayer({x: 0, y: 0, r: 0, b: 0});
			_layer.addContent([
				new LuiBox({x: 24, y: 24, width: "58%", height: 96, color: #4D83D1, alpha: 1})
					.setMaxWidth(120).setPositionAbsolute(),
				new LuiBox({r: 24, y: 48, width: "58%", height: 96, color: #63BD9A, alpha: 1})
					.setMaxWidth(120).setPositionAbsolute()
			]);
			_stage.addContent(_layer);
			return [
				_stage,
				new LuiToggleButton({text: "Half opacity"}).setData("layer", _layer).addEvent(LUI_EV_VALUE_UPDATE, function(_e) {
					_e.getData("layer").visual_alpha = _e.get() ? 0.5 : 1;
				})
			];
		}
	},
	{
		title: "LuiTween",
		description: "Animate visual properties with easing. The sample rotates and fades while its Flex layout stays fixed.",
		build: function(_demo) {
			var _image = new LuiImage({value: sBoxDemo, height: 100}).setMaxWidth(100).alignCenter().setCacheAsSurface(true);
			return [
				new LuiPanel({height: 168}).centerContent().addContent(_image),
				new LuiButton({text: "Play animation"}).setData("image", _image).addEvent(LUI_EV_CLICK, function(_e) {
					var _target = _e.getData("image");
					_e.main_ui.animate(_target, "visual_angle", _target.visual_angle + 180, 0.5, luiEaseOutBack);
					_e.main_ui.animate(_target, "visual_alpha", _target.visual_alpha > 0.75 ? 0.5 : 1, 0.35);
				})
			];
		}
	},
	{
		title: "Materials and masks",
		description: "A shader can tint an element or mask a whole group. Compare the original sprite, grayscale, and a circular mask.",
		build: function(_demo) {
			var _gray = new LuiImage({value: sBackground1});
			if shader_is_compiled(shd_lui_grayscale) {
				var _material = luiMaterial(shd_lui_grayscale, function(_element, _material) {
					shader_set_uniform_f(_material.amount_uniform, 1);
				});
				_material.amount_uniform = shader_get_uniform(shd_lui_grayscale, "u_amount");
				if _material.amount_uniform != -1 {
					_gray.setMaterial(_material);
				}
			}
			var _mask = new LuiContainer()
				.addContent(new LuiImage({value: sBackground1}).setFullSize())
				.setMaterial(luiMaskMaterial(shd_lui_mask, spr_mask_circle));
			var _examples = [
				{title: "Original", image: new LuiImage({value: sBackground1})},
				{title: "Grayscale shader", image: _gray},
				{title: "Sprite mask", image: _mask}
			];
			var _cards = [];
			for (var i = 0; i < array_length(_examples); i++) {
				var _example = _examples[i];
				var _image = _example.image.setMaxWidth(200).setMaxHeight(200);
				flexpanel_node_style_set_aspect_ratio(_image.flex_node, 1);
				var _title = _demo._showcaseText(_example.title).setTextHalign(fa_center).setLocalStyle({color_text: #253244});
				var _card = new LuiBox({color: #E8EEF4, alpha: 1, corner_radius: 32})
					.setMaxWidth(250).setPadding(16).setGap(8).centerContent().addContent([_title, _image]);
				array_push(_cards, _card);
			}
			return _cards;
		}
	},
	{
		title: "Events and bindings",
		description: "The checkbox and switch share a bound value. Right-click the event target to see a routed pointer event reach its parent.",
		build: function(_demo) {
			_demo._showcase_bound_value = false;
			var _status = _demo._showcaseText("No pointer event yet");
			var _panel = new LuiPanel().setPadding([64, 16, 64, 16]).setData("status", _status)
				.addEvent(LUI_EV_POINTER_CLICK, function(_e, _data) {
					var _button = _data.button == mb_right ? "Right" : "Left";
					_e.getData("status").setText($"{_button} click from {_data.target.name}");
				});
			_panel.addContent(new LuiButton({name: "showcase_event_target", text: "Left-click or right-click"}));
			return [
				new LuiCheckbox({text: "Shared setting"}).bindVariable(_demo, "_showcase_bound_value"),
				new LuiToggleSwitch({text: "Same setting"}).bindVariable(_demo, "_showcase_bound_value"),
				_panel, _status
			];
		}
	},
	{
		title: "LuiMain",
		description: "The root fits the GUI and coordinates input, shortcuts, and diagnostics. Use the arrow keys, Enter, K, or F7 to try them.",
		build: function(_demo) {
			var _status = _demo._showcaseText("Waiting for input");
			return [
				new LuiButton({text: "Activate with K"}).setShortcut(ord("K")).setData("status", _status).addEvent(LUI_EV_CLICK, function(_e) {
					_e.getData("status").setText("Shortcut button activated");
				}),
				new LuiButton({text: "Move focus here with arrows"}).setData("status", _status).addEvent(LUI_EV_CLICK, function(_e) {
					_e.getData("status").setText("Second button activated");
				}),
				new LuiButton({text: "Cycle diagnostic overlay"}).addEvent(LUI_EV_CLICK, function(_e) {
					_e.main_ui.nextDebugMode();
				}),
				new LuiButton({text: "Toggle hit-test grid"}).addEvent(LUI_EV_CLICK, function(_e) {
					_e.main_ui.toggleDebugGrid();
				}),
				_status,
				_demo._showcaseText("In the advanced overlay, use Page Up and Page Down to inspect overlapping elements.", 54)
			];
		}
	},
	{group: "TESTS"},
	{
		title: "Stress test",
		description: "Scroll through 1,000 mixed samples, benchmark moving windows, or compare their rendering with and without a cache. Press Esc to stop a benchmark.",
		build: function(_demo) {
			return demoBuildShowcaseStressTest(_demo);
		}
	},
	{
		title: "Benchmark",
		description: "Scroll through 1,000 elements per type over 180 frames. Profile scroll compares viewports and logs screen grid and cache timings. Keep the preview in view.",
		build: function(_demo) {
			var _benchmark = new DemoShowcaseScrollBenchmark(_demo);
			_demo._showcase_benchmark = _benchmark;
			return _benchmark.page;
		}
	},
	{group: "PROJECT"},
	{
		title: "About",
		build: function(_demo) {
			var _links = [
				{sprite: sDiscord_64px, tooltip: "My Discord server", url: "https://discord.gg/3bfQdhDVkC"},
				{sprite: sTelegram_64px, tooltip: "My Telegram channel", url: "https://t.me/+iOeTrZOG8QhiZTQ6"},
				{sprite: sTwitch_64px, tooltip: "My Twitch channel", url: "https://www.twitch.tv/limekys"},
				{sprite: sTwitter_64px, tooltip: "My X (Twitter)", url: "https://x.com/Limekys"},
				{sprite: sVkontakte_64px, tooltip: "My VK group", url: "https://vk.com/limekys_games"},
				{sprite: sYoutube_64px, tooltip: "My Youtube channel", url: "https://www.youtube.com/@Limekys"},
				{sprite: sDonate, tooltip: "Donate!", url: "https://www.donationalerts.com/r/limekys"}
			];
			var _buttons = new LuiRow().setGap(16).setFlexWrap(flexpanel_wrap.wrap);
			for (var i = 0; i < array_length(_links); i++) {
				var _link = _links[i];
				var _button = new LuiImageButton({value: _link.sprite, width: 64, height: 64})
					.setFlexShrink(0).setTooltip(_link.tooltip).setData("url", _link.url)
					.addEvent(LUI_EV_CLICK, function(_e) {
						url_open(_e.getData("url"));
					});
				_buttons.addContent(_button);
			}
			return [
				new LuiRow({height: 64}).setGap(16).addContent([
					new LuiImage({value: sLimekysAvatar, width: 64, height: 64}).setFlexShrink(0),
					_demo._showcaseText("Hi, i am Limekys, and this is my UI system!", 64)
				]),
				_buttons,
				_demo._showcaseText("LimeUI version: " + LIMEUI_VERSION).setTextHalign(fa_right)
			];
		}
	}
];

// ROOT LAYOUT

var _layout = new LuiRow().setFullSize();
var _sidebar = new LuiPanel({width: "20%", height: "100%", min_width: 220, scroll_y: true}).setFlexShrink(0);
self._showcase_content = new LuiPanel({width: "80%", height: "100%", min_width: 0, scroll_y: true}).setFlexShrink(1);
_sidebar.setPadding(8).setGap(4).setLocalStyle({color_primary: #272C3A});
self._showcase_content.setPadding(20).setLocalStyle({color_primary: #343A4A});
self.my_ui.addContent(_layout);
_layout.addContent([_sidebar, self._showcase_content]);

var _menu = [self._showcaseText("LimeUI Showcase", 42)];
var _first_button = undefined;
for (var i = 0; i < array_length(_sections); i++) {
	var _entry = _sections[i];
	if !is_undefined(_entry[$ "group"]) {
		array_push(_menu, self._showcaseText(_entry.group, 28).setLocalStyle({color_text: #9BE7D5}));
		continue;
	}

	var _button = new LuiButton({text: _entry.title, height: 38, min_width: 0}).setTooltip(_entry.title)
		.setData({demo: id, page: _entry}).addEvent(LUI_EV_CLICK, function(_e) {
			_e.getData("demo")._showcaseOpenPage(_e);
		});
	array_push(_menu, _button);
	if is_undefined(_first_button) {
		_first_button = _button;
	}
}
_sidebar.addContent(_menu);
self._showcaseOpenPage(_first_button);

self.my_ui.bindShortcut(vk_f7, function(_ui) {
	_ui.nextDebugMode();
});
