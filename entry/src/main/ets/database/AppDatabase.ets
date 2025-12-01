import { SavedClock } from '../model/SavedClock';
import Injectable from '../registry/Injectable';

export default abstract class AppDatabase implements Injectable {
  abstract onDispose(): void

  abstract getClocksByTimezone(timezone: string): Promise<SavedClock[]>

  abstract insertClock(name: string, country: string, timezone: string): Promise<number | undefined>

  abstract getClocks(): Promise<SavedClock[]>

  abstract deleteClock(trip: SavedClock): Promise<void>
}