const logger = require('./logger');

/**
 * Global error handler middleware
 * Catches all errors and returns appropriate response
 */
function errorHandler(err, req, res, next) {
    // Log error
    logger.error('Error occurred', {
        error: err.message,
        stack: err.stack,
        path: req.path,
        method: req.method
    });

    // Determine status code
    const statusCode = err.statusCode || 500;

    // Determine error message
    const message = err.message || 'Internal Server Error';

    // Send error response
    res.status(statusCode).json({
        status: 'error',
        message,
        ...(process.env.NODE_ENV === 'development' && { stack: err.stack })
    });
}

module.exports = errorHandler;
