import { StyleViewModel } from '../../viewmodel/StyleViewModel'
import { StyleConstants } from '../../model/Constants'

@Component
export struct BorderImageControl {
  @Link viewModel: StyleViewModel
  @State localSlice: number = 0
  @State localWidth: number = 3
  @State localOutset: number = 0
  @State localFill: boolean = false

  aboutToAppear() {
    this.localSlice = this.viewModel.model.borderImage.slice
    this.localWidth = this.viewModel.model.borderImage.width
    this.localOutset = this.viewModel.model.borderImage.outset
    this.localFill = this.viewModel.model.borderImage.fill
  }

  build() {
    Column({ space: 10 }) {
      Text('Border Image Configuration')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)

      Row() {
        Text('Source Type:').fontSize(12).fontColor('#CCCCCC')
        Text('Image').fontSize(12).fontWeight(700).fontColor('#CCCCCC')
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)

      Column({ space: 6 }) {
        Text(`Slice: ${this.localSlice}px`)
          .fontSize(12)
          .fontColor('#CCCCCC')

        Slider({
          value: this.localSlice,
          min: 0,
          max: 30,
          step: 1,
          style: SliderStyle.OutSet
        })
          .trackColor('#2A2A3E')
          .selectedColor('#4ECDC4')
          .onChange((value: number) => {
            this.localSlice = Math.round(value)
            this.viewModel.updateBorderImageSlice(this.localSlice)
          })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)

      Column({ space: 6 }) {
        Text(`Width: ${this.localWidth}px`)
          .fontSize(12)
          .fontColor('#CCCCCC')

        Slider({
          value: this.localWidth,
          min: 0,
          max: 30,
          step: 1,
          style: SliderStyle.OutSet
        })
          .trackColor('#2A2A3E')
          .selectedColor('#4ECDC4')
          .onChange((value: number) => {
            this.localWidth = Math.round(value)
            this.viewModel.updateBorderImageWidth(this.localWidth)
          })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)

      Column({ space: 6 }) {
        Text(`Outset: ${this.localOutset}px`)
          .fontSize(12)
          .fontColor('#CCCCCC')

        Slider({
          value: this.localOutset,
          min: 0,
          max: 30,
          step: 1,
          style: SliderStyle.OutSet
        })
          .trackColor('#2A2A3E')
          .selectedColor('#4ECDC4')
          .onChange((value: number) => {
            this.localOutset = Math.round(value)
            this.viewModel.updateBorderImageOutset(this.localOutset)
          })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)

      Row() {
        Text('Repeat Mode:').fontSize(12).fontColor('#CCCCCC')
        Select(StyleConstants.REPEAT_MODE_NAMES.map((name): SelectOption => ({ value: name })))
          .value(this.viewModel.getRepeatModeName())
          .onSelect((index: number) => {
            this.viewModel.updateBorderImageRepeat(StyleConstants.REPEAT_MODES[index])
          })
          .font({ size: 12 })
          .optionFont({ size: 12 })
          .selectedOptionFont({ size: 12, weight: 700 })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)

      Row() {
        Text('Fill Center:').fontSize(12).fontColor('#CCCCCC')
        Toggle({ type: ToggleType.Switch, isOn: this.localFill })
          .onChange((isOn: boolean) => {
            this.localFill = isOn
            this.viewModel.updateBorderImageFill(isOn)
          })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ bottom: 38 })
    }
    .alignItems(HorizontalAlign.Start)
  }
}