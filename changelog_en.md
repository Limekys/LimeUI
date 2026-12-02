# Changelog

## Update

### Added

- Padding, margin, and border accept [top, right, bottom, left] arrays. A single number still sets every side to the same value.
- LuiDropdown: An action menu styled like the previous LuiComboBox popup. Each LuiDropdownItem runs its own handler and the menu label stays the same.
- LuiComboBox: Items can be added and removed after the popup is created. addItem() accepts an instance and getItem() looks up an item by name. removeItem() accepts an index, name, or instance.
- LuiComboBox, LuiDropdown: The popup_max_height parameter caps the open list height. The default is 512 GUI pixels.
- LuiMain: Initial width and height (or w and h) accept pixels or percentages of the GUI dimensions. The auto_fit_gui option enables automatic resizing. Call fitToGui() to resize the root once.
- LuiMain: nextDebugMode() and toggleDebugGrid() control the debug overlay and grid independently for each UI instance.
- LuiScrollArea: Added scrollTo() for smooth or immediate programmatic scrolling.
- rDemoShowcase includes an interactive LimeUI catalog with a mixed stress test, a per-component scrolling benchmark, and a moving-window benchmark.
- LuiBox: The corner_radius parameter sets the corner radius in GUI pixels. The default is 0.
- LuiWindow: The control_button_size parameter sets the width and height of the title bar buttons. The default is 32 GUI pixels.
- LuiWindow: The title has a configurable left inset through setWindowTitleInset(). It defaults to 8 pixels.

### Changed

- LuiWindow: Dragging a fixed-size top-level window can update its subtree geometry without recalculating the entire Flex layout.
- LuiWindow: Position-only moves can reuse the surface when caching is enabled through setCacheAsSurface(true).
- Elements keep their pointer grid registration while their clipped bounds cover the same cells.
- LuiLayer: Scrolling reuses the cache while the content and clipping stay the same. Fractional movement leaves the surface dimensions stable.
- LuiScrollArea: Idle areas refresh on layout events. Smooth scrolling updates run only while an area is moving.
- LuiScrollArea: Scrollbar space is calculated separately from the layout border, including after theme changes.
- Margin applies to the widget's outer node, including scrollable panels and windows.
- Composite widgets apply their own padding and gap to their content area.
- Built-in text in buttons, inputs, LuiText, and popup lists respects padding.
- LuiMain: A root created without explicit dimensions automatically follows the GUI size. The demos no longer resize the UI manually in Step events.
- LuiMain: Fields are grouped by subsystem. The debug settings are debug_overlay_mode and show_debug_grid. Element parameter validation uses the debug mode of the owning UI instance.
- The basic debug card shows the element value, tags, and dimensions. Spacing mode adds values for all four sides and highlights gaps in the selected non-wrapping row or column. Advanced mode adds the full path and input state.
- Pass easing functions directly. For example, use luiEaseOutBack in place of global.Ease.OutBack. animate() defaults to luiEaseOutQuad.
- LuiComboBox: Repeated calls to addItems() now append items, matching LuiTabs.addTabs().
- LuiComboBox: Removed individual item borders from the popup.
- LuiComboBox: Removed spacing between items and kept the padding around the list.

### Fixed

- LuiMain: Percentage dimensions on the UI root are recalculated against the current GUI size. A width of "50%" stays at half the GUI width after the window is resized.
- LuiScrollArea: Small pointer movements on press are ignored so that clicking child buttons does not shift the content.
- LuiComboBox: The popup accounts for the bottom clipping inset when sizing the list, so the scrollbar appears only when needed.
- LuiBase: The deprecated setRenderRegionOffset() method applies clip insets through the element's local style.

### Removed

- LuiScrollPanel: Removed the deprecated widget. Use LuiPanel with scroll_y: true for vertical scrolling.
- The LuiAdditional script and its luiRescale(), luiNextDebugMode(), and luiToggleDebugGrid() functions. LuiMain now handles sizing and debugging.
- The global.lui_debug_mode and global.lui_debug_render_grid variables and the global.Ease struct.
- The LUI_AUTO_NO_PADDING and LUI_STRETCH macros.
- LuiComboBox: Removed the unused text width calculation.

## 2026.11.26 — Render system update

### Added

