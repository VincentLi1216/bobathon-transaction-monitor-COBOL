/**
 * Admin Routes
 * Administrative endpoints for system management
 */
const express = require('express');
const router = express.Router();
const fs = require('fs');
const path = require('path');
const { execFileSync } = require('child_process');
const logger = require('../utils/logger');
const dbConfig = require('../config/database');

const DATABASE_DIR = path.join(__dirname, '../../database');

function runSqlFile(sqlFilePath) {
    const sql = fs.readFileSync(sqlFilePath, 'utf8');
    execFileSync('sqlite3', [dbConfig.sqlite.file], { input: sql });
}

/**
 * POST /api/admin/load-mock-data
 * Reset the SQLite database to schema.sql + mock-data.sql
 */
router.post('/load-mock-data', async (req, res) => {
    try {
        logger.info('Reloading mock data...');

        runSqlFile(path.join(DATABASE_DIR, 'schema.sql'));
        runSqlFile(path.join(DATABASE_DIR, 'mock-data.sql'));

        res.json({
            status: 'success',
            message: 'Mock data reloaded',
            summary: {
                cards: 15,
                merchants: 30,
                transactions: 195,
                alerts: 20
            }
        });
    } catch (error) {
        logger.error('Failed to load mock data:', error);
        res.status(500).json({
            status: 'error',
            message: 'Failed to load mock data',
            error: error.message
        });
    }
});

/**
 * GET /api/admin/stats
 * Get row counts directly from the SQLite database
 */
router.get('/stats', async (req, res) => {
    try {
        const output = execFileSync('sqlite3', [
            dbConfig.sqlite.file,
            'SELECT (SELECT COUNT(*) FROM cards), (SELECT COUNT(*) FROM merchants), ' +
            '(SELECT COUNT(*) FROM transactions), (SELECT COUNT(*) FROM transaction_alerts);'
        ]).toString().trim();

        const [cards, merchants, transactions, alerts] = output.split('|').map(Number);

        res.json({
            status: 'success',
            data: { cards, merchants, transactions, alerts }
        });
    } catch (error) {
        logger.error('Failed to get stats:', error);
        res.status(500).json({
            status: 'error',
            message: 'Failed to get statistics',
            error: error.message
        });
    }
});

module.exports = router;