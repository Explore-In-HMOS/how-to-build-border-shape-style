import { StyleViewModel } from '../../viewmodel/StyleViewModel'
import { StyleConstants } from '../../model/Constants'

@Component
export struct BorderStyleControl {
  @Link viewModel: StyleViewModel
  @State localWidth: number = 2
  @State localRadius: number = 12
  @State localColor: string = ''

  aboutToAppear() {
    this.localWidth = this.viewModel.model.borderStyle.width
    this.localRadius = this.viewModel.model.borderStyle.radius
    this.localColor = this.viewModel.model.borderStyle.color
  }

  build() {
    Column({ space: 10 }) {
      Text('Border Style Configuration')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)

      Column({ space: 6 }) {
        Text(`Width: ${this.localWidth}px`)
          .fontSize(12)
          .fontColor('#CCCCCC')

        Slider({
          value: this.localWidth,
          min: 0,
          max: 20,
          step: 1,
          style: SliderStyle.OutSet
        })
          .trackColor('#2A2A3E')
          .selectedColor('#4ECDC4')
          .onChange((value: number) => {
            this.localWidth = Math.round(value)
            this.viewModel.updateBorderWidth(this.localWidth)
          })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)

      Row() {
        Text('Color:')
          .fontSize(12)
          .fontColor('#CCCCCC')

        Row({ space: 6 }) {
          ForEach(StyleConstants.BORDER_COLORS, (color: string) => {
            this.ColorButton(color)
          }, (item: string) => item)
        }
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)

      Column({ space: 6 }) {
        Text(`Radius: ${this.localRadius}px`)
          .fontSize(12)
          .fontColor('#CCCCCC')

        Slider({
          value: this.localRadius,
          min: 0,
          max: 50,
          step: 1,
          style: SliderStyle.OutSet
        })
          .trackColor('#2A2A3E')
          .selectedColor('#4ECDC4')
          .onChange((value: number) => {
            this.localRadius = Math.round(value)
            this.viewModel.updateBorderRadius(this.localRadius)
          })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)

      Row() {
        Text('Style:')
          .fontSize(12)
          .fontColor('#CCCCCC')

        Select(StyleConstants.BORDER_STYLE_NAMES.map((name): SelectOption => ({ value: name })))
          .value(this.viewModel.getBorderStyleName())
          .onSelect((index: number) => {
            this.viewModel.updateBorderStyle(StyleConstants.BORDER_STYLES[index])
          })
          .font({ size: 12 })
          .optionFont({ size: 12 })
          .selectedOptionFont({ size: 12, weight: 700 })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ bottom: 38 })
    }
    .alignItems(HorizontalAlign.Start)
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
        this.viewModel.updateBorderColor(color)
      })
  }
}