- LuiLayer is a transparent absolute container that caches its subtree to a surface. HUD, windows, and popups can use separate layers.
- Materials can apply to individual elements or groups. Sprite masks are supported. The demo shows a circular portrait and grayscale locked cards.
- Arrow keys navigate the UI with an animated focus outline, which hides on mouse press.
- setShortcut() binds a key to element activation. LuiMain.bindShortcut() binds a key to a callback.
- LUI_EV_POINTER_DOWN, LUI_EV_POINTER_CLICK, and LUI_EV_POINTER_WHEEL bubble to ancestors. Handlers can stop propagation with stop_propagation. LUI_EV_CLICK remains local.
- Right-button press, release, and completed clicks are supported through LUI_EV_RIGHT_CLICK for the latter.
- LUI_EV_STYLE_UPDATE reports changes to an element’s effective style.
- Use addTag() and removeTag() to manage tags and LuiMain.getElementsByTag() to find matches. Attached elements get a concrete class tag such as button or imagebutton.
- setWidth(), setHeight(), and setSize() accept percentage strings such as "50%".
- alignLeft(), alignRight(), alignTop(), alignBottom(), and alignCenter() align the element itself.
- setKeepInViewport() keeps absolutely positioned elements inside the window when it resizes. LuiWindow enables it by default.
- LuiStyles adds setPaddingFor(), setBorderFor(), setMarginFor(), setGapFor(), and setMinSizeFor() for selected classes.
- LuiWindow adds show_controls for title bar buttons and allow_resize for the resize handle. The resize_handle_size style setting defaults to 16×16 pixels.
- LuiCheckbox and LuiToggleSwitch support icon_spacing.
- LUI_ALLOW_CHANGE_CURSOR allows system cursor changes over controls such as text inputs and resize handles.
- LUI_DEBUG_VALIDATE_PARAMS enables warnings for unknown constructor parameters. Attempts to add an attached element are skipped with a warning.
- Diagnostics show padding, border, margin, the elements under the pointer, and details for the selected element. Page Up and Page Down cycle through elements.
- LuiImage.setColor() sets the image tint.

### Changed

- The renderer supports subtree caching, group opacity, translation, rotation, and scaling independently of Flex layout dimensions.
- LuiMain.alert() uses LuiMessage in place of luiShowMessage. Alerts use a modal stack, an entrance animation, and default backdrop blur configurable with backdrop_blur.
- LuiScrollArea handles scrolling. LuiPanel inherits it and draws the background and border. scroll_x and scroll_y are independent. LuiScrollPanel remains for compatibility with vertical scrolling enabled by default.
- LuiScrollBar has a draggable thumb sized to the visible fraction of the content. LUI_INVERT_SCROLL_X and LUI_INVERT_SCROLL_Y control wheel direction independently.
- Long-list scrolling was optimized and the demo gained a dedicated stress-test tab.
- LuiTabs supports runtime insertion with addTab() and addTabs(). getTab(name) returns undefined for an unknown tab. switchTab() accepts a name or instance. removeTab() also accepts an index.
- LuiText supports Clip, Wrap, Scale, and WrapScale through overflow and setOverflow(). scale_to_fit and setScaleToFit() are deprecated.
- setStyle() accepts partial styles such as {padding: 16}. setLocalStyle() applies changes to the element itself.
- setData() accepts a key/value pair or a struct of fields.
- getElement(name) returns -1 silently when missing. Pass true as the second argument to log a warning.
- setNeedToUpdateContent() was renamed to requestContentUpdate(). The old method remains available for compatibility.
- Reorganized project folders.

### Fixed

- The LuiComboBox popup fits the available window height and respects the window edges. It focuses and scrolls to the selected item, or the first item when no selection exists.
- LuiComboBox updates the selected value immediately. Focus clears correctly after clicking empty space in the popup and then another element.
- LuiWindow comes to the front when a nested element is pressed, updates its title bar when the style changes, and preserves the grab point during resizing.
- Absolute positioning defaults an unspecified axis to zero and preserves explicit edge anchors.
- Auto-height LuiTabs retains its height when switching to a shorter tab and recalculates it when the game window shrinks.
- Moving and scrolling elements clears their old screen-grid cells.
- The wheel adjusts LuiSlider without scrolling its parent. Releasing the mouse outside the window clears the scrollbar thumb’s pressed state and hides the slider’s drag tooltip.
- LuiImage and image buttons no longer jitter by a pixel when moving.
- Fixed inherited LuiBox drawing. LuiTabs and LuiBox respect the current draw opacity.
- LuiProgressRing recalculates geometry after style changes.
- Corrected resource name casing for case-sensitive filesystems, including Linux.

## 2025.08.17 — Events update

### Added

