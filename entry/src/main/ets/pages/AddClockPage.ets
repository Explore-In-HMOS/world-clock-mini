import {
  LengthMetrics,
  ArcList,
  ArcListItem,
  ArcListAttribute,
  ArcListItemAttribute,
  ComponentContent,
  ArcButton,
  ArcButtonOptions,
  ArcButtonStyleMode,
  ColorMetrics,
  ArcAlphabetIndexer,
  ArcAlphabetIndexerAttribute,
  ArcButtonPosition
} from '@kit.ArkUI';
import { CityCard } from '../components/CityCard';
import { SizeConstants } from '../constants/SizeConstants';
import { StaticCityClock } from '../model/StaticCityClock';
import { ALL_CITIES, CITY_ALPHABETS } from '../model/CityClocksData';
import AddCityViewModel from '../viewmodel/AddCityViewModel';

export const ADD_CLOCK_PAGE = 'AddClockPage';

@Builder
export function AddClockPageBuilder() {
  AddClockPage();
}

@Builder
function buildHeader() {
  Text($r('app.string.select_city'))
    .fontSize($r('app.float.list_header_font_size'))
    .fontWeight(FontWeight.Bold)
    .fontColor($r('app.color.on_primary_color'))
    .textAlign(TextAlign.Center)
    .width(SizeConstants.FULL_PERCENT)
    .margin({ top: $r('app.float.margin_6') })
}

@Component
struct AddClockPage {
  @Consume('NavPathStack') private pageStack: NavPathStack;
  @State indexerIndex: number = 0;
  private scrollerForList: Scroller = new Scroller();
  @State
  private viewModel: AddCityViewModel = new AddCityViewModel();
  @State
  private selectedCity?: StaticCityClock = undefined;
  private headerComponent: ComponentContent<Object> =
    new ComponentContent(this.getUIContext(), wrapBuilder(buildHeader));
  private bottomBtnOptions: ArcButtonOptions = new ArcButtonOptions({
    position: ArcButtonPosition.BOTTOM_EDGE,
    label: $r('app.string.add_clock'),
    styleMode: ArcButtonStyleMode.CUSTOM,
    fontSize: LengthMetrics.resource($r('app.float.list_header_font_size')),
    shadowEnabled: true,
    backgroundColor: ColorMetrics.resourceColor($r('app.color.disabled_color')),
    fontColor: ColorMetrics.resourceColor($r('app.color.font_disabled_color')),
    shadowColor: ColorMetrics.resourceColor($r('app.color.background_color')),
    pressedFontColor: ColorMetrics.resourceColor($r('app.color.font_disabled_color')),
  });

  activateButton() {
    this.bottomBtnOptions.backgroundColor = ColorMetrics.resourceColor($r('app.color.brand_color'))
    this.bottomBtnOptions.fontColor = ColorMetrics.resourceColor($r('app.color.on_brand_color'))
    this.bottomBtnOptions.shadowColor = ColorMetrics.resourceColor($r('app.color.background_color'))
    this.bottomBtnOptions.pressedFontColor = ColorMetrics.resourceColor($r('app.color.on_brand_color'))
    this.bottomBtnOptions.onClick = async () => {
      if (this.selectedCity) {
        await this.viewModel.saveCityClock(this.selectedCity);
        this.pageStack.pop({ result: true });
      }
    }
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Stack() {
            ArcList({ header: this.headerComponent, scroller: this.scrollerForList, initialIndex: 0 }) {
              ForEach(ALL_CITIES, (city: StaticCityClock) => {
                ArcListItem() {
                  CityCard({
                    cityName: city.name,
                    cityCountry: city.country,
                    isSelected: city.id === this.selectedCity?.id,
                    onCardClicked: () => {
                      this.selectedCity = city;
                      this.activateButton();
                    }
                  })
                }
                .width(SizeConstants.PERCENT_86)
              }, (city: StaticCityClock) => city.name)
            }
            .scrollBar(BarState.Off)
            .onScrollIndex((_firstIndex: number, _lastIndex: number, centerIndex: number) => {
              if (centerIndex < ALL_CITIES.length) {
                const currentCity = ALL_CITIES[centerIndex];
                const letterIndex = CITY_ALPHABETS.indexOf(currentCity.name.charAt(0));
                if (letterIndex !== -1) {
                  this.indexerIndex = letterIndex;
                }
              }
            })
            .space(LengthMetrics.resource($r('app.float.margin_4')))
            .focusable(true)
            .focusOnTouch(true)
            .defaultFocus(true)
            .width(SizeConstants.FULL_PERCENT)
            .height(SizeConstants.FULL_PERCENT)

            ArcButton({
              options: this.bottomBtnOptions
            })

            ArcAlphabetIndexer({ arrayValue: CITY_ALPHABETS, selected: 0 })
              .autoCollapse(true)
              .width($r('app.float.px_watch_size'))
              .height($r('app.float.px_watch_size'))
              .usePopup(false)
              .selected(this.indexerIndex)
              .onSelect((index: number) => {
                this.indexerIndex = index;
                const selectedLetter = CITY_ALPHABETS[index];
                if (selectedLetter) {
                  const cityIndex = ALL_CITIES.findIndex((city) => city.name.startsWith(selectedLetter));
                  if (cityIndex > -1) {
                    this.scrollerForList.scrollToIndex(cityIndex);
                  }
                }
              })
              .hitTestBehavior(HitTestMode.Transparent)
              .selectedColor(ColorMetrics.resourceColor($r('app.color.on_brand_color')))
              .selectedBackgroundColor(ColorMetrics.resourceColor($r('app.color.brand_color')))
              .color(ColorMetrics.resourceColor($r('app.color.brand_color')))
              .itemSize(LengthMetrics.resource($r('app.float.24px')))
          }
          .width(SizeConstants.FULL_PERCENT)
          .height(SizeConstants.FULL_PERCENT)
          .alignContent(Alignment.Bottom)
        }
        .width(SizeConstants.FULL_PERCENT)
        .height(SizeConstants.FULL_PERCENT)
      }
    }
    .borderRadius($r('app.float.px_watch_radius'))
    .backgroundColor($r('app.color.background_color'))
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}