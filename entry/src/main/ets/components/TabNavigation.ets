import { StyleConstants } from '../model/Constants'
import { StyleViewModel } from '../viewmodel/StyleViewModel'

@Component
export struct TabNavigation {
  @Link viewModel: StyleViewModel
  @Link activeTab: number
  @State localActiveTab: number = -1

  aboutToAppear() {
    this.localActiveTab = this.viewModel.model.preview.activeTab
  }

  build() {
    Scroll() {
      Row({ space: 8 }) {
        ForEach(StyleConstants.TAB_NAMES, (tabName: string, index: number) => {
          Button(tabName)
            .fontSize(11)
            .height(30)
            .width(110)
            .backgroundColor(this.localActiveTab === index ? '#4ECDC4' : '#2A2A3E')
            .onClick(() => {
              this.activeTab = index
              this.localActiveTab = index
              this.viewModel.updateActiveTab(index)
            }
            )
        }, (item: string, index: number) => item)
      }
      .padding({ left: 4, right: 4 })
    }
    .scrollable(ScrollDirection.Horizontal)
    .scrollBar(BarState.Off)
    .width('100%')
    .backgroundColor('#1A1A2E')
    .padding({ top: 4, bottom: 4 })
  }
}