- LuiMain.animate() animates components.
- addEvent(eventType, callback) registers event listeners. See LuiEvents for the available events.
- LuiSurface draws a GameMaker surface.
- LuiToggleSwitch provides a horizontal on/off control. LuiToggleButton is a button with a persistent on/off state, highlighted with the accent color when enabled.
- LuiWindow provides a draggable panel with a title bar and minimize and close buttons.
- getContent() returns the element’s content array.
- The view_region struct stores visible bounds for optimization.
- LuiCheckbox supports a clickable text label and a setText() method.
- can_drag controls whether mouse or touch input emits DRAGGING, DRAG_START, and DRAG_END.
- Added luiRescale(), luiNextDebugMode(), and luiToggleDebugGrid().
- Added setData() and getData() for storing and retrieving custom element data.
- Added chainable setters for component options where applicable.
- LuiSlider supports configurable thickness.
- Improved leading icons on LuiButton, LuiTab, and LuiComboBoxItem.
- setPositionAbsolute() is shorthand for setPositionType(flexpanel_position_type.absolute).
- LuiInput supports allowed and excluded characters and text, numeric, and password modes.
- LuiTabs supports optional spacing between the tab strip and its content container.
- LuiProgressBar, LuiProgressRing, and LuiSlider support custom colors.
- setMouseIgnoreAll() makes nested elements ignore mouse input.

### Changed

- Component constructors now take a parameter struct in place of optional positional arguments. Available keys are documented per component.
- Renamed LuiSprite to LuiImage.
- Renamed LuiSpriteButton to LuiImageButton.
- Renamed LuiTextbox to LuiInput.
- Renamed LuiTabGroup to LuiTabs.
- Renamed LuiDropDown to LuiComboBox.
- Renamed LuiDropDownItem to LuiComboBoxItem.
- Renamed LuiAbsContainer to LuiAbsoluteContainer.
- Renamed LuiBlockArea to LuiBox.
- Renamed LuiFlexColumn to LuiColumn.
- Renamed LuiFlexRow to LuiRow.
- Renamed textbox_cursor to input_cursor.
- Renamed textbox_password to input_password.
- Renamed sprite_textbox to sprite_input.
- Renamed sprite_textbox_border to sprite_input_border.
- Renamed setSpriteDropdownArrow to setSpriteComboBoxArrow.
- Renamed sprite_dropdown to sprite_combobox.
- Renamed sprite_dropdown_border to sprite_combobox_border.
- Renamed sprite_dropdown_item to sprite_combobox_item.
- Renamed sprite_dropdown_item_border to sprite_combobox_item_border.
- Renamed sprite_dropdown_arrow to sprite_combobox_arrow.
- Renamed setSpriteTabGroup to setSpriteTabs.
- Renamed sprite_tabgroup to sprite_tabs.
- Renamed sprite_tabgroup_border to sprite_tabs_border.
- Renamed setFlexPadding, setFlexGap, setFlexBorder to setPadding, setGap, setBorder.
- Renamed showLuiMessage to luiShowMessage.
- Renamed setBinding to bindVariable.
- Renamed "Additional" to "LuiAdditional".
- Position and size setters skip updates when the requested value has not changed.
- Elements use primary, secondary, background, accent, and border colors.
- Reworked element depth ordering.
- Mismatched ratios produce a warning. Missing ratios are filled and extras are trimmed automatically.

### Fixed

- LuiDropDown closes when clicking another element or empty space.
- Destroying the main UI after removing LuiDropDownPanel no longer causes an error.
- Corrected dropdown panel sizing for buttons.
- Fixed setFlexPadding(), setFlexGap(), and setFlexBorder().
- Tab drawing now keeps up with its parent panel when moved.
- isInteractingMouse() no longer counts invisible elements such as LuiFlexRow.
- LuiScrollPanel no longer scrolls through overlapping controls.
- Fixed memory leaks and improved performance.

### Removed

- Removed component callbacks, setCallback(), and LUI_DEBUG_CALLBACK in favor of event listeners.
- Removed pos_x and pos_y after fixing element initialization.

## 2025.02.07 — Flex update

### Added

- LuiStyle gained setters for sprites, colors, sounds, fonts, and other settings.
- Added LuiProgressRing, a circular progress indicator.
- Added layout and container methods: setPositionType, setPosX, setPosY, setPosR, setPosB, setPosition, setWidth, setHeight, setSize, setMinWidth, setMaxWidth, setMinHeight, setMaxHeight, setMinMaxSize, setFlexPadding, setFlexGap, setFlexDirection, setFlexWrap, setFlexGrow, setFlexShrink, setFlexJustifyContent, setFlexAlignItems, setFlexAlignSelf, setFlexAlignContent, centerContent, setFlexDisplay, setContainer, getContainer.
- Added layout helpers LuiFlexRow, LuiFlexColumn, and LuiAbsContainer.
- GameMaker Flex Panels now drive element size and placement, including automatic parent sizing as content changes at runtime.
- LUI_FORCE_ALPHA_1 controls whether draw alpha is reset to 1 before rendering the UI. It defaults to true.

