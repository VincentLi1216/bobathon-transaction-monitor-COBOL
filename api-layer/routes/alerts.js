const express = require('express');
const router = express.Router();
const cobolBridge = require('../services/cobol-bridge');
const logger = require('../utils/logger');

/**
 * GET /api/alerts
 * Get all alerts
 */
router.get('/', async (req, res, next) => {
    try {
        const result = await cobolBridge.execute('ALERTMGR', {
            operation: 'QUERY_ALL'
        });
        res.json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * GET /api/alerts/:id
 * Get alert by ID
 */
router.get('/:id', async (req, res, next) => {
    try {
        const { id } = req.params;
        const result = await cobolBridge.execute('ALERTMGR', {
            operation: 'QUERY_BY_ID',
            alertId: parseInt(id)
        });
        res.json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * GET /api/alerts/transaction/:txnId
 * Get alerts for a specific transaction
 */
router.get('/transaction/:txnId', async (req, res, next) => {
    try {
        const { txnId } = req.params;
        const result = await cobolBridge.execute('ALERTMGR', {
            operation: 'QUERY_BY_TXN',
            transactionId: parseInt(txnId)
        });
        res.json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * POST /api/alerts
 * Create a new alert
 */
router.post('/', async (req, res, next) => {
    try {
        const { transactionId, alertType } = req.body;
        
        const result = await cobolBridge.execute('ALERTMGR', {
            operation: 'CREATE',
            transactionId: parseInt(transactionId),
            alertType
        });
        
        res.status(201).json(result);
    } catch (error) {
        next(error);
    }
});

/**
 * PUT /api/alerts/:id/status
 * Update alert status
 */
router.put('/:id/status', async (req, res, next) => {
    try {
        const { id } = req.params;
        const { status } = req.body;
        
        const result = await cobolBridge.execute('ALERTMGR', {
            operation: 'UPDATE_STATUS',
            alertId: parseInt(id),
            status
        });
        
        res.json(result);
    } catch (error) {
        next(error);
    }
});

module.exports = router;
