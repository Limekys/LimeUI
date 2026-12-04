# Philosophy

## Objective
To make the UI system as easy to configure and perceive as possible in GML language without third-party libraries. To make it as close as possible to functionality as in Genshin Impact game (Yes it sounds complicated, and maybe without third-party libraries it won't be fully possible, but I think it's realistic).

## How the system works

Create a `LuiMain` root and attach the controls to it. Flex Panels arrange the controls as their container changes size. The root style supplies shared colors, fonts, and sprites, with local overrides for individual elements. Event handlers respond to input, and animations can move elements over time.

Build a small settings screen in [Getting started](guides-getting-started).

