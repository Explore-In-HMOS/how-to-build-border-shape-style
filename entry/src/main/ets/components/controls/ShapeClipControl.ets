import { StyleViewModel } from '../../viewmodel/StyleViewModel'
import { StyleConstants } from '../../model/Constants'

@Component
export struct ShapeClipControl {
  @Link viewModel: StyleViewModel
  @State localShape: number = 3
  @State localRadius: number = 2

  aboutToAppear() {
    this.localShape = this.viewModel.model.shapeClip.shape
    this.localRadius = this.viewModel.model.shapeClip.radius
  }

  build() {
    Column({ space: 10 }) {
      Text('Shape Clipping Configuration')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)

      Row() {
        Text('Shape:').fontSize(12).fontColor('#CCCCCC')
        Select(StyleConstants.SHAPE_NAMES.map((name): SelectOption => ({ value: name })))
          .value(this.viewModel.getShapeClipName())
          .onSelect((index: number) => {
            this.localShape = index
            this.viewModel.updateShapeClipType(index)
          })
          .font({ size: 12 })
          .optionFont({ size: 12 })
          .selectedOptionFont({ size: 12, weight: 700 })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)

      if (this.localShape === 2) {
        Column({ space: 6 }) {
          Text(`Corner Radius: ${this.localRadius}px`).fontSize(12).fontColor('#CCCCCC')
          Slider({
            value: this.localRadius,
            min: 0,
            max: 50,
            style: SliderStyle.OutSet
          })
            .trackColor('#2A2A3E')
            .selectedColor('#4ECDC4')
            .onChange((value: number): void => {
              this.localRadius = value
              this.viewModel.updateShapeClipRadius(value)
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
  SliderControl(
    label: string, value: number, min: number, max: number,
    onChange: (value: number) => void
  ) {
    Column({ space: 6 }) {
      Text(label).fontSize(12).fontColor('#CCCCCC')
      Slider({
        value: value,
        min: min,
        max: max,
        style: SliderStyle.OutSet
      })
        .trackColor('#2A2A3E')
        .selectedColor('#4ECDC4')
        .onChange(onChange)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
  }
}