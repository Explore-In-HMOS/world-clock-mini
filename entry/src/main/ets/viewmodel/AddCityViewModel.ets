import AppDatabase from '../database/AppDatabase';
import { StaticCityClock } from '../model/StaticCityClock';
import { Resolve } from '../registry/ServiceRegistry';
import Logger from '../utils/Logger';

@Observed
export default class AddCityViewModel {
  @Resolve(AppDatabase)
  private appDatabase?: AppDatabase;

  async saveCityClock(city: StaticCityClock): Promise<void> {
    try {
      await this.appDatabase?.insertClock(city.name, city.country, city.timeZone);
    } catch (err) {
      Logger.error(`Failed to get insert-clock record. Code:${err.code}, message:${err.message}`);
    }
  }
}