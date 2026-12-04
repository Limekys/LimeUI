# Getting started

LimeUI requires GameMaker runtime 2026.0 or later.

## 🌱 Installation
Go to [releases page](https://github.com/Limekys/LimeUI/releases) and download latest local package file (.yymps) from "Assets" section.

Import the library into your project. Go to "Tools" > "Import Local Package".

![GameMaker Tools menu with Import Local Package highlighted](../assets/wiki/home-1.png)

Choose LimeUI file last version you download, then choose "Limekys" folder and press "Add", then "Import".

![LimeUI assets selected in the local package import window](../assets/wiki/home-2.png)

## ⬆️ Update

When updating an existing installation, GameMaker asks how to handle existing files. Choose **Replace All**, then **Import**. Check the release notes before upgrading across major or alpha versions, and keep a backup of any local changes to the library.

![Package update window with the Replace All option](../assets/wiki/home-3.png)

## ⚡ Quick start

Set the room background to black. Create a controller object, place an instance of it in the room, and add these four events to the object. This example uses LimeUI and GameMaker's built-in font.

### 🛠️ Create

Create the root UI and add a text element for the settings screen.

```gml
game_ui = new LuiMain();
settings_title = new LuiText({value: "Settings", name: "settings_title", height: 32});
settings_title.setLocalStyle({color_text: c_yellow});
game_ui.addContent(settings_title);
```

### 🔄 Step

```gml
game_ui.update();
```

### 🎨 Draw GUI

```gml
game_ui.render();
```

### 🧹 Clean Up

```gml
game_ui.destroy();
```

Run the room. You should see a yellow **Settings** label near the upper-left corner.

![Yellow Settings label on the black room background](../assets/wiki/tut_1.png)

> **P.S.** For time-based animations, pass the time elapsed since the previous frame to `update()` in seconds. You can use GameMaker's `game_ui.update(delta_time / 1000000)` in Step, or pass a delta from your own timer or another library, as long as it is in seconds. Without an argument, `update()` advances tweens by one second per call.

[Next: Adding elements](guides-adding-elements)

## ⭐ Useful stuff
1. [Official Game Maker documentation about flexbox panels](https://manual.gamemaker.io/monthly/en/#t=GameMaker_Language%2FGML_Reference%2FFlex_Panels%2FFlex_Panels.htm)
2. [Yoga official site](https://www.yogalayout.dev/)
3. [Cool instrument for understanding how flexbox is working](https://flexboxlabs.netlify.app/)

