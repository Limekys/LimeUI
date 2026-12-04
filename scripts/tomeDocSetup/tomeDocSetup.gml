function tomeSetup() {
	var _project_path = filename_path(GM_project_filename);

	Tome.site.setName("LimeUI");
	Tome.site.setDescription("Documentation for the LimeUI framework for GameMaker.");
	Tome.site.setLatestVersion("Latest");
	Tome.site.setHomepage(_project_path + "datafiles/Tome/Home.md", true);
	Tome.site.setConfigProperty("topLevelSidebarLinks", ["guides-philosophy"]);
	Tome.site.addNavbarLink("https://github.com/Limekys/LimeUI", "GitHub");
	Tome.site.addNavbarLink("https://github.com/Limekys/LimeUI/releases", "Releases");

	var _guide_path = _project_path + "datafiles/Tome/guides/";
	Tome.site.addRaw(_guide_path + "GettingStarted.md", "Getting started", "Guides");
	Tome.site.addRaw(_guide_path + "AddingElements.md", "Adding elements", "Guides");
	Tome.site.addRaw(_guide_path + "EventsListener.md", "Events listener", "Guides");
	Tome.site.addRaw(_guide_path + "Styles.md", "Styles", "Guides");
	Tome.site.addRaw(_guide_path + "CreatingAComponent.md", "Creating a component", "Guides");
	Tome.site.addRaw(_guide_path + "Philosophy.md", "Philosophy", "Guides");

	Tome.site.add("LuiMain");
	Tome.site.add("LuiBase");
	Tome.site.add("LuiStyles");
	Tome.site.add("LuiTween");

	Tome.site.add("LuiContainer");
	Tome.site.add("LuiBox");
	Tome.site.add("LuiLayer");
	Tome.site.add("LuiPanel");
	Tome.site.add("LuiScrollArea");
	Tome.site.add("LuiTabs");
	Tome.site.add("LuiWindow");
	Tome.site.add("LuiMessage");

	Tome.site.add("LuiButton");
	Tome.site.add("LuiCheckbox");
	Tome.site.add("LuiComboBox");
	Tome.site.add("LuiDropdown");
	Tome.site.add("LuiPopupList");
	Tome.site.add("LuiImageButton");
	Tome.site.add("LuiInput");
	Tome.site.add("LuiSlider");
	Tome.site.add("LuiToggleButton");
	Tome.site.add("LuiToggleSwitch");

	Tome.site.add("LuiImage");
	Tome.site.add("LuiProgressBar");
	Tome.site.add("LuiProgressRing");
	Tome.site.add("LuiSurface");
	Tome.site.add("LuiText");
}

