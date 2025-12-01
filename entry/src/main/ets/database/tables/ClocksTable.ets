import { RDBTable } from './RDBTable';

export const CLOCKS_TABLE: RDBTable = {
  tableName: 'Clocks',
  createQuery: `CREATE TABLE IF NOT EXISTS Clocks (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      country TEXT,
      timezone TEXT
    );`,
  columns: ['id', 'name', 'country', 'timezone']
};