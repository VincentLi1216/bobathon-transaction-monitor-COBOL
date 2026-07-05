const { spawn } = require('child_process');
const path = require('path');
const logger = require('../utils/logger');

/**
 * COBOL Bridge Service
 * Handles execution of COBOL programs and data exchange
 */
class CobolBridge {
    constructor() {
        this.cobolBinPath = path.join(__dirname, '../../cobol/build/bin');
    }

    /**
     * Execute a COBOL program
     * @param {string} programName - Name of COBOL program (e.g., 'TXNQRY01')
     * @param {object} params - Input parameters as JSON object
     * @returns {Promise<object>} - Parsed JSON output from COBOL program
     */
    async execute(programName, params = {}) {
        return new Promise((resolve, reject) => {
            const programPath = path.join(this.cobolBinPath, programName);
            const inputJson = JSON.stringify(params);

            logger.info(`Executing COBOL program: ${programName}`, { params });

            // Spawn COBOL program
            const cobolProcess = spawn(programPath, [], {
                cwd: this.cobolBinPath
            });

            let stdout = '';
            let stderr = '';

            // Capture stdout
            cobolProcess.stdout.on('data', (data) => {
                stdout += data.toString();
            });

            // Capture stderr
            cobolProcess.stderr.on('data', (data) => {
                stderr += data.toString();
            });

            // Send input to COBOL program via stdin
            if (Object.keys(params).length > 0) {
                cobolProcess.stdin.write(inputJson);
                cobolProcess.stdin.end();
            }

            // Handle process completion
            cobolProcess.on('close', (code) => {
                if (code === 0) {
                    try {
                        // Extract JSON from output (filter out COBOL DISPLAY messages)
                        const jsonMatch = stdout.match(/\{.*\}/s);
                        if (jsonMatch) {
                            const result = JSON.parse(jsonMatch[0]);
                            logger.info(`COBOL program ${programName} completed successfully`);
                            resolve(result);
                        } else {
                            logger.warn(`No JSON output from ${programName}, returning raw output`);
                            resolve({ status: 'success', data: stdout.trim() });
                        }
                    } catch (error) {
                        logger.error(`Failed to parse COBOL output from ${programName}`, { error: error.message });
                        reject(new Error(`Failed to parse COBOL output: ${error.message}`));
                    }
                } else {
                    logger.error(`COBOL program ${programName} failed with code ${code}`, { stderr });
                    reject(new Error(`COBOL program failed with exit code ${code}: ${stderr}`));
                }
            });

            // Handle process errors
            cobolProcess.on('error', (error) => {
                logger.error(`Failed to execute COBOL program ${programName}`, { error: error.message });
                reject(new Error(`Failed to execute COBOL program: ${error.message}`));
            });
        });
    }

    /**
     * Execute a COBOL validation module
     * @param {string} moduleName - Name of validation module (e.g., 'TXNVAL01')
     * @param {object} params - Validation parameters
     * @returns {Promise<object>} - Validation result with alert flag
     */
    async executeValidation(moduleName, params) {
        try {
            const result = await this.execute(moduleName, params);
            return {
                alertTriggered: result.alertFlag === 'Y',
                alertMessage: result.alertMessage || '',
                returnCode: result.returnCode || 0
            };
        } catch (error) {
            logger.error(`Validation module ${moduleName} failed`, { error: error.message });
            throw error;
        }
    }

    /**
     * Check if COBOL program exists
     * @param {string} programName - Name of COBOL program
     * @returns {boolean} - True if program exists
     */
    programExists(programName) {
        const fs = require('fs');
        const programPath = path.join(this.cobolBinPath, programName);
        return fs.existsSync(programPath);
    }
}

module.exports = new CobolBridge();
