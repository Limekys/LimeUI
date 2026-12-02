# LuiSurface

## `LuiSurface([_params])` (constructor)

<div class="tome-function">

This element displays the specified surface with certain settings.  Inherits from [LuiBase](foundations-luibase).
 
  Available parameters:
 
  - value
  - color
  - alpha
  - maintain_aspect
 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| [_params] | {Struct} | Struct with parameters |


<div class="tome-methods-header">

**Methods**

</div>

### `setSurface(_surface)` → **{Struct}**

<div class="tome-function">

Set surface id 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _surface | {id.Surface} |  |


Returns:  This element

</div>

### `setColor(_color_blend)` → **{Struct}**

<div class="tome-function">

Set blend color 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _color_blend | {any} |  |


Returns:  This element

</div>

### `setAlpha(_alpha)` → **{Struct}**

<div class="tome-function">

Set alpha 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _alpha | {real} |  |


Returns:  This element

</div>

### `setMaintainAspect(_maintain_aspect)` → **{Struct}**

<div class="tome-function">

Set maintain aspect of surface 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| _maintain_aspect | {bool} |  |


Returns:  This element

</div>

### `updateSurface()` → **{undefined}**

<div class="tome-function">

Update surface if visible (should be called from main object where you draw surface) 

</div>

</div>
