import { StyleViewModel } from '../viewmodel/StyleViewModel'

@Component
export struct HeaderComponent {
  @Link viewModel: StyleViewModel

  build() {
    Column() {
      Text('Profile Styling')
        .fontSize(18)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)

      Blank()

      Button('Reset')
        .fontSize(12)
        .height(22)
        .backgroundColor('#e74c3c')
        .onClick(() => {
          this.viewModel.resetAll()
        })
    }
    .width('100%')
    .height(52)
    .padding({ left: 16, right: 16 })
  }
}