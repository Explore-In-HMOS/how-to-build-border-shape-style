import { StyleViewModel } from '../../viewmodel/StyleViewModel'
import { StyleConstants } from '../../model/Constants'

@Component
export struct OutlineControl {
  @Link viewModel: StyleViewModel
  @State localWidth: number = 3
  @State localRadius: number = 2
  @State localColor: string = ''

  aboutToAppear() {
    this.localWidth = this.viewModel.model.outline.width
    this.localRadius = this.viewModel.model.outline.radius
    this.localColor = this.viewModel.model.outline.color
  }

  build() {
    Column({ space: 10 }) {
      Text('Outline Configuration')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)

      Row() {
        Text('Enable Outline:').fontSize(12).fontColor('#CCCCCC')
        Toggle({ type: ToggleType.Switch, isOn: this.viewModel.model.outline.enabled })
          .onChange((isOn: boolean) => {
            this.viewModel.toggleOutline(isOn)
          })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)

      // Width
      Column({ space: 6 }) {
        Text(`Width: ${this.localWidth}px`)
          .fontSize(12)
          .fontColor('#CCCCCC')

        Slider({
          value: this.localWidth,
          min: 0,
          max: 10,
          step: 1,
          style: SliderStyle.OutSet
        })
          .trackColor('#2A2A3E')
          .selectedColor('#4ECDC4')
          .onChange((value: number) => {
            this.localWidth = Math.round(value)
            this.viewModel.updateOutlineWidth(this.localWidth)
          })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)

      // Color
      Row() {
        Text('Color:').fontSize(12).fontColor('#CCCCCC')
        Row({ space: 6 }) {
          ForEach(StyleConstants.OUTLINE_COLORS, (color: string) => {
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
          max: 20,
          step: 1,
          style: SliderStyle.OutSet
        })
          .trackColor('#2A2A3E')
          .selectedColor('#4ECDC4')
          .onChange((value: number) => {
            this.localRadius = Math.round(value)
            this.viewModel.updateOutlineRadius(this.localRadius)
          })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)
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
        this.viewModel.updateOutlineColor(color)
      })
  }
}