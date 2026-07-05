// API Base URL
const API_BASE_URL = 'http://localhost:8000/api';

// Initialize app
document.addEventListener('DOMContentLoaded', () => {
    initializeTabs();
    checkAPIStatus();
    loadTransactions();
});

// Tab switching
function initializeTabs() {
    const tabs = document.querySelectorAll('.tab');
    const tabContents = document.querySelectorAll('.tab-content');

    tabs.forEach(tab => {
        tab.addEventListener('click', () => {
            const targetTab = tab.dataset.tab;

            // Remove active class from all tabs and contents
            tabs.forEach(t => t.classList.remove('active'));
            tabContents.forEach(c => c.classList.remove('active'));

            // Add active class to clicked tab and corresponding content
            tab.classList.add('active');
            document.getElementById(targetTab).classList.add('active');

            // Load data for the active tab
            switch(targetTab) {
                case 'transactions':
                    loadTransactions();
                    break;
                case 'cards':
                    loadCards();
                    break;
                case 'merchants':
                    loadMerchants();
                    break;
                case 'alerts':
                    loadAlerts();
                    break;
            }
        });
    });
}

// Check API Status
async function checkAPIStatus() {
    try {
        const response = await fetch('http://localhost:8000/health');
        const data = await response.json();
        document.getElementById('apiStatus').textContent = '✅ 正常運行';
        document.getElementById('apiStatus').style.color = '#28a745';
    } catch (error) {
        document.getElementById('apiStatus').textContent = '❌ 連線失敗';
        document.getElementById('apiStatus').style.color = '#dc3545';
    }
}

// Load Transactions
async function loadTransactions() {
    const container = document.getElementById('transactionsTable');
    container.innerHTML = '<div class="loading">⏳ 載入中...</div>';

    try {
        const response = await fetch(`${API_BASE_URL}/transactions`);
        const data = await response.json();

        if (data.status === 'success') {
            if (data.data.length === 0) {
                container.innerHTML = `
                    <div class="empty-state">
                        <h3>📭 目前沒有交易記錄</h3>
                        <p>系統尚未有任何交易資料</p>
                    </div>
                `;
            } else {
                renderTransactionsTable(data.data, container);
            }
        } else {
            throw new Error(data.message || '載入失敗');
        }
    } catch (error) {
        container.innerHTML = `<div class="error">❌ 載入失敗: ${error.message}</div>`;
    }
}

// Render Transactions Table
function renderTransactionsTable(transactions, container) {
    const html = `
        <table>
            <thead>
                <tr>
                    <th>交易ID</th>
                    <th>信用卡ID</th>
                    <th>商家ID</th>
                    <th>金額</th>
                    <th>狀態</th>
                    <th>交易時間</th>
                </tr>
            </thead>
            <tbody>
                ${transactions.map(txn => `
                    <tr>
                        <td>${txn.id || 'N/A'}</td>
                        <td>${txn.cardId || 'N/A'}</td>
                        <td>${txn.merchantId || 'N/A'}</td>
                        <td>NT$ ${formatAmount(txn.amount)}</td>
                        <td><span class="status-badge status-${getStatusClass(txn.status)}">${txn.status || 'UNKNOWN'}</span></td>
                        <td>${formatDateTime(txn.transactionTime)}</td>
                    </tr>
                `).join('')}
            </tbody>
        </table>
    `;
    container.innerHTML = html;
}

// Load Cards
async function loadCards() {
    const container = document.getElementById('cardsTable');
    container.innerHTML = '<div class="loading">⏳ 載入中...</div>';

    try {
        const response = await fetch(`${API_BASE_URL}/cards`);
        const data = await response.json();

        if (data.status === 'success') {
            if (data.data.length === 0) {
                container.innerHTML = `
                    <div class="empty-state">
                        <h3>📭 目前沒有信用卡記錄</h3>
                        <p>系統尚未有任何信用卡資料</p>
                    </div>
                `;
            } else {
                renderCardsTable(data.data, container);
            }
        } else {
            throw new Error(data.message || '載入失敗');
        }
    } catch (error) {
        container.innerHTML = `<div class="error">❌ 載入失敗: ${error.message}</div>`;
    }
}

// Render Cards Table
function renderCardsTable(cards, container) {
    const html = `
        <table>
            <thead>
                <tr>
                    <th>卡片ID</th>
                    <th>卡號</th>
                    <th>持卡人</th>
                    <th>狀態</th>
                    <th>信用額度</th>
                    <th>發卡日期</th>
                </tr>
            </thead>
            <tbody>
                ${cards.map(card => `
                    <tr>
                        <td>${card.id || 'N/A'}</td>
                        <td>${maskCardNumber(card.cardNumber)}</td>
                        <td>${card.cardholderName || 'N/A'}</td>
                        <td><span class="status-badge status-${card.status === 'ACTIVE' ? 'active' : 'blocked'}">${card.status || 'UNKNOWN'}</span></td>
                        <td>NT$ ${formatAmount(card.creditLimit)}</td>
                        <td>${formatDate(card.issueDate)}</td>
                    </tr>
                `).join('')}
            </tbody>
        </table>
    `;
    container.innerHTML = html;
}

// Load Merchants
async function loadMerchants() {
    const container = document.getElementById('merchantsTable');
    container.innerHTML = '<div class="loading">⏳ 載入中...</div>';

    try {
        const response = await fetch(`${API_BASE_URL}/merchants`);
        const data = await response.json();

        if (data.status === 'success') {
            if (data.data.length === 0) {
                container.innerHTML = `
                    <div class="empty-state">
                        <h3>📭 目前沒有商家記錄</h3>
                        <p>系統尚未有任何商家資料</p>
                    </div>
                `;
            } else {
                renderMerchantsTable(data.data, container);
            }
        } else {
            throw new Error(data.message || '載入失敗');
        }
    } catch (error) {
        container.innerHTML = `<div class="error">❌ 載入失敗: ${error.message}</div>`;
    }
}

