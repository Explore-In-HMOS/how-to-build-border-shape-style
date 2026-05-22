import { WearableStyleModel } from '../model/StyleModels'
import { StyleConstants } from '../model/Constants'

@Observed
export class StyleViewModel {
  @Track
  model: WearableStyleModel = new WearableStyleModel()

  updateBorderImageSlice(value: number) {
    this.model.borderImage.slice = Math.round(value)
  }

  updateBorderImageWidth(value: number) {
    this.model.borderImage.width = Math.round(value)
  }

  updateBorderImageOutset(value: number) {
    this.model.borderImage.outset = Math.round(value)
  }

  updateBorderImageRepeat(mode: RepeatMode) {
    this.model.borderImage.repeat = mode
  }

  updateBorderImageFill(fill: boolean) {
    this.model.borderImage.fill = fill
  }

  updateBorderWidth(value: number) {
    this.model.borderStyle.width = Math.round(value)
  }

  updateBorderColor(color: string) {
    this.model.borderStyle.color = color
  }

  updateBorderRadius(value: number) {
    this.model.borderStyle.radius = Math.round(value)
  }

  updateBorderStyle(style: BorderStyle) {
    this.model.borderStyle.style = style
  }

  getBorderStyleName(): string {
    const index = StyleConstants.BORDER_STYLES.indexOf(this.model.borderStyle.style)
    return StyleConstants.BORDER_STYLE_NAMES[index] || 'Solid'
  }

  getRepeatModeName(): string {
    const index = StyleConstants.REPEAT_MODES.indexOf(this.model.borderImage.repeat)
    return StyleConstants.REPEAT_MODE_NAMES[index] || 'Stretch'
  }

  getBackgroundTypeName(): string {
    return StyleConstants.BG_TYPE_NAMES[this.model.background.type]
  }

  getShapeClipName(): string {
    return StyleConstants.SHAPE_NAMES[this.model.shapeClip.shape]
  }

  updateActiveTab(tab: number) {
    this.model.preview.activeTab = tab
  }

  resetAll() {
    this.model = new WearableStyleModel()
  }

  toggleOutline(enabled: boolean) {
    this.model.outline.enabled = enabled
  }

  updateOutlineWidth(value: number) {
    this.model.outline.width = Math.round(value)
  }

  updateOutlineColor(color: string) {
    this.model.outline.color = color
  }

  updateOutlineRadius(value: number) {
    this.model.outline.radius = Math.round(value)
  }

  updateBackgroundType(type: number) {
    this.model.background.type = type
  }

  updateBackgroundColor(color: string) {
    this.model.background.color = color
  }

  updateBackgroundBlur(value: number) {
    this.model.background.blur = Math.round(value)
  }

  updateShapeClipType(shape: number) {
    this.model.shapeClip.shape = shape
  }

  updateShapeClipRadius(value: number) {
    this.model.shapeClip.radius = Math.round(value)
  }
}