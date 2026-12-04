# Adding elements

Continue from [Getting started](guides-getting-started). Use the same controller and room with the black background.

## Create a simple style

LimeUI leaves button backgrounds unset until you supply a sprite. In GameMaker, create a sprite named `sSettingsButton`. Make it a single opaque white square, for example 16 × 16 pixels, with its origin at the top left. LimeUI stretches and tints this sprite when drawing each button.

In the controller's **Create** event, after the settings title, apply the style to `game_ui` before creating the buttons:

```gml
settings_style = new LuiStyle({
	sprite_button: sSettingsButton,
	sprite_panel: sSettingsButton,
	color_secondary: #355070,
	color_hover: #527DA6,
	color_primary: #202833,
	color_text: c_white,
	gap: 4
});
game_ui.setStyle(settings_style);
```

The style gives the buttons blue backgrounds with white labels and the nested panels a dark gray background. Both are visible against the black room. The settings title keeps its yellow local style.

## Create the buttons

Add these definitions below the style in **Create**. Then choose one of the layout examples that follow.

```gml
audio_button = new LuiButton({text: "Audio", name: "settings_audio", height: 32});
video_button = new LuiButton({text: "Video", name: "settings_video", height: 32});
controls_button = new LuiButton({text: "Controls", name: "settings_controls", height: 32});
```

The examples below show how each layout positions the settings buttons. See [Styles](guides-styles) to customize the theme further.

***

## Basic
For example, to add 1 component to the screen, let it be an ordinary button, we just need to call the addContent method of the component you need and write it as a parameter of this method:
```gml
game_ui.addContent(audio_button);
```
![One Audio button below the Settings title](../assets/wiki/tut_2.png)

We can add a few items separately:
```gml
game_ui.addContent(audio_button);
game_ui.addContent(video_button);
game_ui.addContent(controls_button);
```
Passing the same buttons as an array produces the layout shown below:
```gml
game_ui.addContent([
	audio_button,
	video_button,
	controls_button,
]);
```
![Audio, Video, and Controls stacked below the Settings title](../assets/wiki/tut_3.png)

***

## Chain method
The main feature of the LimeUI system is the ability to add components in a chain, not just separately. Here is an example of adding components to a chain:
```gml
game_ui.addContent([
    audio_button,
    new LuiPanel().setPadding(16).addContent([
        video_button,
        new LuiPanel().addContent([
            controls_button
        ])
    ])
]);
```
![Audio, Video, and Controls at successive levels of panel nesting](../assets/wiki/tut_4.png)

***

## Width ratio
We also have the ability to place multiple components using the width ratio. To do this, the last component in the array should be an array of ratio numbers from 0 to 1. For example:
```gml
game_ui.addContent([
	new LuiRow().addContent([
		audio_button, video_button, controls_button, [0.3, 0.6, 0.1]
	])
]);
```
![Audio and Video in one row, with the narrow Controls button showing a truncated label](../assets/wiki/tut_5.png)

The final array assigns Flex weights to the three buttons in order. The second button has twice the weight of the first. The resulting widths depend on the space available, the buttons' base sizes, and constraints such as minimum and maximum sizes.

***

## Useful notes
For these two examples, replace the earlier button definitions and layout with the chosen block. First, give all three buttons the same fixed width:

```gml
audio_button = new LuiButton({width: 128, height: 32, name: "settings_audio", text: "Audio"});
video_button = new LuiButton({width: 128, height: 32, name: "settings_video", text: "Video"});
controls_button = new LuiButton({width: 128, height: 32, name: "settings_controls", text: "Controls"});

game_ui.addContent([
	new LuiRow().addContent([
		audio_button, video_button, controls_button
	])
]);
```

![Audio, Video, and Controls in one row with equal fixed widths](../assets/wiki/tut_6.png)

To make the middle button fill the remaining space, leave its width automatic and set its Flex grow factor to 1:

```gml
audio_button = new LuiButton({width: 128, height: 32, name: "settings_audio", text: "Audio"});
video_button = new LuiButton({height: 32, name: "settings_video", text: "Video"}).setFlexGrow(1);
controls_button = new LuiButton({width: 128, height: 32, name: "settings_controls", text: "Controls"});

game_ui.addContent([
	new LuiRow().addContent([
		audio_button, video_button, controls_button
	])
]);
```

![The middle Video button grows while Audio and Controls keep their fixed widths](../assets/wiki/tut_7.png)

***

## Conclusion
Use the array or row example to finish the settings menu. Continue with [Events listener](guides-events-listener) to make the Audio button respond to input.

