
# LimeUI

LimeUI is an open-source UI framework for GameMaker. It uses Flex Panels to lay out responsive interfaces and provides reusable styles, pointer and keyboard input, events, and animations.

[Download LimeUI](https://github.com/Limekys/LimeUI/releases) · [Source code](https://github.com/Limekys/LimeUI) · [Discord](https://discord.gg/zaSvSDjPpG)

## Getting started

Import a release package into a GameMaker project. LimeUI requires GameMaker runtime 2026.0 or later.

Create a root UI and attach an element in the **Create** event.

```gml
ui = new LuiMain();
ui.addContent(new LuiText({value: "Hello, LimeUI"}));
```

In the **Step** event, call `ui.update()`. In **Draw GUI**, call `ui.render()`. See [LuiMain](foundations-luimain) for frame timing and GUI sizing, and [LuiStyle](foundations-luistyle) for fonts, sprites, and colors.

## Guides

- [Layout](guides-layout) — build a responsive screen and read its calculated bounds.
- [Styles](guides-styles) — set a shared theme and apply overrides to individual controls.
- [Events and dialogs](guides-events-and-dialogs) — respond to a button or slider and show a modal message.
- [Creating a component](guides-creating-a-component) — extend a control and expose a chainable method.

Browse the component API in the sidebar. [LuiBase](foundations-luibase) documents the methods shared by UI elements.

## Preview

![Animated preview of the LimeUI demo](../assets/showcase/preview.gif)

## Credits

Please include **LimeUI by Limekys** in your game credits or documentation.

[Support the project on DonationAlerts](https://www.donationalerts.com/r/limekys)

