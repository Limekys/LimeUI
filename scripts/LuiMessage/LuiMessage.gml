/// @title LuiMessage
/// @category Containers
/// @constructor
/// @func LuiMessage([_params], [_default_backdrop_blur])
///@desc Modal message dialog widget.
/// Inherits from [LuiBox](containers-luibox).
///
/// Available parameters:
///
/// - text - message text (default: "")
/// - content - custom element or array of elements displayed in place of the message text
/// - backdrop_blur - Gaussian blur strength for the LimeUI content behind the dialog
/// - button_text - button label (default: "OK")
/// - width - dialog panel width (default: LUI_AUTO)
/// - height - dialog panel height (default: LUI_AUTO)
///@arg {Struct} [_params] Struct with parameters
///@arg {Real} [_default_backdrop_blur] Blur strength used when backdrop_blur is omitted
function LuiMessage(_params = {}, _default_backdrop_blur = 0) : LuiBox(_params) constructor {
	// STATE

	self.message_text = _params[$ "text"] ?? "";
	self.dialog_content = _params[$ "content"] ?? undefined;
	self.backdrop_blur = max(0, _params[$ "backdrop_blur"] ?? _default_backdrop_blur);
	self.button_text = _params[$ "button_text"] ?? "OK";
	self.dialog_width = _params[$ "width"] ?? LUI_AUTO;
	self.dialog_height = _params[$ "height"] ?? LUI_AUTO;
	
	// PUBLIC API

	/// @method close()
	///@desc Close the message dialog
	static close = function() {
		self.destroy();
	}
	
	// EVENT HANDLERS

	self.addEvent(LUI_EV_CREATE, function(_e) {
		
		// Set up a full-screen overlay and center the dialog.
		_e.setPositionAbsolute()
			.setPosition(0,0)
			.setFullSize()
			.centerContent();
		
		// Calculate panel width based on content and style
		var _panel_width = _e.dialog_width;
		if _panel_width == LUI_AUTO {
			var _panel_min_width = 256;
			var _style = _e.getStyle();
			if !is_undefined(_style) && !is_undefined(_style.font_default) {
				draw_set_font(_style.font_default);
			}
			var _padding = _luiSpacingEdges(is_undefined(_style) ? 0 : _style.padding);
			_panel_width = max(
				_panel_min_width,
				max(string_width(_e.message_text), string_width(_e.button_text)) + _padding.left + _padding.right
			);
		}
		
		// Build internal structure
		var _container = new LuiColumn();
		var _panel = new LuiPanel({width: _panel_width, height: _e.dialog_height});
		
		// pop-in animation
		_panel.visual_alpha = 0;
		_panel.visual_scale_x = 0.5;
		_panel.visual_scale_y = 0.5;
		self.main_ui.animate(_panel, "visual_alpha", 1, 0.25);
		self.main_ui.animate(_panel, "visual_scale_x", 1, 0.25, luiEaseOutBack);
		self.main_ui.animate(_panel, "visual_scale_y", 1, 0.25, luiEaseOutBack);
		
		if is_undefined(_e.dialog_content) {
			var _txt_message = new LuiText({
				value: _e.message_text,
				overflow: LUI_TEXT_OVERFLOW.WrapScale
			}).setTextHalign(fa_center);
			if _e.dialog_height != LUI_AUTO {
				_txt_message.setFullSize();
			}
			_container.addContent(_txt_message);
		} else {
			_container.addContent(_e.dialog_content);
		}
		
		// Button
		var _btn_close = new LuiButton({text: _e.button_text}).setData("message", _e);
		_btn_close.addEvent(LUI_EV_CLICK, function(_btn) {
			var _message = _btn.getData("message");
			_message.close();
		});
		
		// Assemble
		_panel.addContent([
			_container,
			new LuiColumn()
				.setFlexGrow(1)
				.setFlexJustifyContent(flexpanel_justify.flex_end)
				.addContent([
					_btn_close
				])
		]);
		
		_e.addContent(_panel);
		if _e.parent == _e.main_ui {
			_e.main_ui._pushModal(_e, _btn_close);
		} else {
			_e.bringToFront();
		}
	});

	self.addEvent(LUI_EV_DESTROY, function(_e) {
		if _e._is_modal {
			_e.main_ui._popModal(_e);
		}
	});
}
