# LuiTween

## `LuiTween(target_element, property, end_value, duration, easing_func)` (constructor)

<div class="tome-function">

A Tween object that handles animating a single property of an element. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| target_element | {Struct.LuiBase} | The element to animate. |
| property | {String} | The name of the property to animate (e.g., "slider_x", "alpha"). |
| end_value | {Real} | The target value of the property. |
| duration | {Real} | The duration of the animation in seconds. |
| easing_func |  |  |


<div class="tome-methods-header">

**Methods**

</div>

### `update(delta_time)` → **{Bool}**

<div class="tome-function">

Updates the animation state. Returns true if still running. 

| Parameter | Datatype | Purpose |
|-----------|-----------|---------|
| delta_time | {Real} | Frame delta in seconds |


Returns:  True while the animation is running

</div>

</div>
