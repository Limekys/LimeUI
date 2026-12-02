/// @title LuiSurface
/// @category Display
/// @constructor
/// @func LuiSurface([_params])
///@desc This element displays the specified surface with certain settings.
/// Inherits from [LuiBase](foundations-luibase).
///
/// Available parameters:
///
/// - value
/// - color
/// - alpha
/// - maintain_aspect
///@arg {Struct} [_params] Struct with parameters
function LuiSurface(_params = {}) : LuiBase(_params) constructor {
	// STATE

	self.value = _params[$ "value"] ?? -1;
	self.color_blend = _params[$ "color"] ?? c_white;
	self.alpha = _params[$ "alpha"] ?? 1;
	self.maintain_aspect = _params[$ "maintain_aspect"] ?? true;
	
	self.surface_real_width = 0;
	self.surface_real_height = 0;
	self.aspect = 1;
	
	// PUBLIC API

	/// @method setSurface(_surface)
	///@desc Set surface id
	///@arg {id.Surface} _surface
	///@return {Struct} This element
	static setSurface = function(_surface) {
		self.set(_surface);
		return self;
	}
	
	/// @method setColor(_color_blend)
	///@desc Set blend color
	///@arg {any} _color_blend
	///@return {Struct} This element
	static setColor = function(_color_blend) {
		self.color_blend = _color_blend;
		return self;
	}
	
	/// @method setAlpha(_alpha)
	///@desc Set alpha
	///@arg {real} _alpha
	///@return {Struct} This element
	static setAlpha = function(_alpha) {
		self.alpha = _alpha;
		return self;
	}
	
	/// @method setMaintainAspect(_maintain_aspect)
	///@desc Set maintain aspect of surface
	///@arg {bool} _maintain_aspect
	///@return {Struct} This element
	static setMaintainAspect = function(_maintain_aspect) {
		self.maintain_aspect = _maintain_aspect;
		return self;
	}
	
	/// @method updateSurface()
	///@desc Update surface if visible (should be called from main object where you draw surface)
	static updateSurface = function() {
		if self._intersects_clip_region && self.visible && !self.deactivated {
			self.invalidateCache();
		}
	}
	
	// INTERNALS

	/// @pass true
	///@ignore
	/// @pass false
	static _calcSurfaceSize = function() {
		if surface_exists(self.value) {
			self.surface_real_width = surface_get_width(self.value);
			self.surface_real_height = surface_get_height(self.value);
			self.aspect = self.surface_real_width / self.surface_real_height;
		}
	}
	
	// DRAW

	self.draw = function() {
		if !surface_exists(self.value) return;
		//Calculate fit size
		var _width = self.width;
		var _height = self.height;
		if self.maintain_aspect {
			if _width / self.aspect <= self.height  {
				_height = _width / self.aspect;
			} else {
				_width = _height * self.aspect;
			}
		}
		//Get blend color
		var _blend_color = self.color_blend;
		if self.deactivated {
			_blend_color = merge_color(_blend_color, c_black, 0.5);
		}
		//Draw surface
		var _sprite_render_function = draw_surface_stretched_ext;
		_sprite_render_function(self.value,
									floor(self.x + self.width/2 - _width/2),
									floor(self.y + self.height/2 - _height/2),
									_width, _height,
									_blend_color, self.alpha * draw_get_alpha());
	}
	
	// EVENT HANDLERS

	self.addEvent(LUI_EV_VALUE_UPDATE, function(_e) {
		_e._calcSurfaceSize();
	});
}
