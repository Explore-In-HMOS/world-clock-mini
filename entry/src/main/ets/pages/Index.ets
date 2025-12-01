import { AddClockPageBuilder, ADD_CLOCK_PAGE } from './AddClockPage';
import { MyWorldClocksPageBuilder, MY_WORLD_CLOCKS_PAGE } from './MyWorldClocksPage';

@Entry
@Component
struct Index {
  @Provide('NavPathStack') pageStack: NavPathStack = new NavPathStack()

  @Builder
  PageMap(name: string) {
    if (name === MY_WORLD_CLOCKS_PAGE) {
      MyWorldClocksPageBuilder();
    } else if (name === ADD_CLOCK_PAGE) {
      AddClockPageBuilder()
    }
  }

  build() {
    Navigation(this.pageStack) {
    }
    .onAppear(() => {
      this.pageStack.pushPathByName(MY_WORLD_CLOCKS_PAGE, null, false);
    })
    .width($r('app.float.px_watch_size'))
    .height($r('app.float.px_watch_size'))
    .borderRadius($r('app.float.px_watch_radius'))
    .backgroundColor($r('app.color.background_color'))
    .hideNavBar(true)
    .hideTitleBar(true)
    .hideBackButton(true)
    .ignoreLayoutSafeArea()
    .navDestination(this.PageMap)
  }
}