const path = require('path');

/**
 * COBOL Configuration
 * Paths and settings for COBOL programs
 */
module.exports = {
    // Path to compiled COBOL programs
    binPath: path.join(__dirname, '../../cobol/build/bin'),
    
    // Path to COBOL source files
    sourcePath: path.join(__dirname, '../../cobol'),
    
    // COBOL program names
    programs: {
        // Query programs
        queryAll: 'TXNQRY01',
        queryById: 'TXNQRY02',
        queryByCard: 'TXNQRY03',
        queryRecent: 'TXNQRY04',
        queryHighAmount: 'TXNQRY05',
        statistics: 'TXNSTAT',
        
        // Validation modules
        validateHighAmount: 'TXNVAL01',
        validateFrequent: 'TXNVAL02',
        validateDuplicate: 'TXNVAL03',
        
        // Alert manager
        alertManager: 'ALERTMGR'
    },
    
    // Execution timeout (milliseconds)
    timeout: 30000,
    
    // Maximum retries on failure
    maxRetries: 3
};
