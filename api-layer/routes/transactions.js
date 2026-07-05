const express = require('express');
const router = express.Router();
const cobolBridge = require('../services/cobol-bridge');
const logger = require('../utils/logger');

/**
 * GET /api/transactions?cardId=&hours=&amount=
 * Get all transactions, optionally filtered by any combination of
 * card ID, recency (hours), and minimum amount. The underlying COBOL
 * query programs (TXNQRY03/04/05) each only support one filter
 * dimension, so combined filters are applied here after fetching the
 * full set from TXNQRY01.
 */
router.get('/', async (req, res, next) => {
    try {
        const result = await cobolBridge.execute('TXNQRY01', {});
        let data = result.data || [];

        const { cardId, hours, amount } = req.query;

        if (cardId) {
            const id = parseInt(cardId);
            data = data.filter((txn) => txn.cardId === id);
        }
        if (hours) {
            const cutoff = Date.now() - parseInt(hours) * 60 * 60 * 1000;
            data = data.filter((txn) => {
                const time = new Date(txn.transactionTime.replace(' ', 'T')).getTime();
                return time >= cutoff;
            });
        }
        if (amount) {
            const threshold = parseFloat(amount);
            data = data.filter((txn) => txn.amount >= threshold);
        }

        res.json({ status: 'success', data, count: data.length });
    } catch (error) {
        next(error);
    }
});

/**
 * GET /api/transactions/card/:cardId
 * Get transactions by card ID
 */
router.get('/card/:cardId', async (req, res, next) => {
    try {
        const { cardId } = req.params;
        const result = await cobolBridge.execute('TXNQRY03', { cardId: parseInt(cardId) });
        res.json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * GET /api/transactions/recent?hours=24
 * Get recent transactions
 */
router.get('/recent', async (req, res, next) => {
    try {
        const hours = parseInt(req.query.hours) || 24;
        const result = await cobolBridge.execute('TXNQRY04', { hours });
        res.json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * GET /api/transactions/high-amount?threshold=50000
 * Get high amount transactions
 */
router.get('/high-amount', async (req, res, next) => {
    try {
        const threshold = parseFloat(req.query.threshold) || 50000;
        const result = await cobolBridge.execute('TXNQRY05', { threshold });
        res.json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * GET /api/transactions/statistics
 * Get transaction statistics
 */
router.get('/statistics', async (req, res, next) => {
    try {
        const result = await cobolBridge.execute('TXNSTAT', {});
        res.json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * GET /api/transactions/:id
 * Get transaction by ID
 *
 * Must be registered after the more specific single-segment routes
 * above (/recent, /high-amount, /statistics) - Express matches routes
 * in registration order, and ":id" matches any single path segment.
 */
router.get('/:id', async (req, res, next) => {
    try {
        const { id } = req.params;
        const result = await cobolBridge.execute('TXNQRY02', { id: parseInt(id) });
        res.json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * POST /api/transactions/:id/validate
 * Validate a transaction (run all validation rules)
 */
router.post('/:id/validate', async (req, res, next) => {
    try {
        const { id } = req.params;
        const { cardId, merchantId, amount } = req.body;

        const validations = [];

        // Run high amount validation
        try {
            const highAmountResult = await cobolBridge.executeValidation('TXNVAL01', {
                transactionId: parseInt(id),
                amount: parseFloat(amount),
                cardId: parseInt(cardId)
            });
            validations.push({
                type: 'HIGH_AMOUNT',
                ...highAmountResult
            });
        } catch (error) {
            logger.error('High amount validation failed', { error: error.message });
        }

        // Run frequent transaction validation
        try {
            const frequentResult = await cobolBridge.executeValidation('TXNVAL02', {
                cardId: parseInt(cardId),
                transactionId: parseInt(id)
            });
            validations.push({
                type: 'FREQUENT_TXN',
                ...frequentResult
            });
        } catch (error) {
            logger.error('Frequent transaction validation failed', { error: error.message });
        }

        // Run duplicate transaction validation
        try {
            const duplicateResult = await cobolBridge.executeValidation('TXNVAL03', {
                cardId: parseInt(cardId),
                merchantId: parseInt(merchantId),
                amount: parseFloat(amount),
                transactionId: parseInt(id)
            });
            validations.push({
                type: 'DUPLICATE_TXN',
                ...duplicateResult
            });
        } catch (error) {
            logger.error('Duplicate transaction validation failed', { error: error.message });
        }

        const alertsTriggered = validations.filter(v => v.alertTriggered);

        res.json({
            status: 'success',
            transactionId: id,
            validations,
            alertsTriggered: alertsTriggered.length,
            hasAlerts: alertsTriggered.length > 0
        });
    } catch (error) {
        next(error);
    }
});

module.exports = router;
