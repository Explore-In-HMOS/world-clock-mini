import Logger from '../utils/Logger';
import AppDatabase from './AppDatabase';
import { BusinessError } from '@kit.BasicServicesKit';
import { RDBBuilder } from './RDBBuilder';
import { relationalStore } from '@kit.ArkData';
import { SavedClock } from '../model/SavedClock';
import { CLOCKS_TABLE } from './tables/ClocksTable';

export class AppDatabaseImpl extends AppDatabase {
  private readonly readyDatabase: Promise<relationalStore.RdbStore>;

  constructor(context: Context) {
    super();
    this.readyDatabase = new RDBBuilder({ dbName: 'my_world_clocks.db' })
      .build(context)
      .then((store) => {
        Logger.info(`Succeeded in getting RdbStore, version: ${store.version}`);
        return store
      })
      .catch((err: BusinessError) => {
        const message = `Failed to get RdbStore. Code:${err.code}, message:${err.message}`;
        Logger.error(message);
        throw new Error(message);
      });
  }

  async onDispose(): Promise<void> {
    const database = await this.readyDatabase;
    database.close();
  }


  async getClocksByTimezone(timezone: string): Promise<SavedClock[]> {
    const database = await this.readyDatabase;
    const predicates = new relationalStore.RdbPredicates(CLOCKS_TABLE.tableName)
      .equalTo('timezone', timezone);
    try {
      const resultSet = await database.query(predicates, CLOCKS_TABLE.columns);
      if (!resultSet || resultSet.rowCount === 0) {
        return [];
      }

      const results: SavedClock[] = [];
      while (resultSet.goToNextRow()) {
        const clock: SavedClock = {
          id: resultSet.getLong(resultSet.getColumnIndex('id')),
          name: resultSet.getString(resultSet.getColumnIndex('name')),
          country: resultSet.getString(resultSet.getColumnIndex('country')),
          timeZone: resultSet.getString(resultSet.getColumnIndex('timezone')),
        };
        results.push(clock);
      }
      return results;
    } catch (err) {
      return [];
    }
  }

  async insertClock(name: string, country: string, timezone: string): Promise<number | undefined> {
    const sameTimezonesCities = await this.getClocksByTimezone(timezone);
    if (sameTimezonesCities.length > 0) {
      return undefined;
    }

    const database = await this.readyDatabase;
    const valueBucket: relationalStore.ValuesBucket = {
      'name': name,
      'country': country,
      'timezone': timezone
    };
    const clockId = await database.insert(CLOCKS_TABLE.tableName, valueBucket);
    if (clockId === -1) {
      throw new Error(`Failed to insert Clock record, tripId: ${clockId}`);
    } else {
      Logger.info(`Succeeded insertClock in RdbStore with id: ${clockId}`);
      return clockId;
    }
  }

  async getClocks(): Promise<SavedClock[]> {
    const database = await this.readyDatabase;
    const predicates = new relationalStore.RdbPredicates(CLOCKS_TABLE.tableName)
      .orderByAsc('id');
    try {
      const resultSet = await database.query(predicates, CLOCKS_TABLE.columns);
      if (!resultSet || resultSet.rowCount === 0) {
        return [];
      }

      const results: SavedClock[] = [];
      while (resultSet.goToNextRow()) {
        const clock: SavedClock = {
          id: resultSet.getLong(resultSet.getColumnIndex('id')),
          name: resultSet.getString(resultSet.getColumnIndex('name')),
          country: resultSet.getString(resultSet.getColumnIndex('country')),
          timeZone: resultSet.getString(resultSet.getColumnIndex('timezone')),
        };
        results.push(clock);
      }
      return results;
    } catch (err) {
      return [];
    }
  }

  async deleteClock(clock: SavedClock): Promise<void> {
    const database = await this.readyDatabase;
    const predicates = new relationalStore.RdbPredicates(CLOCKS_TABLE.tableName)
      .equalTo('id', clock.id);
    try {
      await database.delete(predicates);
      Logger.info(`Success delete operations`);
    } catch (err) {
      Logger.error(`Failed to delete rows. Code:${err.code}, message:${err.message}`);
    }
  }
}