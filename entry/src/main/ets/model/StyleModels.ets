@Observed
export class BorderStyleModel {
  width: number = 2
  color: string = '#4ECDC4'
  radius: number = 12
  style: BorderStyle = BorderStyle.Solid
}

@Observed
export class WearableStyleModel {
  borderStyle: BorderStyleModel = new BorderStyleModel()
  borderImage: BorderImageModel = new BorderImageModel()
  preview: PreviewModel = new PreviewModel()
  outline: OutlineModel = new OutlineModel()
  background: BackgroundModel = new BackgroundModel()
  shapeClip: ShapeClipModel = new ShapeClipModel()
}

@Observed
export class BorderImageModel {
  sourceType: Resource = $r('app.media.photo')
  slice: number = 2
  width: number = 2
  outset: number = 0
  repeat: RepeatMode = RepeatMode.Repeat
  fill: boolean = false
}

@Observed
export class PreviewModel {
  activeTab: number = 0
}

@Observed
export class OutlineModel {
  enabled: boolean = false
  width: number = 3
  color: string = '#3498db'
  radius: number = 2
}

@Observed
export class BackgroundModel {
  type: number = 0 // 0: color, 1: gradient
  color: string = '#1A1A2E'
  blur: number = 0
  image: Resource = $r('app.media.background')
}

@Observed
export class ShapeClipModel {
  shape: number = 0
  radius: number = 20
}