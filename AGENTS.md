# How to Build Border Shape Style

HarmonyOS smart watch codelab for ArkUI decoration attributes: a profile card preview on top and five tabs of live controls below it: Border Image (slice, width, outset, repeat mode, fill), Border Style (width, color, radius, solid/dashed/dotted), Outline (on/off, width, color, radius), Background (color, gradient or image with blur) and Clip Shape (none, circle, rounded rectangle). A Reset button restores the defaults. State follows an MVVM split with `@Observed` models and a view model. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, state management V1 (`@State`, `@Link`, `@Observed`, `@Track`) |
| SDK | HarmonyOS 6.0.1(21), target and compatible (`build-profile.json5`); hvigor model 6.0.1 |
| Kits | ArkUI only for the sample logic (Ability Kit and Performance Analysis Kit in the template ability) |
| Permissions | None |
| Tested on | Huawei Watch 5, wearable emulator (README) |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | Scrolling page: header, `ProfileCardPreview`, `TabNavigation`, `ControlPanel` builder switching on `activeTab` |
| `entry/src/main/ets/viewmodel/StyleViewModel.ets` | `StyleViewModel` (`@Observed`, `@Track model`): one update method per control, name lookups, `resetAll()` |
| `entry/src/main/ets/model/StyleModels.ets` | `@Observed` models: `BorderStyleModel`, `BorderImageModel` (`app.media.photo`), `OutlineModel`, `BackgroundModel`, `ShapeClipModel`, `PreviewModel` |
| `entry/src/main/ets/model/Constants.ets` | `StyleConstants`: color palettes, border styles, repeat modes, tab, background and shape names |
| `entry/src/main/ets/components/controls/*.ets` | One control panel per tab |
| `entry/src/main/ets/components/HeaderComponent.ets`, `TabNavigation.ets` | Title with Reset, horizontal tab buttons |
| `entry/src/main/ets/components/preview/ProfileCardPreview.ets` | Imported by `Index.ets` but **not in the repository** |

## Before it runs

- `ProfileCardPreview.ets` is missing: `.gitignore` contains a `preview/` pattern, so `entry/src/main/ets/components/preview/` was never committed and the project does not compile as cloned. `Index.ets` passes it `_borderStyle`, `_borderImage`, `_outline`, `_background`, `_clipShape` (model objects) and `_activeTab` (`$activeTab`). Recreate the component and narrow the `.gitignore` entry (`preview/`, `**/preview/**`) so it gets committed.

## Gotchas

- Each control copies model values into local `@State` in `aboutToAppear`, so after `resetAll()` (which replaces `model`) the open panel still shows the old slider values until the tab is switched.
- `ControlPanel` passes `$viewModel` to `BorderImageControl` but `this.viewModel` to the others, all into `@Link` fields; keep one form when editing.

## Build and run

1. Open the repository root in DevEco Studio 6.0.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
