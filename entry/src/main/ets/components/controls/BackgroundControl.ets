import { StyleViewModel } from '../../viewmodel/StyleViewModel'
import { StyleConstants } from '../../model/Constants'

@Component
export struct BackgroundControl {
  @Link viewModel: StyleViewModel
  @State localBlur: number = 0
  @State localType: number = 0
  @State localColor: string = ''

  aboutToAppear() {
    this.localBlur = this.viewModel.model.background.blur
    this.localType = this.viewModel.model.background.type
    this.localColor = this.viewModel.model.background.color
  }

  build() {
    Column({ space: 10 }) {
      Text('Background Configuration')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)

      Row() {
        Text('Type:').fontSize(12).fontColor('#CCCCCC')
        Select(StyleConstants.BG_TYPE_NAMES.map((name): SelectOption => ({ value: name })))
          .value(this.viewModel.getBackgroundTypeName())
          .onSelect((index: number) => {
            this.localType = index
            this.viewModel.updateBackgroundType(index)
          })
          .font({ size: 12 })
          .optionFont({ size: 12 })
          .selectedOptionFont({ size: 12, weight: 700 })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)

      if (this.localType === 0) {
        Row() {
          Text('Color:').fontSize(12).fontColor('#CCCCCC')
          Row({ space: 6 }) {
            ForEach(StyleConstants.BG_COLORS, (color: string) => {
              this.ColorButton(color)
            }, (item: string) => item)
          }
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
      }

      if (this.localType === 2) {
        Column({ space: 6 }) {
          Text(`Blur: ${this.localBlur}px`)
            .fontSize(12)
            .fontColor('#CCCCCC')

          Slider({
            value: this.localBlur,
            min: 0,
            max: 30,
            step: 1,
            style: SliderStyle.OutSet
          })
            .trackColor('#2A2A3E')
            .selectedColor('#4ECDC4')
            .onChange((value: number) => {
              this.localBlur = Math.round(value)
              this.viewModel.updateBackgroundBlur(this.localBlur)
            })
        }
        .width('100%')
        .alignItems(HorizontalAlign.Start)
      }
    }
    .alignItems(HorizontalAlign.Start)
    .margin({ bottom: 38 })
  }

  @Builder
  ColorButton(color: string) {
    Stack()
      .width(26)
      .height(26)
      .backgroundColor(color)
      .borderRadius(15)
      .border({
        width: this.localColor === color ? 3 : 1,
        color: '#FFFFFF'
      })
      .onClick(() => {
        this.localColor = color
        this.viewModel.updateBackgroundColor(color)
      })
  }
}