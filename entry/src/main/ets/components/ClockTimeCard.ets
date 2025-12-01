import { getCityTime, getTimeDifferenceLabel } from '../utils/Utils';

@Component
export struct ClockTimeCard {
  @Prop
  @Require
  currentMinsDate: Date;
  @Prop
  @Require
  cityName: string;
  @Prop
  @Require
  cityCountry: string;
  @Prop
  @Require
  cityTimezone: string;

  build() {
    Row() {
      Column() {
        Text(getTimeDifferenceLabel(this.currentMinsDate, this.cityTimezone))
          .fontSize($r('app.float.list_item_diff_font_size'))
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.on_primary_color'))
          .textAlign(TextAlign.Start)
        Blank().height($r('app.float.margin_2'))

        Text(this.cityName)
          .fontSize($r('app.float.list_item_city_font_size'))
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.on_primary_color'))
          .textAlign(TextAlign.Start)

        Text(this.cityCountry)
          .fontSize($r('app.float.list_item_country_font_size'))
          .fontColor($r('app.color.on_primary_color'))
          .textAlign(TextAlign.Start)
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      .justifyContent(FlexAlign.Start)

      Text(getCityTime(this.currentMinsDate, this.cityTimezone))
        .fontSize($r('app.float.list_item_time_font_size'))
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.on_primary_color'))
        .textAlign(TextAlign.Start)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .justifyContent(FlexAlign.Start)
    .backgroundColor($r('app.color.primary_color'))
    .borderRadius($r('app.float.margin_16'))
    .padding({
      left: $r('app.float.margin_12'),
      top: $r('app.float.margin_8'),
      right: $r('app.float.margin_12'),
      bottom: $r('app.float.margin_8')
    })
    .align(Alignment.Start)

  }
}