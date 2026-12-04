game_ui = new LuiMain();
settings_title = new LuiText({value: "Settings", name: "settings_title", height: 32});
settings_title.setLocalStyle({color_text: c_yellow});
game_ui.addContent(settings_title);

settings_style = new LuiStyle({
    sprite_button: sUI_button,
    sprite_panel: sUI_button,
    color_secondary: #355070,
    color_hover: #527DA6,
    color_primary: #202833,
    color_text: c_white,
    gap: 4
});
game_ui.setStyle(settings_style);


audio_button = new LuiButton({width: 128, height: 32, name: "settings_audio", text: "Audio"});
video_button = new LuiButton({height: 32, name: "settings_video", text: "Video"}).setFlexGrow(1);
controls_button = new LuiButton({width: 128, height: 32, name: "settings_controls", text: "Controls"});

game_ui.addContent([
    new LuiRow().addContent([
        audio_button, video_button, controls_button
    ])
]);