// Render Merchants Table
function renderMerchantsTable(merchants, container) {
    const html = `
        <table>
            <thead>
                <tr>
                    <th>商家ID</th>
                    <th>商家名稱</th>
                    <th>類別</th>
                    <th>國家</th>
                    <th>風險等級</th>
                </tr>
            </thead>
            <tbody>
                ${merchants.map(merchant => `
                    <tr>
                        <td>${merchant.id || 'N/A'}</td>
                        <td>${merchant.name || 'N/A'}</td>
                        <td>${merchant.category || 'N/A'}</td>
                        <td>${merchant.country || 'N/A'}</td>
                        <td><span class="status-badge alert-${merchant.riskLevel?.toLowerCase() || 'low'}">${merchant.riskLevel || 'LOW'}</span></td>
                    </tr>
                `).join('')}
            </tbody>
        </table>
    `;
    container.innerHTML = html;
}

// Load Alerts
async function loadAlerts() {
    const container = document.getElementById('alertsTable');
    container.innerHTML = '<div class="loading">⏳ 載入中...</div>';

    try {
        const response = await fetch(`${API_BASE_URL}/alerts`);
        const data = await response.json();

        if (data.status === 'success') {
            if (data.data.length === 0) {
                container.innerHTML = `
                    <div class="empty-state">
                        <h3>📭 目前沒有警示記錄</h3>
                        <p>系統尚未有任何警示資料</p>
                    </div>
                `;
            } else {
                renderAlertsTable(data.data, container);
            }
        } else {
            throw new Error(data.message || '載入失敗');
        }
    } catch (error) {
        container.innerHTML = `<div class="error">❌ 載入失敗: ${error.message}</div>`;
    }
}

// Render Alerts Table
function renderAlertsTable(alerts, container) {
    const html = `
        <table>
            <thead>
                <tr>
                    <th>警示ID</th>
                    <th>交易ID</th>
                    <th>類型</th>
                    <th>嚴重程度</th>
                    <th>訊息</th>
                    <th>狀態</th>
                    <th>建立時間</th>
                </tr>
            </thead>
            <tbody>
                ${alerts.map(alert => `
                    <tr>
                        <td>${alert.id || 'N/A'}</td>
                        <td>${alert.transactionId || 'N/A'}</td>
                        <td>${alert.type || 'N/A'}</td>
                        <td><span class="status-badge alert-${alert.severity?.toLowerCase() || 'low'}">${alert.severity || 'LOW'}</span></td>
                        <td>${alert.message || 'N/A'}</td>
                        <td><span class="status-badge status-${getStatusClass(alert.status)}">${alert.status || 'NEW'}</span></td>
                        <td>${formatDateTime(alert.createdAt)}</td>
                    </tr>
                `).join('')}
            </tbody>
        </table>
    `;
    container.innerHTML = html;
}

// Filter Transactions
async function filterTransactions() {
    const cardId = document.getElementById('cardIdFilter').value;
    const hours = document.getElementById('hoursFilter').value;
    const amount = document.getElementById('amountFilter').value;

    let url = `${API_BASE_URL}/transactions`;
    const params = new URLSearchParams();

    if (cardId) params.append('cardId', cardId);
    if (hours) params.append('hours', hours);
    if (amount) params.append('amount', amount);

    if (params.toString()) {
        url += `?${params.toString()}`;
    }

    const container = document.getElementById('transactionsTable');
    container.innerHTML = '<div class="loading">⏳ 篩選中...</div>';

    try {
        const response = await fetch(url);
        const data = await response.json();

        if (data.status === 'success') {
            if (data.data.length === 0) {
                container.innerHTML = `
                    <div class="empty-state">
                        <h3>🔍 沒有符合條件的交易</h3>
                        <p>請調整篩選條件後重試</p>
                    </div>
                `;
            } else {
                renderTransactionsTable(data.data, container);
            }
        } else {
            throw new Error(data.message || '篩選失敗');
        }
    } catch (error) {
        container.innerHTML = `<div class="error">❌ 篩選失敗: ${error.message}</div>`;
    }
}

// Utility Functions
function formatAmount(amount) {
    if (!amount) return '0.00';
    return parseFloat(amount).toLocaleString('zh-TW', {
        minimumFractionDigits: 2,
        maximumFractionDigits: 2
    });
}

function formatDate(dateStr) {
    if (!dateStr) return 'N/A';
    try {
        const date = new Date(dateStr);
        return date.toLocaleDateString('zh-TW');
    } catch {
        return dateStr;
    }
}

function formatDateTime(dateStr) {
    if (!dateStr) return 'N/A';
    try {
        const date = new Date(dateStr);
        return date.toLocaleString('zh-TW');
    } catch {
        return dateStr;
    }
}

function maskCardNumber(cardNumber) {
    if (!cardNumber) return 'N/A';
    const str = cardNumber.toString();
    if (str.length < 4) return str;
    return '**** **** **** ' + str.slice(-4);
}

function getStatusClass(status) {
    if (!status) return 'pending';
    const statusLower = status.toLowerCase();
    if (statusLower.includes('success') || statusLower.includes('approved') || statusLower.includes('active') || statusLower.includes('resolved')) {
        return 'success';
    }
    if (statusLower.includes('fail') || statusLower.includes('declined') || statusLower.includes('block') || statusLower.includes('critical')) {
        return 'failed';
    }
    return 'pending';
}