### Changed

- Renamed configuration macros and global variables.
- Renamed ignoreMouseHover to setMouseIgnore, create to onCreate, and global.lui_debug_grid to global.lui_debug_render_grid.
- Updated diagnostic rendering.
- The wheel changes LuiSlider by 2% or by the configured rounding step when it is larger.
- LuiScrollPanel clips content with gpu_set_scissors instead of drawing it through a surface.

### Fixed

- The Flex Panels layout resolves multiple positioning issues.
- Fixed wheel input when the slider rounding step exceeds 2 units and clamped its initial value to the configured range.
- Fixed checkbox drawing.
- Fixed an error when adding content to a Tab before attaching it to LuiTabGroup. Reported by wrekt on Discord.

### Removed

- Removed checkbox_pin_margin and the setHalign() and setValign() methods. Use setFlexJustifyContent() and setFlexAlignContent() for alignment.

## 2025.01.16

### Added

- LuiDropDown item styles gained color_dropdown_item and color_dropdown_item_border.
- LuiBlockArea gained setColor() and setAlpha().
- setBinding() binds a variable to an element value.
- LuiSlider and LuiProgressBar gained a rounding option and setRounding().
- Sliders show their current value while being used.
- setTooltip() shows a text tooltip on hover.
- LUI_LOG_ERROR_MODE configures console logging (0 off, 1 warnings, 2 errors).
- LUI_DEBUG_CALLBACK toggles the default debug callback for all elements.
- setIcon(Asset.GMSprite, scale) adds an icon before the label on LuiButton, LuiTab, LuiDropDown, and LuiDropDownItem.
- Added touch support, including an on-screen keyboard for text inputs and touch scrolling in scroll panels.
- Elements with height set to LUI_AUTO resize as content is added.

### Changed

- LuiMain now owns its update and rendering logic.
- Renamed cleanUp() to onDestroy().

### Fixed

- Fixed issues with getElement() and setVisible().
- Fixed initial visibility on LuiTabGroup when setVisible(false) is called during creation.
- Fixed visibility changes for an open LuiDropDown.
- Minor fixes and optimizations.

### Removed

- Removed setIntegersOnly() and setRenderMode() from LuiSlider and LuiProgressBar. Use setRounding() or set rounding during construction.

## 2024.07.09

### Added

- Added LuiMain as the UI root in place of LuiBase, separating logic and addressing bugs and memory leaks.
- The root UI draws to a surface that updates as needed.
- setName() assigns unique element names and getElement(_name) looks them up.
- Added the name argument to LuiButton, LuiCheckbox, LuiDropDown, LuiDropDownItem, LuiProgressBar, LuiSlider, LuiSprite, LuiSpriteButton, LuiTab, LuiText, and LuiTextbox.
- Added isInteracting(), isInteractingMouse(), and isInteractingKeyboard() for checking UI interaction.
- Added onFocusSet(), onFocusRemove(), onMouseWheel(), onKeyboardInput(), onKeyboardRelease(), onMouseEnter(), onMouseLeave(), onValueUpdate(), onShow(), and onHide().
- LuiText gained the scale_to_fit argument.
- Styles gained default_min_width, default_min_height, sprite_dropdown_item, sprite_dropdown_item_border, sprite_dropdown_arrow, and color_dropdown_arrow.

### Changed

- Updated the LuiDropDown appearance and the demo.
- Reordered LuiTabGroup arguments and standardized the leading element arguments as x, y, width, height, name.
- Renamed functions to camelCase and global.LUI_DEBUG_MODE to global.lui_debug_mode.
- Performance improvements.

### Fixed

- Miscellaneous fixes.

### Removed

- Removed get_absolute_x() and get_absolute_y(). Use the element’s x and y fields.
- Removed other unused code.

## 2024.06.10

### Added

- Added grid-based element hit testing.
- Styles gained checkbox sprites and colors, ProgressBar and Slider sprites and colors, a textbox color, checkbox_pin_margin, and scroll_surface_offset for surface clipping.
- Added create() after attachment, pre_draw() before drawing, on_content_update() when adding elements, and clean_up() after destroy.
- Added on_mouse_left(), on_mouse_left_pressed(), on_mouse_left_released(), on_position_update(), and render_content_enabled.

### Changed

- Reworked LuiScrollPanel rendering, element attachment and style assignment, and debug output.
- Optimized code.

### Fixed

- Fixed checkbox and sprite drawing, tab sizing, automatic element insertion in rows, and adding tabs to TabGroup.

### Removed

- Replaced the color_slider style setting with color_progress_bar_value.
