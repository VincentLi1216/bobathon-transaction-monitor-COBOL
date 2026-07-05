/**
 * Database Configuration
 * SQLite database connection settings
 */
const path = require('path');

module.exports = {
    // SQLite database file, created/seeded by scripts/start-db.sh
    sqlite: {
        file: process.env.DB_FILE || path.join(__dirname, '../../database/uitc_db.sqlite3')
    }
};
