import { BackgroundControl } from '../components/controls/BackgroundControl'
import { BorderImageControl } from '../components/controls/BorderImageControl'
import { BorderStyleControl } from '../components/controls/BorderStyleControl'
import { OutlineControl } from '../components/controls/OutlineControl'
import { ShapeClipControl } from '../components/controls/ShapeClipControl'
import { HeaderComponent } from '../components/HeaderComponent'
import { ProfileCardPreview } from '../components/preview/ProfileCardPreview'
import { TabNavigation } from '../components/TabNavigation'
import { StyleViewModel } from '../viewmodel/StyleViewModel'

@Entry
@Component
struct Index {
  @State viewModel: StyleViewModel = new StyleViewModel()
  @State activeTab: number = 0

  build() {
    Scroll() {
      Column() {
        HeaderComponent({ viewModel: $viewModel }).margin({ top: 26 })

        Column() {
          ProfileCardPreview({
            _borderStyle: this.viewModel.model.borderStyle,
            _borderImage: this.viewModel.model.borderImage,
            _outline: this.viewModel.model.outline,
            _background: this.viewModel.model.background,
            _clipShape: this.viewModel.model.shapeClip,
            _activeTab: $activeTab
          })
            .margin(16)

          TabNavigation({
            viewModel: $viewModel,
            activeTab: $activeTab
          })
        }
        .width('100%')

        Column() {
          this.ControlPanel()
        }
        .padding(16)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0A0A0A')
  }

  @Builder
  ControlPanel() {
    if (this.activeTab === 0) {
      BorderImageControl({ viewModel: $viewModel })
    } else if (this.activeTab === 1) {
      BorderStyleControl({ viewModel: this.viewModel })
    } else if (this.activeTab === 2) {
      OutlineControl({ viewModel: this.viewModel })
    } else if (this.activeTab === 3) {
      BackgroundControl({ viewModel: this.viewModel })
    } else if (this.activeTab === 4) {
      ShapeClipControl({ viewModel: this.viewModel })
    }
  }
}