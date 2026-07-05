const express = require('express');
const router = express.Router();
const { execFileSync } = require('child_process');
const cobolBridge = require('../services/cobol-bridge');
const logger = require('../utils/logger');
const dbConfig = require('../config/database');

const CARD_COLUMNS =
    'id, card_number AS cardNumber, cardholder_name AS cardholderName, ' +
    'status, credit_limit AS creditLimit, issue_date AS issueDate, ' +
    'expiry_date AS expiryDate';

function queryDb(sql) {
    const output = execFileSync('sqlite3', ['-json', dbConfig.sqlite.file, sql])
        .toString().trim();
    return output ? JSON.parse(output) : [];
}

/**
 * GET /api/cards
 * Get all cards
 */
router.get('/', async (req, res, next) => {
    try {
        const data = queryDb(`SELECT ${CARD_COLUMNS} FROM cards ORDER BY id`);
        res.json({ status: 'success', data, count: data.length });
    } catch (error) {
        logger.error('Failed to query cards:', error);
        next(error);
    }
});

/**
 * GET /api/cards/:id
 * Get card by ID
 */
router.get('/:id', async (req, res, next) => {
    try {
        const id = parseInt(req.params.id);
        const data = queryDb(`SELECT ${CARD_COLUMNS} FROM cards WHERE id = ${id}`);

        if (data.length === 0) {
            return res.status(404).json({ status: 'error', message: 'Card not found' });
        }
        res.json({ status: 'success', data: data[0] });
    } catch (error) {
        logger.error('Failed to query card:', error);
        next(error);
    }
});

/**
 * GET /api/cards/:id/transactions
 * Get transactions for a specific card
 */
router.get('/:id/transactions', async (req, res, next) => {
    try {
        const { id } = req.params;
        const result = await cobolBridge.execute('TXNQRY03', { cardId: parseInt(id) });
        res.json(result);
    } catch (error) {
        next(error);
    }
});

module.exports = router;
