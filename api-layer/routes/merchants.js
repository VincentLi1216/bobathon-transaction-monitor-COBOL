const express = require('express');
const router = express.Router();
const { execFileSync } = require('child_process');
const logger = require('../utils/logger');
const dbConfig = require('../config/database');

const MERCHANT_COLUMNS =
    'id, name, category, location AS country, risk_level AS riskLevel';

function queryDb(sql) {
    const output = execFileSync('sqlite3', ['-json', dbConfig.sqlite.file, sql])
        .toString().trim();
    return output ? JSON.parse(output) : [];
}

/**
 * GET /api/merchants
 * Get all merchants
 */
router.get('/', async (req, res, next) => {
    try {
        const data = queryDb(`SELECT ${MERCHANT_COLUMNS} FROM merchants ORDER BY id`);
        res.json({ status: 'success', data, count: data.length });
    } catch (error) {
        logger.error('Failed to query merchants:', error);
        next(error);
    }
});

/**
 * GET /api/merchants/:id
 * Get merchant by ID
 */
router.get('/:id', async (req, res, next) => {
    try {
        const id = parseInt(req.params.id);
        const data = queryDb(`SELECT ${MERCHANT_COLUMNS} FROM merchants WHERE id = ${id}`);

        if (data.length === 0) {
            return res.status(404).json({ status: 'error', message: 'Merchant not found' });
        }
        res.json({ status: 'success', data: data[0] });
    } catch (error) {
        logger.error('Failed to query merchant:', error);
        next(error);
    }
});

module.exports = router;
