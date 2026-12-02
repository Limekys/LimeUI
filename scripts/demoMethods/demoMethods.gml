///@desc Builds the inventory screen in the supplied demo tab.
///@arg {Struct} _tab Inventory tab
function demoBuildInventory(_tab) {
	var _catalog = [
		{name: "Wayfarer Key", sprite: sIconKey, description: "Opens supply lockers along the old trade road."},
		{name: "Supply Crate", sprite: sBoxDemo, description: "Holds spare tools and rations for a long expedition."},
		{name: "Trail Rations", sprite: sHamburger, description: "A packed meal for the next stop on the route."},
		{name: "Scout Rover", sprite: sCar, description: "A compact vehicle for scouting unmarked routes."},
		{name: "Survey Dial", sprite: sIconPalette, description: "A navigation aid calibrated for rough terrain."},
		{name: "Field Notes", sprite: sIconInfo, description: "A set of observations from earlier expeditions."},
		{name: "Route Marker", sprite: sIconHome, description: "Marks a safe place to regroup after sundown."},
		{name: "Signal Lens", sprite: sIconSearch, description: "Focuses light for long-distance signals."}
	];
	var _tiers = [
		{name: "Common", color: #90A7B5},
		{name: "Uncommon", color: #60C9B0},
		{name: "Rare", color: #77A4EB},
		{name: "Epic", color: #C29AE8}
	];
	var _locked_material = undefined;
	if shader_is_compiled(shd_lui_grayscale) {
		var _amount_uniform = shader_get_uniform(shd_lui_grayscale, "u_amount");
		if _amount_uniform >= 0 {
			_locked_material = luiMaterial(shd_lui_grayscale, function(_element, _material) {
				shader_set_uniform_f(_material.amount_uniform, 1);
			}, true);
			_locked_material.amount_uniform = _amount_uniform;
		}
	}

	var _portrait = new LuiBox({width: 72, height: 72, color: #47637D, alpha: 1})
		.setPadding(8).setFlexShrink(0).setMouseIgnore();
	var _portrait_material = luiMaskMaterial(shd_lui_mask, spr_mask_circle);
	_portrait.setMaterial(_portrait_material);

	var _grid = new LuiPanel({scroll_y: true}).setGap(8);
	var _details_panel = new LuiPanel().setPadding(12).setGap(6).setCacheAsSurface(true);
	var _details = {
		selected: undefined,
		icon: new LuiImage({height: 56}).setMouseIgnore(),
		title: new LuiText({height: 28, overflow: LUI_TEXT_OVERFLOW.Scale}).setMouseIgnore(),
		summary: new LuiText({height: 24}).setMouseIgnore(),
		description: new LuiText({height: 56, text_valign: fa_top, overflow: LUI_TEXT_OVERFLOW.WrapScale}).setMouseIgnore()
	};
	_portrait.addContent(_details.icon);
	var _portrait_row = new LuiRow({height: 72}).setFlexJustifyContent(flexpanel_justify.center).addContent(_portrait);
	var _inspect = new LuiButton({text: "Inspect", height: 40}).setData("details", _details);
	_inspect.addEvent(LUI_EV_CLICK, function(_e) {
		var _selected = _e.getData("details").selected;
		if is_undefined(_selected) return;

		var _item = _selected.getData("item");
		var _status = _item.locked ? "Locked" : $"Qty {_item.quantity}";
		var _slots = [];
		for (var i = 1; i <= 24; i++) {
			array_push(_slots, new LuiComboBoxItem({text: $"Slot {i}"}));
		}
		var _slot_picker = new LuiComboBox({placeholder: "Preview storage slot...", height: 36})
			.setCacheAsSurface(true).addItems(_slots);
		oDemo.inventory_inspect_message = _e.main_ui.alert({
			width: 360,
			alpha: 0.65,
			button_text: "Close",
			content: [
				new LuiText({value: _item.name, height: 36, text_halign: fa_center, overflow: LUI_TEXT_OVERFLOW.Scale}).setMouseIgnore(),
				new LuiImage({value: _item.sprite, height: 120}).setMouseIgnore(),
				new LuiText({value: $"{_item.tier}  |  {_status}", height: 28, text_halign: fa_center})
					.setLocalStyle({color_text: _item.color}).setMouseIgnore(),
				new LuiText({value: _item.description, height: 56, text_halign: fa_center, overflow: LUI_TEXT_OVERFLOW.WrapScale}).setMouseIgnore(),
				_slot_picker,
				new LuiButton({text: "About rarity", height: 36}).addEvent(LUI_EV_CLICK, function(_button) {
					_button.main_ui.alert({
						text: "A colored border indicates item rarity. Locked items can still be inspected.",
						width: 360,
						button_text: "Back"
					});
				})
			]
		});
	});
	_details_panel.addContent([_details.title, _details.summary, _inspect, _portrait_row, _details.description]);

	var _card_height = 116;
	for (var i = 0; i < array_length(_tiers); i++) {
		var _tier = _tiers[i];
		for (var _start = 0; _start < array_length(_catalog); _start += 4) {
			var _cards = [];
			for (var _column = 0; _column < 4; _column++) {
				var _entry = _catalog[_start + _column];
				var _item = {
					name: _entry.name,
					sprite: _entry.sprite,
					description: _entry.description,
					tier: _tier.name,
					color: _tier.color,
					locked: _column == 3,
					quantity: 1 + ((_start + _column + i * 3) mod 9)
				};
				var _card_status = _item.locked ? "Locked" : $"x{_item.quantity}";
				var _card = new LuiPanel({height: _card_height}).setPadding(5).setGap(3).setFlexGrow(1)
					.setLocalStyle({color_primary: #24374A, color_border: _item.color, color_text: #E6EFF8, sprite_panel_border: sUI_panel_border})
					.setData("item", _item).setData("details", _details)
					.addContent([
						new LuiImage({value: _item.sprite, height: 42}).setMouseIgnore(),
						new LuiText({value: _item.name, height: 18, text_halign: fa_center, overflow: LUI_TEXT_OVERFLOW.Scale}).setMouseIgnore(),
						new LuiText({value: _card_status, height: 30, text_halign: fa_center, overflow: LUI_TEXT_OVERFLOW.Scale}).setMouseIgnore()
							.setLocalStyle({color_text: _item.color})
					])
					.addEvent(LUI_EV_CLICK, function(_e) {
						demoSelectInventoryItem(_e);
					});
				if _item.locked && !is_undefined(_locked_material) {
					_card.setMaterial(_locked_material);
				}
				if is_undefined(_details.selected) {
					demoSelectInventoryItem(_card);
				}
				array_push(_cards, _card);
			}
			_grid.addContent(new LuiRow({height: _card_height}).setGap(8).setFlexShrink(0).addContent(_cards));
		}
	}

	var _sidebar = new LuiPanel({scroll_y: true}).addContent(_details_panel);
	var _layout = new LuiRow().setGap(10).setFlexGrow(1).addContent([_grid, _sidebar, [0.68, 0.32]]);
	_tab.addContent(_layout);
	_layout.addEvent(LUI_EV_SHOW, function(_e) {
		_e.visual_alpha = 0;
		_e.visual_y = 10;
		_e.main_ui.animate(_e, "visual_alpha", 1, 0.24);
		_e.main_ui.animate(_e, "visual_y", 0, 0.24);
	});
}

///@desc Highlights the selected card and updates the inventory details.
///@arg {Struct} _card Inventory card
function demoSelectInventoryItem(_card) {
	var _details = _card.getData("details");
	if _details.selected == _card return;

	if !is_undefined(_details.selected) {
		var _previous = _details.selected;
		_previous.setLocalStyle({color_primary: #24374A, color_border: _previous.getData("item").color});
	}

	var _item = _card.getData("item");
	_details.selected = _card;
	_card.setLocalStyle({color_primary: #47637D, color_border: #F5D594});
	_details.icon.setSprite(_item.sprite);
	_details.title.setText(_item.name);
	var _status = _item.locked ? "Locked" : $"Qty {_item.quantity}";
	_details.summary.setText($"{_item.tier}  |  {_status}").setLocalStyle({color_text: _item.color});
	_details.description.setText(_item.description);
}

///@desc Adds a fixed workload to the benchmark tab and returns its scroll panel.
///@arg {Struct} _tab Benchmark tab
///@return {Struct} Panel containing the benchmark rows
function demoBuildListBenchmark(_tab) {
	var _rows = array_create(1000);
	for (var i = 0; i < array_length(_rows); i++) {
		_rows[i] = new LuiButton({text: "Benchmark row", height: 32}).setFlexShrink(0);
	}
	var _panel = new LuiPanel({scroll_y: true}).setGap(0).addContent(_rows);
	_tab.addContent(_panel);
	return _panel;
}

///@desc Checks root-local IDs, registration, element counts and draw order.
///@arg {Struct} _style Demo style
function demoCheckRootIsolation(_style) {
	var _a = new LuiMain().setStyle(_style);
	var _b = new LuiMain().setStyle(_style);
	var _first = new LuiBox({name: "shared"});
	var _second = new LuiBox({name: "shared"});
	_a.addContent(_first);
	_b.addContent(_second);
	var _valid = _first.element_id == _second.element_id && _first.z == _second.z
		&& _a.getElement("shared") == _first && _b.getElement("shared") == _second
		&& _a.element_count == 2 && _b.element_count == 2;
	_first.setDepth(100).bringToFront();
	_a.destroy();
	var _next = new LuiBox();
	_b.addContent(_next);
	_valid = _valid && _a.element_count == 0 && _b.element_count == 3
		&& _b.getElement("shared") == _second && _next.element_id == _second.element_id + 1
		&& _next.z == _second.z + 1;
	_b.destroy();
	show_debug_message("LimeUI root isolation: " + (_valid && _b.element_count == 0 ? "PASS" : "FAIL"));
}

///@desc Checks content routing and destruction for composite widgets.
///@arg {Struct} _ui Demo UI root
function demoCheckContentContracts(_ui) {
	var _tab = new LuiTab({text: "Contract check"});
	var _tabs = new LuiTabs({scroll_y: true}).addTab(_tab);
	var _window = new LuiWindow({width: 300, height: 300, scroll_x: true, scroll_y: true, allow_resize: true});
	var _plain_area = new LuiScrollArea();
	var _scroll_area = new LuiScrollArea({scroll_x: true, scroll_y: true});
	var _fixtures = [new LuiPanel(), new LuiPanel({scroll_y: true}), _window, _tab, _plain_area, _scroll_area];
	var _passed = true;

	for (var i = 0, n = array_length(_fixtures); i < n; i++) {
		var _widget = _fixtures[i];
		var _first = new LuiBox();
		var _last = new LuiBox();
		var _direct = new LuiBox();
		_widget.addContent(_first).addContentDirect(_direct);
		_ui.addContent(_widget == _tab ? _tabs : _widget);
		_widget.addContent(_last);

		var _container = _widget.getContainer();
		var _direct_is_content = _container == _widget;
		var _content = _widget.getContent();
		var _valid = _first.parent == _container && _last.parent == _container && _direct.parent == _widget
			&& _widget.getFirst() == _first && _widget.getLast() == _last
			&& array_contains(_content, _direct) == _direct_is_content;
		_widget.destroyContent();
		_valid = _valid && _first.is_destroyed && _last.is_destroyed
			&& _direct.is_destroyed == _direct_is_content && array_length(_widget.getContent()) == 0;
		if _widget == _window {
			var _handle = _window.resizer;
			_valid = _valid && !_window.window_header.is_destroyed && !_window.window_container.is_destroyed
				&& is_instanceof(_window.window_container, LuiScrollArea)
				&& !is_undefined(_handle) && _handle.parent == _window && _handle.z > _window.window_container.z;
			_window.setAllowResize(false);
			_valid = _valid && !is_undefined(_handle) && _handle.is_destroyed && is_undefined(_window.resizer);
			_window.setAllowResize(true);
			_valid = _valid && !is_undefined(_window.resizer) && _window.resizer != _handle;
		}
		if _widget == _plain_area {
			_valid = _valid && _direct_is_content && _plain_area.ignore_mouse && is_undefined(_plain_area.step);
		}
		if _widget == _scroll_area {
			_valid = _valid && !_direct_is_content && !_scroll_area.ignore_mouse
				&& _container._scroll_owner == _scroll_area && _scroll_area._scroll_bar_x.parent == _scroll_area
				&& _scroll_area._scroll_bar_y.parent == _scroll_area
				&& is_instanceof(_scroll_area._scroll_bar_x.getFirst(), LuiScrollThumb)
				&& is_instanceof(_scroll_area._scroll_bar_y.getFirst(), LuiScrollThumb);
		}
		if _widget == _tab {
			_tabs.destroyContent();
			_valid = _valid && _tab.is_destroyed && !_tabs.tabs_header.is_destroyed
				&& is_instanceof(_tabs._pages_host, LuiScrollArea) && !_tabs._pages_host.is_destroyed
				&& array_length(_tabs.tabs) == 0 && is_undefined(_tabs.active_tab);
			_tabs.destroy();
		} else {
			_widget.destroy();
		}
		show_debug_message($"LimeUI content check {i + 1}: " + (_valid ? "PASS" : "FAIL"));
		_passed = _passed && _valid;
	}
	show_debug_message("LimeUI content contracts: " + (_passed ? "PASS" : "FAIL"));
}

///@desc Checks layout spacing, built-in content bounds, and popup overflow in an isolated UI.
function demoCheckSpacingContracts() {
	var _style = new LuiStyle()
		.setMarginFor(6, ["LuiPanel", "LuiWindow", "LuiTab"])
		.setPaddingFor(10, ["LuiPanel", "LuiWindow", "LuiTab"])
		.setGapFor(8, ["LuiPanel", "LuiWindow", "LuiTab"]);
	var _ui = new LuiMain({width: 720, height: 540}).setStyle(_style);
	var _plain = new LuiPanel({width: 180, height: 100});
	var _scroll = new LuiPanel({width: 180, height: 100, scroll_y: true});
	var _window = new LuiWindow({width: 260, height: 200, scroll_y: true});
	var _tab = new LuiTab({text: "Spacing"});
	_ui.addContent([_plain, _scroll, _window, new LuiTabs({height: 150, scroll_y: true}).addTab(_tab)]);
	var _widgets = [_plain, _scroll, _window, _tab];
	var _passed = true;

	for (var i = 0; i < array_length(_widgets); i++) {
		var _widget = _widgets[i];
		var _body = _widget.getContainer();
		var _margin = flexpanel_node_style_get_margin(_widget.flex_node, flexpanel_edge.all_edges).value;
		var _padding = flexpanel_node_style_get_padding(_body.flex_node, flexpanel_edge.all_edges).value;
		var _gap = flexpanel_node_style_get_gap(_body.flex_node, flexpanel_gutter.all_gutters);
		var _valid = _margin == 6 && _padding == 10 && _gap == 8;
		if _body != _widget {
			_valid = _valid && flexpanel_node_style_get_margin(_body.flex_node, flexpanel_edge.all_edges).value == 0;
			_body.invalidateStyle();
			_valid = _valid && flexpanel_node_style_get_padding(_body.flex_node, flexpanel_edge.all_edges).value == 10;
		}
		_passed = _passed && _valid;
		show_debug_message($"LimeUI spacing {instanceof(_widget)} (fixture {i + 1}): " + (_valid ? "PASS" : "FAIL"));
	}

	var _changed_style = new LuiStyle()
		.setPaddingFor(14, ["LuiPanel", "LuiWindow", "LuiTab"])
		.setGapFor(12, ["LuiPanel", "LuiWindow", "LuiTab"]);
	_scroll.setPadding(9).alignRight();
	_ui.setStyle(_changed_style);
	var _style_valid = flexpanel_node_style_get_margin(_scroll.flex_node, flexpanel_edge.left).unit == flexpanel_unit.auto
		&& flexpanel_node_style_get_padding(_scroll.getContainer().flex_node, flexpanel_edge.all_edges).value == 9;
	for (var i = 0; i < array_length(_widgets); i++) {
		var _widget = _widgets[i];
		var _node = _widget.getContainer().flex_node;
		_style_valid = _style_valid && flexpanel_node_style_get_padding(_node, flexpanel_edge.all_edges).value == (_widget == _scroll ? 9 : 14)
			&& flexpanel_node_style_get_gap(_node, flexpanel_gutter.all_gutters) == 12;
	}
	_passed = _passed && _style_valid;
	show_debug_message("LimeUI spacing theme change and alignment: " + (_style_valid ? "PASS" : "FAIL"));
	_ui.destroy();

	_ui = new LuiMain({width: 480, height: 360});
	var _button = new LuiButton({width: 120, height: 48, text: "Padded"}).setPadding(12).setBorder(2);
	var _first = new LuiBox({height: 32});
	var _second = new LuiBox({height: 32});
	var _panel = new LuiPanel({width: 200, height: 84, scroll_y: true}).setPadding(6).setGap(4).setBorder(2)
		.addContent([_first, _second]);
	var _picker = new LuiComboBox({width: 180, height: 32, popup_max_height: 160}).addItems([
		new LuiComboBoxItem({text: "First"}), new LuiComboBoxItem({text: "Second"})
	]);
	_ui.addContent([_button, _panel, _picker]);
	_ui._flushFlexLayout();

	var _bounds = _button._getDrawContentBounds(_button.getStyle());
	var _bounds_valid = _bounds.left == _button.x + 14 && _bounds.top == _button.y + 14
		&& _bounds.width == 92 && _bounds.height == 20;
	_button.setPadding(64);
	_bounds = _button._getDrawContentBounds(_button.getStyle());
	_bounds_valid = _bounds_valid && _bounds.width == 0 && _bounds.height == 0;
	_passed = _passed && _bounds_valid;
	show_debug_message("LimeUI spacing drawn content bounds: " + (_bounds_valid ? "PASS" : "FAIL"));

	_button.setPadding([3, 11, 7, 17]).setBorder([1, 2, 3, 4]).setMargin([5, 6, 8, 9]).alignRight();
	_bounds = _button._getDrawContentBounds(_button.getStyle());
	var _node = _button.flex_node;
	var _edges_valid = _bounds.left == _button.x + 21 && _bounds.top == _button.y + 4
		&& _bounds.width == 86 && _bounds.height == 34
		&& flexpanel_node_style_get_padding(_node, flexpanel_edge.top).value == 3
		&& flexpanel_node_style_get_padding(_node, flexpanel_edge.right).value == 11
		&& flexpanel_node_style_get_padding(_node, flexpanel_edge.bottom).value == 7
		&& flexpanel_node_style_get_padding(_node, flexpanel_edge.left).value == 17
		&& flexpanel_node_style_get_margin(_node, flexpanel_edge.left).unit == flexpanel_unit.auto
		&& flexpanel_node_style_get_margin(_node, flexpanel_edge.right).value == 6;
	_button.setPadding(4).setBorder(0).setMargin(0);
	_edges_valid = _edges_valid && flexpanel_node_style_get_padding(_node, flexpanel_edge.top).value == 4
		&& flexpanel_node_style_get_padding(_node, flexpanel_edge.right).value == 4
		&& flexpanel_node_style_get_padding(_node, flexpanel_edge.bottom).value == 4
		&& flexpanel_node_style_get_padding(_node, flexpanel_edge.left).value == 4;
	_passed = _passed && _edges_valid;
	show_debug_message("LimeUI spacing per-edge values and scalar reset: " + (_edges_valid ? "PASS" : "FAIL"));

	var _fit_valid = _panel._getMinScrollOffset() == 0 && is_undefined(_luiGetScrollBarGeometry(_panel, false))
		&& _first.y == _panel.y + 8 && _second.y == _first.y + _first.height + 4;
	_panel.setHeight(83);
	_ui._flushFlexLayout();
	_fit_valid = _fit_valid && _panel._getMinScrollOffset() == -1 && !is_undefined(_luiGetScrollBarGeometry(_panel, false));
	_passed = _passed && _fit_valid;
	show_debug_message("LimeUI spacing scroll exact fit and one-pixel overflow: " + (_fit_valid ? "PASS" : "FAIL"));

	var _bar = _panel._scroll_bar_y;
	var _bar_bounds = _bar._overlay_bounds();
	_bar._updateOverlayLocalPosition(_bar_bounds.left, _bar_bounds.top);
	var _same_position = !_bar._updateOverlayLocalPosition(_bar_bounds.left, _bar_bounds.top);
	var _panel_x = _panel.x;
	var _panel_y = _panel.y;
	_panel.x += 13.25;
	_panel.y += 8.125;
	var _shifted_bar = _bar._overlay_bounds();
	var _same_local_position = !_bar._updateOverlayLocalPosition(_shifted_bar.left, _shifted_bar.top);
	_panel.x = _panel_x;
	_panel.y = _panel_y;
	var _local_move = _bar._updateOverlayLocalPosition(_bar_bounds.left, _bar_bounds.top + 1);
	_bar._updateOverlayLocalPosition(_bar_bounds.left, _bar_bounds.top);
	var _overlay_valid = _same_position && _same_local_position && _local_move;
	_passed = _passed && _overlay_valid;
	show_debug_message("LimeUI scrollbar cache translation: " + (_overlay_valid ? "PASS" : "FAIL"));

	var _window_cache_valid = !_window.cache_as_surface && is_undefined(_window._cache_bake_clip);
	_window.setCacheAsSurface(true);
	var _window_cache_clip = _window._cache_bake_clip;
	_window.setCacheAsSurface(true);
	_window_cache_valid = _window_cache_valid && _window.cache_as_surface && is_struct(_window_cache_clip)
		&& _window._cache_bake_clip == _window_cache_clip;
	_window.setCacheAsSurface(false);
	_window_cache_valid = _window_cache_valid && !_window.cache_as_surface && is_undefined(_window._cache_bake_clip);
	_passed = _passed && _window_cache_valid;
	show_debug_message("LimeUI window cache opt-in: " + (_window_cache_valid ? "PASS" : "FAIL"));

	_panel.setLocalStyle({scroll_slider_width: 12, render_region_offset: {left: 0, right: 0, top: 0, bottom: 3}});
	_ui._flushFlexLayout();
	var _insets = _panel._getScrollInsets();
	var _flex_right = flexpanel_node_style_get_border(_panel.flex_node, flexpanel_edge.right);
	var _flex_border = flexpanel_node_style_get_border(_panel.flex_node, flexpanel_edge.all_edges);
	if is_struct(_flex_right) {
		_flex_right = _flex_right.value;
	}
	if is_struct(_flex_border) {
		_flex_border = _flex_border.value;
	}
	var _scroll_limit = _panel._getMinScrollOffset();
	var _gutter_valid = _panel.getStyle().border == 2 && _insets.right == 2 + 12 + _panel._scrollbar_edge_inset
		&& _insets.bottom == 3 && _flex_right == _insets.right && _flex_border == 2 && _scroll_limit == -2;
	_passed = _passed && _gutter_valid;
	show_debug_message("LimeUI spacing border, scrollbar gutter and clipping: " + (_gutter_valid ? "PASS" : "FAIL"));
	if !_gutter_valid {
		show_debug_message($"LimeUI spacing details: border={_panel.getStyle().border}, flex border={_flex_border}, flex right={_flex_right}, right inset={_insets.right}, bottom inset={_insets.bottom}, scroll limit={_scroll_limit}");
	}

	_panel.scrollTo(undefined, -0.05);
	var _scroll_valid = is_undefined(_panel.step) && array_contains(_ui._active_scroll_areas, _panel);
	_ui._flushScrollUpdates();
	_scroll_valid = _scroll_valid && _panel.scroll_offset_y == -0.05 && !array_contains(_ui._active_scroll_areas, _panel);
	_panel.scrollTo(undefined, -1000, true);
	_ui._flushScrollUpdates();
	_scroll_valid = _scroll_valid && _panel.scroll_offset_y == _scroll_limit;
	_panel.setHeight(110);
	_ui._flushFlexLayout();
	_ui._flushScrollUpdates();
	_scroll_valid = _scroll_valid && _panel.scroll_offset_y == 0 && _panel.scroll_target_offset_y == 0
		&& !array_contains(_ui._active_scroll_areas, _panel);
	_passed = _passed && _scroll_valid;
	show_debug_message("LimeUI scroll scheduling and resize clamp: " + (_scroll_valid ? "PASS" : "FAIL"));

	_picker.toggle();
	_ui._flushFlexLayout();
	var _popup = _picker._popup_panel;
	var _popup_valid = _picker.is_open && _popup._getMinScrollOffset() == 0;
	for (var i = 0; i < 12; i++) {
		_picker.addItem(new LuiComboBoxItem({text: $"Extra {i + 1}"}));
	}
	_ui._flushFlexLayout();
	_popup_valid = _popup_valid && _popup.height == 160 && _popup._getMinScrollOffset() < 0;
	_passed = _passed && _popup_valid;
	show_debug_message("LimeUI spacing short and long popups: " + (_popup_valid ? "PASS" : "FAIL"));
	_ui.destroy();
	show_debug_message("LimeUI spacing contracts: " + (_passed ? "PASS" : "FAIL"));
}

///@desc Creates the mixed-widget stress test in its own scroll panel.
///@arg {Struct} _tab Tab that hosts the stress test
///@return {Struct} The stress test panel
function demoStressTest(_tab) {
	makeRandomColor = function() {
		return make_color_hsv(irandom(255), irandom_range(128,255), 255);
	}
	numb = 0;
	_random_element = function(_number) {
		var _rnd = irandom(7);
		switch (_rnd) {
			case 0:	return new LuiButton({height: irandom_range(32, 128), text: "button_" + string(_number)}).setColor(makeRandomColor());
			case 1:	return new LuiImageButton({height: irandom_range(32, 128), value: sLogoDemo, color: makeRandomColor(), alpha: choose(0.5, 1), maintain_aspect: choose(true, false)}).addEvent(LUI_EV_CLICK, function(_e) {oDemo.changeImageButtonColor(_e)});
			case 2:	return new LuiSlider({height: irandom_range(32, 128), max_value: _number, value: random(_number), rounding: choose(25,10,5,2,1,0.5,0.1,0.01)});
			case 3:	return new LuiInput({height: irandom_range(32, 128), placeholder: choose("", "input_" + string(_number))}).setIncorrect(choose(true, false));
			case 4:	return new LuiProgressRing({height: irandom_range(32, 128), max_value: _number, value: random(_number), rounding: choose(25,10,5,2,1,0.5,0.1,0.01), display_value: choose(true, false), color: makeRandomColor()});
			case 5:	return new LuiCheckbox({height: irandom_range(32, 128), value: choose(true, false), text: choose("checkbox_" + string(_number), "")});
			case 6:	return new LuiToggleSwitch({height: irandom_range(32, 128), value: choose(true, false), text: choose("switch_" + string(_number), "")});
			case 7:	return new LuiToggleButton({height: irandom_range(32, 128), value: choose(true, false), text: "toggleButton_" + string(_number)}).setColor(makeRandomColor());
		}
	}
	var _rows = array_create(250);
	for (var i = 0, n = array_length(_rows); i < n; i++) {
		var _a = random_range(0.1, 0.3);
		var _b = random_range(0.1, 0.3);
		var _c = random_range(0.1, 0.3);
		_rows[i] = new LuiRow().setFlexShrink(0).addContent([
			_random_element(numb++), _random_element(numb++), _random_element(numb++), _random_element(numb++),
			[_a, _b, _c, 1 - _a - _b - _c]
		]);
	}
	var _panel = new LuiPanel({scroll_y: true}).addContent(_rows);
	_tab.addContent(_panel);
	return _panel;
}

///@desc Returns the component fixtures shared by the Showcase stress test and scroll benchmark.
///@ignore
function demoShowcaseScrollCases() {
	static _cases = [
		{name: "LuiBase", make: function(_index, _demo) {
			return new LuiBase().addContent(new LuiText({value: $"Base {_index}"}));
		}},
		{name: "LuiContainer", make: function(_index, _demo) {
			return new LuiContainer().addContent(new LuiText({value: $"Container {_index}"}));
		}},
		{name: "LuiRow", make: function(_index, _demo) {
			return new LuiRow().setGap(8).addContent([
				new LuiBox({width: "20%", height: 28, color: #38758B, alpha: 1}),
				new LuiText({value: $"Row {_index}", width: "60%"})
			]);
		}},
		{name: "LuiColumn", make: function(_index, _demo) {
			return new LuiColumn().setGap(4).addContent([
				new LuiText({value: $"Column {_index}", height: 24}),
				new LuiBox({height: 24, color: #38758B, alpha: 1})
			]);
		}},
		{name: "LuiAbsoluteContainer", make: function(_index, _demo) {
			return new LuiContainer().addContent(
				new LuiAbsoluteContainer({x: 0, y: 0, width: "100%", height: "100%"})
					.addContent(new LuiText({value: $"Absolute {_index}", x: 8, y: 8, width: "85%"}).setPositionAbsolute())
			);
		}},
		{name: "LuiBox", make: function(_index, _demo) {
			return new LuiBox({color: #38758B, alpha: 0.65});
		}},
		{name: "LuiPanel", make: function(_index, _demo) {
			return new LuiPanel().setPadding(8).addContent(new LuiText({value: $"Panel {_index}"}));
		}},
		{name: "LuiScrollArea", make: function(_index, _demo) {
			return demoMakeShowcaseScrollArea(_index, true);
		}},
		{name: "LuiLayer", make: function(_index, _demo) {
			return new LuiContainer().addContent(
				new LuiLayer({x: 0, y: 0, width: "100%", height: "100%"})
					.addContent(new LuiText({value: $"Cached layer {_index}", x: 8, y: 8, width: "85%"}).setPositionAbsolute())
			);
		}},
		{name: "LuiButton", make: function(_index, _demo) {
			return new LuiButton({text: $"Button {_index}"});
		}},
		{name: "LuiCheckbox", make: function(_index, _demo) {
			return new LuiCheckbox({text: $"Checkbox {_index}", value: _index mod 2 == 0});
		}},
		{name: "LuiToggleButton", make: function(_index, _demo) {
			return new LuiToggleButton({text: $"Toggle {_index}", value: _index mod 2 == 0});
		}},
		{name: "LuiToggleSwitch", make: function(_index, _demo) {
			return new LuiToggleSwitch({text: $"Switch {_index}", value: _index mod 2 == 0});
		}},
		{name: "LuiInput", make: function(_index, _demo) {
			return new LuiInput({placeholder: $"Input {_index}", value: _index mod 2 == 0 ? "Editable text" : ""});
		}},
		{name: "LuiSlider", make: function(_index, _demo) {
			return new LuiSlider({value: _index mod 101, rounding: 1});
		}},
		{name: "LuiText", make: function(_index, _demo) {
			return new LuiText({value: $"Text sample {_index}", overflow: LUI_TEXT_OVERFLOW.WrapScale});
		}},
		{name: "LuiImage", make: function(_index, _demo) {
			return new LuiImage({value: sHamburger, alpha: _index mod 2 == 0 ? 1 : 0.65});
		}},
		{name: "LuiImageButton", make: function(_index, _demo) {
			return new LuiImageButton({value: sBoxDemo}).addEvent(LUI_EV_CLICK, function(_e) {
				_e.setColor(_e.color_blend == c_white ? #8DDDC9 : c_white);
				_e.invalidateCache();
			});
		}},
		{name: "LuiSurface", make: function(_index, _demo) {
			var _view = new LuiSurface();
			array_push(_demo._showcase_surface_views, _view);
			return _view;
		}},
		{name: "LuiProgressBar", make: function(_index, _demo) {
			return new LuiProgressBar({value: _index mod 101, display_value: true});
		}},
		{name: "LuiProgressRing", make: function(_index, _demo) {
			return new LuiProgressRing({value: _index mod 101, display_value: true});
		}},
		{name: "LuiComboBox", make: function(_index, _demo) {
			return new LuiComboBox({placeholder: $"ComboBox {_index}"}).addItems([
				new LuiComboBoxItem({text: "First"}), new LuiComboBoxItem({text: "Second"})
			]);
		}},
		{name: "LuiComboBoxItem", make: function(_index, _demo) {
			return new LuiComboBoxItem({text: $"ComboBox item {_index}"});
		}},
		{name: "LuiDropdown", make: function(_index, _demo) {
			return new LuiDropdown({text: $"Actions {_index}"}).addItem(
				new LuiDropdownItem({text: "Show alert"}).addEvent(LUI_EV_CLICK, function(_e) {
					_e.main_ui.alert({text: "Dropdown action from a test row."});
				})
			);
		}},
		{name: "LuiDropdownItem", make: function(_index, _demo) {
			return new LuiDropdownItem({text: $"Dropdown item {_index}"});
		}},
		{name: "LuiTabs", make: function(_index, _demo) {
			return new LuiTabs({tab_height: 32}).addTabs([
				new LuiTab({text: "First"}).addContent(new LuiText({value: $"Tab page {_index}"})),
				new LuiTab({text: "Second"}).addContent(new LuiText({value: "Second page"}))
			]);
		}}
	];
	return _cases;
}

///@ignore
function demoMakeShowcaseScrollArea(_index, _scroll_enabled) {
	var _area = new LuiScrollArea({scroll_y: _scroll_enabled}).setGap(2);
	// Match the visible content in both cases while leaving scrolling disabled in the control.
	_area._clip_children = true;
	return _area.addContent([
		new LuiText({value: $"Scroll area {_index}", height: 32}).setFlexShrink(0),
		new LuiText({value: "Row 2", height: 32}).setFlexShrink(0),
		new LuiText({value: "Row 3", height: 32}).setFlexShrink(0),
		new LuiText({value: "Row 4", height: 32}).setFlexShrink(0)
	]);
}

///@ignore
function demoShowcaseScrollProfileCases() {
	var _profile = [{name: "LuiScrollArea / clipped control", make: function(_index, _demo) {
		return demoMakeShowcaseScrollArea(_index, false);
	}}];
	var _cases = demoShowcaseScrollCases();
	for (var i = 0; i < array_length(_cases); i++) {
		var _case = _cases[i];
		if _case.name == "LuiScrollArea" || _case.name == "LuiLayer" {
			array_push(_profile, _case);
		}
	}
	return _profile;
}

///@ignore
function demoBuildShowcaseStressTest(_demo) {
	var _cases = demoShowcaseScrollCases();
	var _case_count = array_length(_cases);
	var _rows = array_create(250);
	for (var i = 0; i < array_length(_rows); i++) {
		var _cells = [];
		for (var j = 0; j < 4; j++) {
			var _index = i * 4 + j;
			var _case = _cases[_index mod _case_count];
			array_push(_cells, _case.make(_index + 1, _demo));
		}
		array_push(_cells, [0.25, 0.25, 0.25, 0.25]);
		_rows[i] = new LuiRow({height: 80 + (i mod 3) * 8}).setFlexShrink(0).setGap(8).addContent(_cells);
	}
	var _panel = new LuiPanel({height: clamp(_demo.my_ui.height * 0.55, 180, 480), scroll_y: true})
		.setPadding(8).setGap(8).addContent(_rows);
	var _benchmark = new DemoShowcaseWindowBenchmark(_demo);
	_demo._showcase_benchmark = _benchmark;
	return [
		new LuiRow().setGap(8).setFlexWrap(flexpanel_wrap.wrap).addContent([
			new LuiButton({text: "Spawn windows", width: 160}).setFlexShrink(1).setData("demo", _demo).addEvent(LUI_EV_CLICK, function(_e) {
				var _ui = _e.main_ui;
				var _demo = _e.getData("demo");
				for (var i = 0; i < 3; i++) {
					var _window = new LuiWindow({title: $"Stress window {i + 1}", width: 280, height: 180,
						x: _ui.width * 0.3 + i * 32, y: _ui.height * 0.2 + i * 32, allow_resize: true, scroll_y: true});
					_window.addContent([
						new LuiText({value: "Drag or resize the window."}),
						new LuiInput({placeholder: "Window input"}),
						new LuiCheckbox({text: "Window checkbox"})
					]);
					_ui.addContent(_window);
					array_push(_demo._showcase_stress_windows, _window);
				}
			}),
			new LuiButton({text: "Open modal alert", width: 176}).setFlexShrink(1).addEvent(LUI_EV_CLICK, function(_e) {
				_e.main_ui.alert({text: "Stress-test alert"});
			})
		]),
		_benchmark.page,
		_panel
	];
}

///@desc Measures batches of moving windows on the Showcase stress test page.
///@ignore
function DemoShowcaseWindowBenchmark(_demo) constructor {
	// STATE

	self.running = false;
	self.sample_ready = false;
	self.metrics = {};
	self._demo = _demo;
	self._movement_batches = [
		{count: 0, mode: "idle"},
		{count: 10, mode: "translation"},
		{count: 25, mode: "translation"},
		{count: 100, mode: "translation"}
	];
	self._cache_batches = [
		{count: 10, mode: "direct", cached: false}, {count: 10, mode: "cached", cached: true},
		{count: 25, mode: "direct", cached: false}, {count: 25, mode: "cached", cached: true},
		{count: 100, mode: "direct", cached: false}, {count: 100, mode: "cached", cached: true}
	];
	self._batches = self._movement_batches;
	self._compare_cache = false;
	self._batch_index = 0;
	self._load_next = false;
	self._windows = [];
	self._trajectories = [];
	self._window_width = 240;
	self._window_height = 152;
	self._warmup_frames = 0;
	self._sample_frames = 180;
	self._samples = 0;
	self._totals = {};
	self._warmup_bakes = {};
	self._report_lines = [];
	self._results = new LuiColumn().setGap(4);
	self._status = _demo._showcaseText("Window benchmark ready", 36);
	self._start_button = new LuiButton({text: "Start window benchmark", width: 232}).setFlexShrink(1).setData("benchmark", self)
		.addEvent(LUI_EV_CLICK, function(_e) {
			_e.getData("benchmark").start();
		});
	self._cache_button = new LuiButton({text: "Compare window caches", width: 232}).setFlexShrink(1).setData("benchmark", self)
		.addEvent(LUI_EV_CLICK, function(_e) {
			_e.getData("benchmark").start(true);
		});
	self._stop_button = new LuiButton({text: "Stop", width: 72}).setFlexShrink(1).setData("benchmark", self).deactivate()
		.addEvent(LUI_EV_CLICK, function(_e) {
			_e.getData("benchmark").stop();
		});
	self.page = new LuiColumn().setGap(8).addContent([
		new LuiRow().setGap(8).setFlexWrap(flexpanel_wrap.wrap).addContent([self._start_button, self._cache_button, self._stop_button]),
		self._status, self._results
	]);

	// BENCHMARK CONTROLS

	static start = function(_compare_cache = false) {
		if self.running return;
		self._compare_cache = _compare_cache;
		self._batches = _compare_cache ? self._cache_batches : self._movement_batches;
		self.metrics.measure_layout_details = !_compare_cache;
		self._batch_index = 0;
		self._load_next = true;
		self._report_lines = [];
		self._results.destroyContent();
		var _last_batch = self._batches[array_length(self._batches) - 1];
		self._trajectories = array_create(_last_batch.count);
		for (var i = 0; i < _last_batch.count; i++) {
			var _speed = random_range(2, 8);
			var _angle = random(360);
			self._trajectories[i] = {x: random(1), y: random(1),
				dx: lengthdir_x(_speed, _angle), dy: lengthdir_y(_speed, _angle)};
		}
		self.running = true;
		self._start_button.deactivate();
		self._cache_button.deactivate();
		self._stop_button.activate();
	}

	static stop = function() {
		if !self.running return;
		self._finish("Window benchmark stopped");
	}

	// FRAME MEASUREMENT

	static prepareFrame = function() {
		self.sample_ready = false;
		if !self.running return false;
		if keyboard_check_pressed(vk_escape) {
			self.stop();
			return false;
		}
		if self._load_next {
			self._loadBatch();
		}

		self.sample_ready = self._warmup_frames == 0 || self._compare_cache;
		var _start = self.sample_ready ? get_timer() : 0;
		self._moveWindows();
		if self.sample_ready {
			self.metrics.motion_us = get_timer() - _start;
		}
		return self.sample_ready;
	}

	static recordFrame = function() {
		if !self.running return;
		var _metrics = self.metrics;
		if self._warmup_frames > 0 {
			if self._compare_cache && self.sample_ready {
				var _warmup = self._warmup_bakes;
				_warmup.first_bakes += _metrics.first_bakes;
				_warmup.rebakes += _metrics.rebakes;
				_warmup.surface_recreates += _metrics.surface_recreates;
			}
			self._warmup_frames--;
			self.sample_ready = false;
			return;
		}
		if !self.sample_ready return;
		self.sample_ready = false;

		var _totals = self._totals;
		_totals.motion_us += _metrics.motion_us;
		_totals.update_us += _metrics.update_us;
		_totals.render_us += _metrics.render_us;
		_totals.layout_us += _metrics.layout_us;
		_totals.flex_passes += _metrics.flex_passes;
		_totals.layout_moves += _metrics.layout_moves;
		if self._compare_cache {
			_totals.cache_us += _metrics.cache_us;
			_totals.draw_us += _metrics.draw_us;
			_totals.first_bakes += _metrics.first_bakes;
			_totals.rebakes += _metrics.rebakes;
			_totals.surface_recreates += _metrics.surface_recreates;
		} else {
			_totals.screen_grid_us += _metrics.screen_grid_us;
			_totals.screen_grid_calls += _metrics.screen_grid_calls;
			_totals.screen_grid_same_cells += _metrics.screen_grid_same_cells;
			_totals.screen_grid_same_cells_us += _metrics.screen_grid_same_cells_us;
		}
		_totals.bakes += _metrics.bakes;
		self._samples++;
		if self._samples < self._sample_frames return;

		var _divisor = self._samples * 1000;
		var _motion = string_format(_totals.motion_us / _divisor, 1, 3);
		var _update = string_format(_totals.update_us / _divisor, 1, 3);
		var _render = string_format(_totals.render_us / _divisor, 1, 3);
		var _layout = string_format(_totals.layout_us / _divisor, 1, 3);
		var _total = string_format((_totals.motion_us + _totals.update_us + _totals.render_us) / _divisor, 1, 3);
		var _batch = self._batches[self._batch_index];
		var _line = $"{_batch.count} windows / {_batch.mode} — {_total} ms CPU | motion {_motion} | update {_update} (layout {_layout}) | render {_render} | Flex passes {_totals.flex_passes} | translated {_totals.layout_moves} | bakes {_totals.bakes}";
		show_debug_message($"[Showcase window benchmark] {_line}");
		if self._compare_cache {
			var _cache = string_format(_totals.cache_us / _divisor, 1, 3);
			var _draw = string_format(_totals.draw_us / _divisor, 1, 3);
			var _warmup = self._warmup_bakes;
			show_debug_message($"[Showcase window cache] {_batch.count} windows / {_batch.mode} — cache {_cache} ms/frame | draw {_draw} ms/frame | warmup (first {_warmup.first_bakes}, rebaked {_warmup.rebakes}, recreated {_warmup.surface_recreates}) | samples (first {_totals.first_bakes}, rebaked {_totals.rebakes}, recreated {_totals.surface_recreates})");
		} else {
			var _grid = string_format(_totals.screen_grid_us / _divisor, 1, 3);
			var _same_cells_time = string_format(_totals.screen_grid_same_cells_us / _divisor, 1, 3);
			var _same_cells_percent = string_format(100 * _totals.screen_grid_same_cells / max(1, _totals.screen_grid_calls), 1, 1);
			show_debug_message($"[Showcase window grid] {_batch.count} windows / {_batch.mode} — {_grid} ms/frame | {_totals.screen_grid_same_cells}/{_totals.screen_grid_calls} same cells ({_same_cells_percent}%) | same cells {_same_cells_time} ms/frame");
		}
		array_push(self._report_lines, _line);
		self._closeWindows();
		self._batch_index++;
		if self._batch_index == array_length(self._batches) {
			self._finish("Window benchmark complete");
		} else {
			self._load_next = true;
		}
	}

	// WINDOW BATCHES

	///@ignore
	static _loadBatch = function() {
		self._load_next = false;
		self._samples = 0;
		self._warmup_frames = 30;
		self._totals = {
			motion_us: 0, update_us: 0, render_us: 0, layout_us: 0, flex_passes: 0, layout_moves: 0, bakes: 0,
			screen_grid_us: 0, screen_grid_calls: 0, screen_grid_same_cells: 0, screen_grid_same_cells_us: 0,
			cache_us: 0, draw_us: 0, first_bakes: 0, rebakes: 0, surface_recreates: 0
		};
		self._warmup_bakes = {first_bakes: 0, rebakes: 0, surface_recreates: 0};
		var _ui = self._demo.my_ui;
		var _max_x = max(0, _ui.width - self._window_width);
		var _max_y = max(0, _ui.height - self._window_height);
		var _batch = self._batches[self._batch_index];
		self._status.setText($"Measuring {_batch.count} windows / {_batch.mode}");
		for (var i = 0; i < _batch.count; i++) {
			var _trajectory = self._trajectories[i];
			var _x = round(_trajectory.x * _max_x);
			var _y = round(_trajectory.y * _max_y);
			var _window = new LuiWindow({title: $"Window {i + 1}", width: self._window_width,
				height: self._window_height, x: _x, y: _y, scroll_y: true})
				.addContent([
					new LuiText({value: "Motion benchmark", height: 32}).setFlexShrink(0),
					new LuiInput({placeholder: "Window input", height: 32}).setFlexShrink(0),
					new LuiCheckbox({text: "Window checkbox", height: 32}).setFlexShrink(0),
					new LuiText({value: "End of list", height: 32}).setFlexShrink(0)
				])
				.setGap(4).setPadding(6)
				.setMouseIgnoreAll();
			if self._compare_cache && _batch.cached {
				_window.setCacheAsSurface(true);
			}
			_ui.addContent(_window);
			array_push(self._windows, {window: _window, x: _x, y: _y,
				dx: _trajectory.dx, dy: _trajectory.dy});
		}
	}

	///@ignore
	static _moveWindows = function() {
		var _ui = self._demo.my_ui;
		var _max_x = max(0, _ui.width - self._window_width);
		var _max_y = max(0, _ui.height - self._window_height);
		for (var i = 0, n = array_length(self._windows); i < n; i++) {
			var _entry = self._windows[i];
			var _x = _entry.x + _entry.dx;
			var _y = _entry.y + _entry.dy;
			if _x < 0 || _x > _max_x {
				_entry.dx = -_entry.dx;
			}
			if _y < 0 || _y > _max_y {
				_entry.dy = -_entry.dy;
			}
			_entry.x = clamp(_x, 0, _max_x);
			_entry.y = clamp(_y, 0, _max_y);
			var _left = round(_entry.x);
			var _top = round(_entry.y);
			if _entry.window._tryTranslateAbsolute(_left, _top) continue;
			_entry.window.setPosition(_left, _top);
		}
	}

	///@ignore
	static _closeWindows = function() {
		for (var i = 0, n = array_length(self._windows); i < n; i++) {
			self._windows[i].window.destroy();
		}
		self._windows = [];
	}

	///@ignore
	static _finish = function(_status) {
		self.running = false;
		self.sample_ready = false;
		self._closeWindows();
		self._start_button.activate();
		self._cache_button.activate();
		self._stop_button.deactivate();
		self._status.setText(_status);
		for (var i = 0, n = array_length(self._report_lines); i < n; i++) {
			self._results.addContent(self._demo._showcaseText(self._report_lines[i], 52));
		}
	}
}

///@desc Drives the Showcase scroll benchmark with one fixed-size batch per component.
///@ignore
function DemoShowcaseScrollBenchmark(_demo) constructor {
	// STATE

	self.running = false;
	self.metrics = {};
	self.sample_ready = false;
	self._demo = _demo;
	self._cases = demoShowcaseScrollCases();
	self._case_index = -1;
	self._load_next = false;
	self._warmup_frames = 0;
	self._sample_frames = 180;
	self._samples = 0;
	self._totals = {};
	self._results = [];

	self._panel = new LuiPanel({height: clamp(_demo.my_ui.height * 0.42, 144, 360), scroll_y: true})
		.setGap(0).setPadding(8).setMouseIgnoreAll();
	self._status = _demo._showcaseText("Ready", 38);
	self._results_panel = new LuiColumn().setGap(4);
	self._start_button = new LuiButton({text: "Start benchmark", width: 176}).setFlexShrink(1).setData("benchmark", self)
		.addEvent(LUI_EV_CLICK, function(_e) {
			_e.getData("benchmark").start();
		});
	self._stop_button = new LuiButton({text: "Stop benchmark", width: 168}).setFlexShrink(1).setData("benchmark", self).deactivate()
		.addEvent(LUI_EV_CLICK, function(_e) {
			_e.getData("benchmark").stop();
		});
	self._profile_button = new LuiButton({text: "Profile scroll", width: 152}).setFlexShrink(1).setData("benchmark", self)
		.addEvent(LUI_EV_CLICK, function(_e) {
			_e.getData("benchmark").start(true);
		});
	self.page = [
		new LuiRow().setGap(8).setFlexWrap(flexpanel_wrap.wrap).addContent([self._start_button, self._profile_button, self._stop_button]),
		self._status, self._panel, self._results_panel
	];

	// BENCHMARK CONTROLS

	static start = function(_profile = false) {
		if self.running return;
		self._cases = _profile ? demoShowcaseScrollProfileCases() : demoShowcaseScrollCases();
		self.metrics.measure_layout_details = _profile;
		self.running = true;
		self._case_index = -1;
		self._load_next = true;
		self._warmup_frames = 0;
		self._results = [];
		self._results_panel.destroyContent();
		self._start_button.deactivate();
		self._profile_button.deactivate();
		self._stop_button.activate();
	}

	static stop = function() {
		if !self.running return;
		self._finish("Stopped");
	}

	// FRAME MEASUREMENT

	static prepareFrame = function() {
		self.sample_ready = false;
		if !self.running return false;
		if self._load_next {
			self._loadCase();
			return false;
		}
		if self._warmup_frames > 0 || !self._panel._intersects_clip_region return false;

		var _end = self._panel._getMinScrollOffset();
		var _fraction = (self._samples + 1) / self._sample_frames;
		self._panel.scrollTo(undefined, _end * _fraction, true);
		self.sample_ready = true;
		return true;
	}

	static recordFrame = function() {
		if !self.running return;
		if self._warmup_frames > 0 {
			self._warmup_frames--;
			return;
		}
		if !self.sample_ready return;
		self.sample_ready = false;

		var _metrics = self.metrics;
		var _totals = self._totals;
		_totals.tree += _metrics.tree_us;
		_totals.layout += _metrics.layout_us;
		if _metrics.measure_layout_details {
			_totals.visibility_cache_us += _metrics.visibility_cache_us;
			_totals.visibility_cache_calls += _metrics.visibility_cache_calls;
			_totals.screen_grid_us += _metrics.screen_grid_us;
			_totals.screen_grid_calls += _metrics.screen_grid_calls;
			_totals.screen_grid_same_cells += _metrics.screen_grid_same_cells;
		}
		_totals.cache += _metrics.cache_us;
		_totals.draw += _metrics.draw_us;
		_totals.bakes += _metrics.bakes;
		_totals.first_bakes += _metrics.first_bakes;
		_totals.rebakes += _metrics.rebakes;
		_totals.surface_recreates += _metrics.surface_recreates;
		self._samples++;
		if self._samples == self._sample_frames {
			self._recordResult();
			if self._case_index + 1 == array_length(self._cases) {
				self._finish("Complete");
			} else {
				self._load_next = true;
			}
		}
	}

	// BATCHES AND RESULTS

	///@ignore
	static _loadCase = function() {
		self._case_index++;
		self._load_next = false;
		self._warmup_frames = 12;
		self._samples = 0;
		self._totals = {tree: 0, layout: 0, cache: 0, draw: 0, bakes: 0, first_bakes: 0, rebakes: 0, surface_recreates: 0};
		self._totals.visibility_cache_us = 0;
		self._totals.visibility_cache_calls = 0;
		self._totals.screen_grid_us = 0;
		self._totals.screen_grid_calls = 0;
		self._totals.screen_grid_same_cells = 0;
		self._demo._showcase_surface_views = [];
		self._panel.destroyContent();
		self._panel.scrollTo(undefined, 0, true);

		var _case = self._cases[self._case_index];
		var _rows = array_create(1000);
		for (var i = 0; i < array_length(_rows); i++) {
			_rows[i] = _case.make(i + 1, self._demo).setHeight(80).setFlexShrink(0);
		}
		self._panel.addContent(_rows);
		var _number = self._case_index + 1;
		var _count = array_length(self._cases);
		self._status.setText($"Measuring {_case.name} ({_number}/{_count})");
	}

	///@ignore
	static _recordResult = function() {
		var _totals = self._totals;
		var _divisor = self._samples * 1000;
		var _tree = string_format(_totals.tree / _divisor, 1, 3);
		var _layout = string_format(_totals.layout / _divisor, 1, 3);
		var _cache = string_format(_totals.cache / _divisor, 1, 3);
		var _draw = string_format(_totals.draw / _divisor, 1, 3);
		var _total = string_format((_totals.tree + _totals.layout + _totals.cache + _totals.draw) / _divisor, 1, 3);
		var _case = self._cases[self._case_index];
		var _line = $"{_case.name} — {_total} ms total | tree {_tree} | layout {_layout} | cache {_cache} | draw {_draw} | bakes {_totals.bakes}";
		if _totals.bakes > 0 {
			_line += $" (first {_totals.first_bakes}, reused {_totals.rebakes}, recreated {_totals.surface_recreates})";
		}
		array_push(self._results, _line);
		show_debug_message($"[Showcase benchmark] {_line}");
		if self.metrics.measure_layout_details {
			var _visibility_time = string_format(_totals.visibility_cache_us / self._samples, 1, 1);
			show_debug_message($"[Showcase visibility] {_case.name} — {_visibility_time} us/frame in layout | {_totals.visibility_cache_calls} calls / {self._samples} frames");
			var _grid_time = string_format(_totals.screen_grid_us / self._samples, 1, 1);
			var _same_cells_percent = string_format(100 * _totals.screen_grid_same_cells / max(1, _totals.screen_grid_calls), 1, 1);
			show_debug_message($"[Showcase screen grid] {_case.name} — {_grid_time} us/frame in layout | {_totals.screen_grid_calls} updates / {self._samples} frames | {_totals.screen_grid_same_cells} same cells ({_same_cells_percent}%)");
		}
	}

	///@ignore
	static _finish = function(_status) {
		self.running = false;
		self.sample_ready = false;
		self._start_button.activate();
		self._profile_button.activate();
		self._stop_button.deactivate();
		var _complete = array_length(self._results);
		var _count = array_length(self._cases);
		self._status.setText($"{_status} — {_complete}/{_count} types measured");
		for (var i = 0; i < _complete; i++) {
			self._results_panel.addContent(self._demo._showcaseText(self._results[i], 52));
		}
	}
}

function demoTestAnim1() {
	var _panel = my_panel;
	_panel.setCacheAsSurface(true);
	
	// Reset visual state before animation
	_panel.visual_alpha = 0;
	_panel.visual_scale_x = 0;
	_panel.visual_scale_y = 0;
	_panel.visual_angle = -90;
	_panel.visual_x = 0;
	_panel.visual_y = 0;
	
	// Pop-in animation
	my_ui.animate(_panel, "visual_alpha", 1, 1);
	my_ui.animate(_panel, "visual_scale_x", 1, 1, luiEaseOutBack);
	my_ui.animate(_panel, "visual_scale_y", 1, 1, luiEaseOutBack);
	my_ui.animate(_panel, "visual_angle", 0, 1, luiEaseOutBack);
}

function demoTestAnim2() {
	var _panel = my_panel;
	_panel.setCacheAsSurface(true);
	
	// Reset visual state before animation
	_panel.visual_alpha = 1;
	_panel.visual_scale_x = 1;
	_panel.visual_scale_y = 1;
	_panel.visual_angle = 0;
	_panel.visual_x = 0;
	_panel.visual_y = 0;
	
	// Pop-out animation
	my_ui.animate(_panel, "visual_alpha", 0, 0.35);
	my_ui.animate(_panel, "visual_scale_x", 0.5, 0.35, luiEaseInBack);
	my_ui.animate(_panel, "visual_scale_y", 0.5, 0.35, luiEaseInBack);
}

function demoTestAnim3() {
	var _panel = my_panel;
	_panel.setCacheAsSurface(true);
	
	// Reset visual state before animation
	_panel.visual_alpha = 0;
	_panel.visual_scale_x = 0;
	_panel.visual_scale_y = 1;
	_panel.visual_angle = 0;
	_panel.visual_x = 0;
	_panel.visual_y = 0;
	
	// Card flip animation
	my_ui.animate(_panel, "visual_alpha", 1, 0.3);
	my_ui.animate(_panel, "visual_scale_x", 1, 0.6, luiEaseOutBack);
}

function demoTestAnim4() {
	var _panel = my_panel;
	_panel.setCacheAsSurface(true);
	
	// Reset visual state before animation
	_panel.visual_alpha = 1;
	_panel.visual_scale_x = 1;
	_panel.visual_scale_y = 1;
	_panel.visual_angle = 0;
	_panel.visual_y = 0;
	
	// Shake: offset to the right, then spring back
	_panel.visual_x = 25;
	my_ui.animate(_panel, "visual_x", 0, 1.0, luiEaseOutElastic);
}

function demoTestAnim5() {
	var _panel = my_panel;
	
	// IMPORTANT: Disable surface caching so children animate independently
	_panel.setCacheAsSurface(false);
	
	// Reset panel visual state
	_panel.visual_alpha = 1;
	_panel.visual_scale_x = 1;
	_panel.visual_scale_y = 1;
	_panel.visual_angle = 0;
	_panel.visual_x = 0;
	_panel.visual_y = 0;
	
	// Animate each child element with increasing duration (creates stagger effect)
	var _children = _panel.content;
	for (var i = 0; i < array_length(_children); i++) {
		var _child = _children[i];
	    
		// Initial state: hidden and shifted to the left
		_child.visual_alpha = 0;
		_child.visual_x = -30;
	    
		// Each next child has a longer duration, creating a cascade delay
		var _duration = 0.3 + i * 0.1;
	    
		my_ui.animate(_child, "visual_alpha", 1, _duration, luiEaseOutQuad);
		my_ui.animate(_child, "visual_x", 0, _duration, luiEaseOutBack);
	}
}
