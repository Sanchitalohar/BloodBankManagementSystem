<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blood Inventory | Stock Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0f0c29 0%, #302b63 50%, #24243e 100%);
            min-height: 100vh;
            overflow-x: hidden;
        }
        
        /* Animated Background */
        .animated-bg {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            overflow: hidden;
        }
        
        .animated-bg::before {
            content: '';
            position: absolute;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.08) 1px, transparent 1px);
            background-size: 50px 50px;
            animation: moveBg 20s linear infinite;
        }
        
        @keyframes moveBg {
            0% { transform: translate(0, 0); }
            100% { transform: translate(50px, 50px); }
        }
        
        /* Glass Navbar */
        .glass-nav {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 15px 0;
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        
        .logo {
            font-size: 1.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        
        /* Stats Cards */
        .stat-card {
            background: linear-gradient(135deg, rgba(255,255,255,0.1), rgba(255,255,255,0.05));
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid rgba(255,255,255,0.1);
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }
        
        .stat-number {
            font-size: 2rem;
            font-weight: 800;
            color: white;
        }
        
        .stat-label {
            color: rgba(255,255,255,0.7);
            font-size: 0.8rem;
        }
        
        /* Table Styles */
        .glass-table {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .glass-table table {
            margin-bottom: 0;
            color: white;
        }
        
        .glass-table thead th {
            background: rgba(0, 0, 0, 0.3);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 15px;
            font-weight: 600;
            font-size: 0.9rem;
        }
        
        .glass-table tbody td {
            padding: 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            vertical-align: middle;
        }
        
        .glass-table tbody tr:hover {
            background: rgba(255, 255, 255, 0.1);
            transition: 0.3s;
        }
        
        /* Blood Badge */
        .blood-badge {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 1.1rem;
        }
        
        .blood-aplus { background: linear-gradient(135deg, #e74c3c, #c0392b); }
        .blood-aminus { background: linear-gradient(135deg, #e67e22, #d35400); }
        .blood-bplus { background: linear-gradient(135deg, #3498db, #2980b9); }
        .blood-bminus { background: linear-gradient(135deg, #1abc9c, #16a085); }
        .blood-abplus { background: linear-gradient(135deg, #9b59b6, #8e44ad); }
        .blood-abminus { background: linear-gradient(135deg, #34495e, #2c3e50); }
        .blood-oplus { background: linear-gradient(135deg, #27ae60, #229954); }
        .blood-ominus { background: linear-gradient(135deg, #f39c12, #e67e22); }
        
        /* Status Badges */
        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        
        .status-critical {
            background: #dc3545;
            color: white;
            box-shadow: 0 0 10px rgba(220,53,69,0.5);
            animation: pulse 1.5s infinite;
        }
        
        .status-low {
            background: #ffc107;
            color: black;
        }
        
        .status-normal {
            background: #28a745;
            color: white;
        }
        
        /* Buttons */
        .btn-add {
            background: linear-gradient(135deg, #28a745, #20c997);
            border: none;
            padding: 8px 16px;
            border-radius: 12px;
            font-weight: 600;
            transition: 0.3s;
        }
        
        .btn-remove {
            background: linear-gradient(135deg, #dc3545, #c82333);
            border: none;
            padding: 8px 16px;
            border-radius: 12px;
            font-weight: 600;
            transition: 0.3s;
        }
        
        .btn-add:hover, .btn-remove:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }
        
        /* Progress Bar */
        .stock-progress {
            height: 6px;
            background: rgba(255,255,255,0.2);
            border-radius: 10px;
            overflow: hidden;
            width: 100px;
        }
        
        .stock-progress-fill {
            height: 100%;
            transition: width 0.5s;
        }
        
        /* Chart Container */
        .chart-container {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 20px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .chart-title {
            color: white;
            font-size: 1rem;
            font-weight: 600;
            margin-bottom: 15px;
        }
        
        /* Floating Button */
        .floating-btn {
            position: fixed;
            bottom: 30px;
            right: 30px;
            width: 55px;
            height: 55px;
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: 0.3s;
            z-index: 1000;
        }
        
        .floating-btn:hover {
            transform: rotate(180deg);
        }
        
        /* Alert */
        .alert-toast {
            position: fixed;
            bottom: 30px;
            left: 30px;
            background: rgba(0,0,0,0.8);
            backdrop-filter: blur(10px);
            padding: 12px 20px;
            border-radius: 12px;
            color: white;
            font-size: 0.9rem;
            z-index: 1000;
            animation: slideInLeft 0.3s ease;
            border-left: 3px solid #28a745;
        }
        
        @keyframes slideInLeft {
            from {
                transform: translateX(-100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }
        
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.7; }
            100% { opacity: 1; }
        }
        
        /* Search Bar */
        .search-box {
            background: rgba(255,255,255,0.1);
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 50px;
            padding: 10px 20px;
            color: white;
            width: 250px;
        }
        
        .search-box::placeholder {
            color: rgba(255,255,255,0.5);
        }
        
        .search-box:focus {
            outline: none;
            background: rgba(255,255,255,0.2);
        }
        
        /* Custom Scrollbar */
        ::-webkit-scrollbar {
            width: 8px;
        }
        
        ::-webkit-scrollbar-track {
            background: rgba(255,255,255,0.1);
        }
        
        ::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            border-radius: 10px;
        }
    </style>
</head>
<body>

<div class="animated-bg"></div>

<!-- Navigation -->
<nav class="glass-nav">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center">
            <div class="logo">
                <i class="fas fa-tint"></i> BLOOD<span style="color: #ff6b6b;">STOCK</span>
            </div>
            <div class="d-flex gap-2">
                <a href="/BloodBankSystem/dashboard" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-chart-line"></i> Dashboard
                </a>
                <a href="/BloodBankSystem/requests" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-ambulance"></i> Requests
                </a>
            </div>
        </div>
    </div>
</nav>

<div class="container mt-4">
    
    <!-- Header -->
    <div class="text-center mb-4">
        <h1 class="text-white display-5 fw-bold">
            <i class="fas fa-boxes text-danger"></i> Inventory 
            <span style="background: linear-gradient(135deg, #ff6b6b, #feca57); -webkit-background-clip: text; background-clip: text; color: transparent;">Management</span>
        </h1>
        <p class="text-white-50">Track and manage blood stock in real-time</p>
    </div>

    <!-- Statistics Row -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-number" id="totalUnits">0</div>
                <div class="stat-label">Total Units</div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-number" id="avgStock">0</div>
                <div class="stat-label">Average Stock</div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-number" id="lowStockCount">0</div>
                <div class="stat-label">Low Stock Types</div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-number" id="healthyCount">0</div>
                <div class="stat-label">Healthy Types</div>
            </div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="row mb-4">
        <div class="col-md-6">
            <div class="chart-container">
                <div class="chart-title">
                    <i class="fas fa-chart-pie"></i> Stock Distribution
                </div>
                <canvas id="stockChart" height="200"></canvas>
            </div>
        </div>
        <div class="col-md-6">
            <div class="chart-container">
                <div class="chart-title">
                    <i class="fas fa-chart-line"></i> Stock Trend
                </div>
                <canvas id="trendChart" height="200"></canvas>
            </div>
        </div>
    </div>

    <!-- Search and Filter -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h5 class="text-white">
            <i class="fas fa-list"></i> Blood Stock Details
        </h5>
        <input type="text" id="searchInput" class="search-box" placeholder="🔍 Search blood type...">
    </div>

    <!-- Inventory Table -->
    <div class="glass-table">
        <table class="table" id="inventoryTable">
            <thead>
                <tr>
                    <th>Blood Type</th>
                    <th>Current Stock</th>
                    <th>Min Threshold</th>
                    <th>Status</th>
                    <th>Stock Level</th>
                    <th>Last Updated</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${inventory}" var="stock">
                    <tr data-bloodtype="${stock.bloodType.type}">
                        <td>
                            <span class="blood-badge 
                                ${stock.bloodType.type == 'A+' ? 'blood-aplus' : ''}
                                ${stock.bloodType.type == 'A-' ? 'blood-aminus' : ''}
                                ${stock.bloodType.type == 'B+' ? 'blood-bplus' : ''}
                                ${stock.bloodType.type == 'B-' ? 'blood-bminus' : ''}
                                ${stock.bloodType.type == 'AB+' ? 'blood-abplus' : ''}
                                ${stock.bloodType.type == 'AB-' ? 'blood-abminus' : ''}
                                ${stock.bloodType.type == 'O+' ? 'blood-oplus' : ''}
                                ${stock.bloodType.type == 'O-' ? 'blood-ominus' : ''}">
                                ${stock.bloodType.type}
                            </span>
                        </td>
                        <td>
                            <strong id="stock-${stock.bloodType.type}">${stock.quantityUnits}</strong> units
                        </td>
                        <td>${stock.minThreshold} units</td>
                        <td>
                            <c:choose>
                                <c:when test="${stock.critical}">
                                    <span class="status-badge status-critical">
                                                        <i class="fas fa-skull-crosswalk"></i> CRITICAL
                                                    </span>
                                </c:when>
                                <c:when test="${stock.lowStock}">
                                    <span class="status-badge status-low">
                                        <i class="fas fa-exclamation-triangle"></i> LOW
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status-badge status-normal">
                                        <i class="fas fa-check-circle"></i> NORMAL
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <div class="stock-progress">
                                <div class="stock-progress-fill" style="width: ${(stock.quantityUnits / 20) * 100}%; 
                                    background: ${stock.critical ? '#dc3545' : (stock.lowStock ? '#ffc107' : '#28a745')};">
                                </div>
                            </div>
                            <small class="text-white-50">${(stock.quantityUnits / 20) * 100}%</small>
                        </td>
                        <td><small>${stock.lastUpdated}</small></td>
                        <td>
                            <button class="btn btn-add btn-sm me-1" onclick="updateStock('${stock.bloodType.type}', 1)">
                                <i class="fas fa-plus"></i> Add
                            </button>
                            <button class="btn btn-remove btn-sm" onclick="updateStock('${stock.bloodType.type}', -1)">
                                <i class="fas fa-minus"></i> Remove
                            </button>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Quick Actions -->
    <div class="row mt-4">
        <div class="col-md-12">
            <div class="glass-table p-3">
                <h6 class="text-white mb-3">
                    <i class="fas fa-bolt"></i> Quick Actions
                </h6>
                <div class="d-flex gap-2 flex-wrap">
                    <button class="btn btn-outline-light btn-sm" onclick="addToAll(5)">
                        <i class="fas fa-plus-circle"></i> +5 to All Types
                    </button>
                    <button class="btn btn-outline-warning btn-sm" onclick="resetToThreshold()">
                        <i class="fas fa-redo-alt"></i> Reset Low Stock to Threshold
                    </button>
                    <button class="btn btn-outline-info btn-sm" onclick="exportReport()">
                        <i class="fas fa-download"></i> Export Report
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <div class="text-center py-4 mt-4">
        <p class="text-white-50 small">
            <i class="fas fa-heart text-danger"></i> Real-time Inventory Management | Last sync: <span id="lastSync"></span>
        </p>
    </div>
</div>

<!-- Floating Action Button -->
<div class="floating-btn" onclick="refreshPage()">
    <i class="fas fa-sync-alt fa-fw text-white"></i>
</div>

<script>
    // Initialize time
    function updateLastSync() {
        var d = new Date();
        document.getElementById('lastSync').innerText = d.toLocaleTimeString();
    }
    updateLastSync();
    setInterval(updateLastSync, 1000);
    
    // Show toast message
    function showToast(message, isError) {
        var toast = document.createElement('div');
        toast.className = 'alert-toast';
        toast.style.borderLeftColor = isError ? '#dc3545' : '#28a745';
        toast.innerHTML = '<i class="fas fa-' + (isError ? 'exclamation-triangle' : 'check-circle') + ' me-2"></i>' + message;
        document.body.appendChild(toast);
        setTimeout(function() { toast.remove(); }, 3000);
    }
    
    // Update stock function
    function updateStock(bloodType, change) {
        fetch('/BloodBankSystem/inventory/update?bloodType=' + bloodType + '&quantity=' + change, {
            method: 'POST'
        })
        .then(response => response.json())
        .then(data => {
            if(data.success) {
                showToast(bloodType + ' stock updated successfully!', false);
                setTimeout(function() { location.reload(); }, 500);
            } else {
                showToast(data.message || 'Insufficient stock!', true);
            }
        })
        .catch(error => {
            showToast('Error updating stock', true);
        });
    }
    
    // Add to all blood types
    function addToAll(amount) {
        var bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
        bloodTypes.forEach(function(type) {
            fetch('/BloodBankSystem/inventory/update?bloodType=' + type + '&quantity=' + amount, {
                method: 'POST'
            });
        });
        showToast('Added ' + amount + ' units to all blood types!', false);
        setTimeout(function() { location.reload(); }, 800);
    }
    
    // Reset low stock to threshold
    function resetToThreshold() {
        <c:forEach items="${inventory}" var="stock">
            <c:if test="${stock.lowStock}">
                var needed = ${stock.minThreshold} - ${stock.quantityUnits};
                if(needed > 0) {
                    fetch('/BloodBankSystem/inventory/update?bloodType=${stock.bloodType.type}&quantity=' + needed, {
                        method: 'POST'
                    });
                }
            </c:if>
        </c:forEach>
        showToast('Low stock items reset to threshold!', false);
        setTimeout(function() { location.reload(); }, 800);
    }
    
    // Export report
    function exportReport() {
        var table = document.getElementById('inventoryTable');
        var html = table.outerHTML;
        var blob = new Blob([html], {type: 'text/html'});
        var link = document.createElement('a');
        link.href = URL.createObjectURL(blob);
        link.download = 'inventory_report_' + new Date().toLocaleDateString() + '.html';
        link.click();
        showToast('Report exported successfully!', false);
    }
    
    // Refresh page
    function refreshPage() {
        location.reload();
    }
    
    // Search functionality
    document.getElementById('searchInput').addEventListener('keyup', function() {
        var searchValue = this.value.toLowerCase();
        var rows = document.querySelectorAll('#inventoryTable tbody tr');
        rows.forEach(function(row) {
            var bloodType = row.getAttribute('data-bloodtype').toLowerCase();
            if(bloodType.includes(searchValue)) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    });
    
    // Calculate statistics
    function calculateStats() {
        var stockValues = [];
        <c:forEach items="${inventory}" var="stock">
            stockValues.push(${stock.quantityUnits});
        </c:forEach>
        
        var total = stockValues.reduce(function(a,b) { return a + b; }, 0);
        var avg = Math.round(total / stockValues.length);
        var lowCount = stockValues.filter(function(v) { return v <= 10 && v > 0; }).length;
        var criticalCount = stockValues.filter(function(v) { return v === 0; }).length;
        var healthyCount = stockValues.filter(function(v) { return v > 10; }).length;
        
        document.getElementById('totalUnits').innerText = total;
        document.getElementById('avgStock').innerText = avg;
        document.getElementById('lowStockCount').innerText = lowCount + criticalCount;
        document.getElementById('healthyCount').innerText = healthyCount;
    }
    calculateStats();
    
    // Charts
    var bloodTypes = [];
    var stockLevels = [];
    
    <c:forEach items="${inventory}" var="stock">
        bloodTypes.push('${stock.bloodType.type}');
        stockLevels.push(${stock.quantityUnits});
    </c:forEach>
    
    // Pie Chart
    var ctx1 = document.getElementById('stockChart').getContext('2d');
    new Chart(ctx1, {
        type: 'doughnut',
        data: {
            labels: bloodTypes,
            datasets: [{
                data: stockLevels,
                backgroundColor: ['#ff6b6b', '#feca57', '#48dbfb', '#ff9f43', '#a29bfe', '#00cec9', '#fd79a8', '#6c5ce7'],
                borderWidth: 0
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { position: 'bottom', labels: { color: 'white', font: { size: 11 } } }
            }
        }
    });
    
    // Trend Chart
    var ctx2 = document.getElementById('trendChart').getContext('2d');
    new Chart(ctx2, {
        type: 'line',
        data: {
            labels: bloodTypes,
            datasets: [{
                label: 'Stock Units',
                data: stockLevels,
                borderColor: '#ff6b6b',
                backgroundColor: 'rgba(255, 107, 107, 0.1)',
                fill: true,
                tension: 0.4,
                pointBackgroundColor: '#ff6b6b',
                pointBorderColor: 'white',
                pointRadius: 5,
                pointHoverRadius: 8
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { labels: { color: 'white' } }
            },
            scales: {
                y: { 
                    beginAtZero: true, 
                    grid: { color: 'rgba(255,255,255,0.1)' },
                    ticks: { color: 'white' }
                },
                x: { ticks: { color: 'white' } }
            }
        }
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>