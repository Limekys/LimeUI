# LuiLayer

## `LuiLayer([_params])` (constructor)

<div class="tome-function">

A cached layer: an invisible absolute container whose content is flattened into a texture.  Inherits from [LuiAbsoluteContainer](containers-luicontainer,-luirow,-luicolumn,-luiabsolutecontainer).
  Put HUD / windows / popups into separate layers so a change in one doesn't redraw the others.
  Custom drawing that depends on screen position must invalidate the cache when its appearance changes.
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] |  |  |


</div>
