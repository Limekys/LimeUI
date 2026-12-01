LIME_RESOLUTION.init();

my_style = new LuiStyle()
	.setPaddingFor(16, ["LuiMain", "LuiPanel"])
	.setPaddingFor([0, 16, 0, 16], ["LuiButton", "LuiToggleButton"])
	.setBorderFor(16, ["LuiMain", "LuiPanel"])
	.setFonts(fDemo, fDemo, fDebug)	// Default font and font for interactive elements
	.setSprites(sUI_button, sUI_button)	// The same sprite for panels and for elements
	.setSounds(sndBasicClick); // Click sound

game_ui = new LuiMain({auto_fit_gui: false}).setStyle(my_style).centerContent();

hello_button = new LuiButton({text: "Hello world!", width: 100, height: 100});
second_button = new LuiButton({text: "Second button", width: 128}).addEvent(LUI_EV_CLICK, function() {room_goto(rDemo)});
third_button = new LuiButton({text: "Third button", width: 128}).addEvent(LUI_EV_CLICK, function() {room_goto(rDemo2)});

game_ui.addContent([
	hello_button, second_button, third_button
]);

hello_button.addEvent(LUI_EV_CLICK, function() {room_goto(rDemo)});

//game_ui.addContent(hello_button);
//game_ui.addContent(second_button);
//game_ui.addContent(third_button);

//game_ui.addContent([
	//new LuiRow().addContent([
		//hello_button, second_button, third_button, [0.3, 0.6, 0.1]
	//])
//]);

//game_ui.addContent(hello_button);

//game_ui.addContent([
	//hello_button,
	//second_button,
	//third_button
//]);

/*
game_ui.addContent([
	hello_button,
	new LuiPanel().addContent([
		second_button,
		new LuiPanel().addContent([
			third_button
		])
	])
]);
*/
 
/*
game_ui.addContent([
	new LuiText(, , , , , "ABOBA", true).setTextHalign(fa_center),
	hello_button,
	new LuiRow().addContent([
		second_button, third_button, new LuiColumn().addContent([
			new LuiText(, , , , , "SUGOMA", true).setTextHalign(fa_center),
			new LuiText(, , , , , "Amogus", true).setTextHalign(fa_center),
			new LuiText(, , , , , "Super!", true).setTextHalign(fa_center),
		])
	])
]);

tabs_parent = new LuiTabs(, , 512, 300, "testTabs", 32);
tab1 = new LuiTab(, "Tab1");
tab2 = new LuiTab(, "Tab2");
tab3 = new LuiTab(, "Tab3");
tabs_parent.addTabs([tab1, tab2, tab3]);

game_ui.addContent([
	new LuiContainer().centerContent().addContent([
		tabs_parent
	])
]);

tab1.addContent([
	new LuiText(, , , , , "Some content in tab1", true).setTextHalign(fa_center),
	new LuiText(, , , , , "More content in tab1", true).setTextHalign(fa_center),
	new LuiRow().addContent([
		new LuiText(, , , , , "Content in row 1", true).setTextHalign(fa_center), new LuiText(, , , , , "Content in row 2", true).setTextHalign(fa_center),
	])
]);

tab2.addContent([
	new LuiText(, , , , , "Content in tab2", true).setTextHalign(fa_center),
	new LuiText(, , , , , "More content in tab2", true).setTextHalign(fa_center),
	new LuiRow().addContent([
		new LuiText(, , , , , "Text in row 1", true).setTextHalign(fa_center), new LuiText(, , , , , "Text in row 2", true).setTextHalign(fa_center),
	])
]);

tab3.addContent([
	new LuiText(, , , , , "Extra 33", true).setTextHalign(fa_center),
]);
*/
