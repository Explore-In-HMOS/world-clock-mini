import AppDatabase from '../database/AppDatabase';
import { SavedClock } from '../model/SavedClock';
import { Resolve } from '../registry/ServiceRegistry';
import { ClocksDataSource } from './ClocksDataSource';

@Observed
export default class MyClocksViewModel {
  @Resolve(AppDatabase)
  private appDatabase?: AppDatabase;
  @Track
  isEmptyData: boolean = true;
  @Track
  datasource: ClocksDataSource = new ClocksDataSource();

  async deleteClock(clock: SavedClock) {
    this.datasource.deleteData(clock);
    this.isEmptyData = this.datasource.totalCount() <= 0;
    await this.appDatabase?.deleteClock(clock);
  }

  async loadClocks() {
    if (!this.appDatabase) {
      return;
    }

    const clocks = await this.appDatabase.getClocks();
    this.isEmptyData = clocks.length <= 0
    this.datasource.clearDataList();
    this.datasource.addDataList(clocks);
  }
}