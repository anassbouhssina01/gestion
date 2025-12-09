const path = require('path');
const fs = require('fs');
const Database = require('better-sqlite3');

const dbPath = path.resolve(__dirname, '..', 'database', 'pos.db');
let db;

function initializeDatabase() {
  if (!db) {
    db = new Database(dbPath, { verbose: console.log });
    const schema = fs.readFileSync(path.resolve(__dirname, '..', 'database', 'schema.sql'), 'utf8');
    db.exec(schema);
    console.log('Database initialized.');
  }
  return db;
}

module.exports = {
  initializeDatabase,
  getDb: () => {
    if (!db) {
      throw new Error('Database not initialized. Call initializeDatabase() first.');
    }
    return db;
  },
};
