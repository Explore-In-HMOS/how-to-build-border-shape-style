> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS-Wearable Index](https://github.com/Explore-In-HMOS-Wearable/hmos-index).

# How to Build Border Shape Style

A HarmonyOS wearable application demonstrating real-time UI styling with MVVM architecture. Users can customize a profile card's appearance through interactive controls including border styles, border images. Built with ArkTS and ArkUI, the project showcases proper reactive state management using @State, @Link, and @ObjectLink decorators for seamless two-way data binding. The modular component structure makes it easy to extend with additional styling features like outline controls, shape clipping, or background effects. Perfect for developers learning HarmonyOS wearable development and advanced state management patterns.
# Preview

<div align="center">
  <img src="./screenshots/1.png" width="24%" />
  <img src="./screenshots/2.png" width="24%" />
  <img src="./screenshots/3.png" width="24%" />
  <img src="./screenshots/4.png" width="24%" />
</div>

# Use Cases

- Real-time border customization (width, color, radius, style)
- Image and gradient border support
- Tab-based multi-category styling interface
- Instant live preview feedback
- Modular MVVM architecture for easy extensibility
- Reactive state management with ArkUI decorators
- 
# Technology

## Stack

- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS SDK 6.0.0
- **Tools**: DevEco Studio NEXT
- **Libraries**:
    - `@kit.PerformanceAnalysisKit`
    - `@kit.ArkUI`
    - `@kit.AbilityKit`

# Directory Structure

```
└── entry/src/main/ets/
├── model/
│   ├── StyleModels.ets
│   └── Constants.ets
├── viewmodel/
│   └── StyleViewModel.ets
└── pages/
│   ├──Index.ets
├── components/
│   ├── HeaderComponent.ets
│   └── TabNavigation.ets
│   ├── preview/
│   │   ├── ProfileCardPreview.ets
│   └── controls/
│   │    ├── BorderImageControl.ets
│   │    ├── BorderStyleControl.ets
│   │    ├── OutlineControl.ets
│   │    ├── BackgroundControl.ets
│   │    ├── ShapeClipControl.ets

```

# Constraints and Restrictions

## Supported Devices

- Huawei Watch 5
- DevEco Studio wearable simulator

# LICENSE

**How to Build Border Shape Style** is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.
