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
  ColorMetrics
} from '@kit.ArkUI';
import { ClockTimeCard } from '../components/ClockTimeCard';
import { SizeConstants } from '../constants/SizeConstants';
import MyClocksViewModel from '../viewmodel/MyClocksViewModel';
import { ADD_CLOCK_PAGE } from './AddClockPage';
import { SavedClock } from '../model/SavedClock';

export const MY_WORLD_CLOCKS_PAGE = 'MyWorldClocksPage';

@Builder
export function MyWorldClocksPageBuilder() {
  MyWorldClocksPage();
}

interface HeaderParamsInterface {
  currentTime: string;
}

@Builder
function buildHeader(params: HeaderParamsInterface) {
  Text(params.currentTime)
    .fontSize($r('app.float.list_item_time_font_size'))
    .fontWeight(FontWeight.Bold)
    .fontColor($r('app.color.on_primary_color'))
    .textAlign(TextAlign.Center)
    .width(SizeConstants.FULL_PERCENT)
    .margin({ top: $r('app.float.margin_6') })
}

@Component
struct MyWorldClocksPage {
  @Consume('NavPathStack') private pageStack: NavPathStack;
  @State private viewModel: MyClocksViewModel = new MyClocksViewModel();
  @State currentMinsDate?: Date = undefined;
  @State currentTime: string = '';
  private timerId: number = -1;
  private headerComponent: ComponentContent<HeaderParamsInterface> =
    new ComponentContent<HeaderParamsInterface>(this.getUIContext(), wrapBuilder(buildHeader),
      { currentTime: this.currentTime });
  private bottomOptions = new ArcButtonOptions({
    label: $r('app.string.add_clock'),
    styleMode: ArcButtonStyleMode.CUSTOM,
    fontSize: LengthMetrics.resource($r('app.float.list_header_font_size')),
    shadowEnabled: true,
    backgroundColor: ColorMetrics.resourceColor($r('app.color.brand_color')),
    fontColor: ColorMetrics.resourceColor($r('app.color.on_brand_color')),
    pressedFontColor: ColorMetrics.resourceColor($r('app.color.on_brand_color')),
    shadowColor: ColorMetrics.resourceColor($r('app.color.background_color')),
    onClick: () => {
      this.pageStack.pushPathByName(ADD_CLOCK_PAGE, null, () => {
        this.viewModel.loadClocks();
      });
    }
  });

  aboutToAppear(): void {
    this.viewModel.loadClocks();
    // update immediately
    this.updateTime()

    // then update every second
    this.timerId = setInterval(() => {
      this.updateTime()
    }, 1000)
  }

  aboutToDisappear() {
    // clear interval to avoid leaks
    if (this.timerId !== -1) {
      clearInterval(this.timerId)
      this.timerId = -1
    }
  }

  private updateTime() {
    const now = new Date()
    const hh = now.getHours().toString().padStart(2, '0')
    const mm = now.getMinutes().toString().padStart(2, '0')
    const ss = now.getSeconds().toString().padStart(2, '0')

    const currentDateMins = this.currentMinsDate?.getMinutes().toString().padStart(2, '0')
    if (currentDateMins !== mm) {
      this.currentMinsDate = now;
    }
    this.currentTime = `${hh}:${mm}:${ss}`; // 24h format HH:mm:ss
    this.headerComponent.update({ currentTime: this.currentTime });
  }

  @Builder
  private itemEnd(clock: SavedClock) {
    Row() {
      Button() {
        SymbolGlyph($r('sys.symbol.trash'))
          .fontSize($r('app.float.list_header_font_size'))
          .fontColor([$r('app.color.on_brand_color')])
      }
      .padding($r('app.float.margin_6'))
      .backgroundColor($r('app.color.brand_color'))
      .type(ButtonType.Circle)
      .fontColor($r('app.color.on_brand_color'))
      .margin($r('app.float.margin_4'))
      .onClick(() => {
        this.viewModel.deleteClock(clock);
      })
    }
    .padding($r('app.float.margin_4'))
    .justifyContent(FlexAlign.SpaceEvenly)
  }

  build() {
    NavDestination() {
      Stack() {
        ArcList({ header: this.headerComponent }) {
          if (this.viewModel.isEmptyData) {
            ArcListItem() {
              Text($r('app.string.empty_world_clocks'))
                .fontSize($r('app.float.empty_list_font_size'))
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.on_primary_color'))
                .textAlign(TextAlign.Center)
                .width(SizeConstants.PERCENT_80)
            }
          }

          LazyForEach(this.viewModel.datasource, (cityClock: SavedClock) => {
            ArcListItem() {
              ClockTimeCard({
                currentMinsDate: this.currentMinsDate,
                cityName: cityClock.name,
                cityCountry: cityClock.country,
                cityTimezone: cityClock.timeZone
              })
            }
            .width(SizeConstants.PERCENT_86)
            .swipeAction({
              end: {
                builder: () => this.itemEnd(cityClock),
                onAction: () => {
                  this.getUIContext().animateTo({ duration: 1000 }, () => {
                    this.viewModel.deleteClock(cityClock);
                  })
                },
                actionAreaDistance: 56,
              }
            })
          }, (cityClock: SavedClock, index: number) => `${cityClock.id}-${index}`)

        }
        .space(LengthMetrics.resource($r('app.float.margin_8')))
        .focusable(true)
        .focusOnTouch(true)
        .defaultFocus(true)
        .width(SizeConstants.FULL_PERCENT)
        .height(SizeConstants.FULL_PERCENT)

        ArcButton({
          options: this.bottomOptions
        }).align(Alignment.Bottom)
      }
      .borderRadius($r('app.float.px_watch_radius'))
      .backgroundColor($r('app.color.background_color'))
      .alignContent(Alignment.Bottom)
    }
    .borderRadius($r('app.float.px_watch_radius'))
    .backgroundColor($r('app.color.background_color'))
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}