import { SizeConstants } from '../constants/SizeConstants';

@Component
export struct CityCard {
  @Prop
  @Require
  cityName: string;
  @Prop
  @Require
  cityCountry: string;
  @Prop
  @Require
  isSelected: boolean;
  @Require
  onCardClicked: () => void;

  build() {
    Column() {
      Text(this.cityName)
        .fontSize($r('app.float.list_item_city_name_font_size'))
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.on_primary_color'))
        .textAlign(TextAlign.Start)
      Blank().height($r('app.float.margin_2'))
      Text(this.cityCountry)
        .fontSize($r('app.float.list_item_diff_font_size'))
        .fontColor($r('app.color.on_primary_color'))
        .textAlign(TextAlign.Start)
    }
    .width(SizeConstants.FULL_PERCENT)
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
    .backgroundColor($r('app.color.primary_color'))
    .borderWidth(1)
    .borderRadius($r('app.float.margin_16'))
    .borderColor(this.isSelected ? $r('app.color.brand_color') : Color.Transparent)
    .onClick(this.onCardClicked)
    .padding({
      left: $r('app.float.margin_12'),
      top: $r('app.float.margin_8'),
      right: $r('app.float.margin_12'),
      bottom: $r('app.float.margin_8')
    })
  }
}