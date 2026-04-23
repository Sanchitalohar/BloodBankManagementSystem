<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blood Bank | Life Saver Dashboard</title>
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
            background: #0f0c29;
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
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
            background-size: 50px 50px;
            animation: moveBg 20s linear infinite;
        }
        
        @keyframes moveBg {
            0% { transform: translate(0, 0); }
            100% { transform: translate(50px, 50px); }
        }
        
        /* Glassmorphism Navbar */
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
            padding: 25px;
            margin-bottom: 25px;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            cursor: pointer;
            border: 1px solid rgba(255,255,255,0.1);
            position: relative;
            overflow: hidden;
        }
        
        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: 0.5s;
        }
        
        .stat-card:hover::before {
            left: 100%;
        }
        
        .stat-card:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }
        
        .stat-number {
            font-size: 2.5rem;
            font-weight: 800;
            color: white;
            margin-bottom: 5px;
        }
        
        .stat-label {
            color: rgba(255,255,255,0.7);
            font-size: 0.9rem;
            font-weight: 500;
        }
        
        /* Blood Cards */
        .blood-card {
            background: linear-gradient(135deg, rgba(255,255,255,0.1), rgba(255,255,255,0.05));
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 20px;
            text-align: center;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            cursor: pointer;
            border: 1px solid rgba(255,255,255,0.1);
            position: relative;
            overflow: hidden;
        }
        
        .blood-card::after {
            content: '🩸';
            position: absolute;
            bottom: -20px;
            right: -20px;
            font-size: 80px;
            opacity: 0.1;
            transition: 0.3s;
        }
        
        .blood-card:hover::after {
            opacity: 0.2;
            transform: scale(1.2);
        }
        
        .blood-card:hover {
            transform: translateY(-8px) scale(1.03);
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }
        
        .blood-type {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 10px;
        }
        
        .blood-normal {
            background: linear-gradient(135deg, #11998e, #38ef7d);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        
        .blood-low {
            background: linear-gradient(135deg, #f2994a, #f2c94c);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        
        .blood-critical {
            background: linear-gradient(135deg, #eb3349, #f45c43);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        
        .blood-units {
            font-size: 1.8rem;
            font-weight: 700;
            color: white;
            margin: 10px 0;
        }
        
        .blood-stock-bar {
            height: 6px;
            background: rgba(255,255,255,0.2);
            border-radius: 10px;
            overflow: hidden;
            margin-top: 15px;
        }
        
        .blood-stock-fill {
            height: 100%;
            transition: width 0.5s;
            border-radius: 10px;
        }
        
        /* Alert Section */
        .alert-section {
            background: rgba(0,0,0,0.3);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 25px;
            margin-top: 30px;
            border: 1px solid rgba(255,255,255,0.1);
        }
        
        .alert-item {
            animation: slideInLeft 0.5s ease;
            margin-bottom: 12px;
            padding: 15px;
            border-radius: 16px;
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-left: 4px solid;
            transition: 0.3s;
        }
        
        .alert-item:hover {
            transform: translateX(10px);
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
        
        /* Pulse Animation */
        .pulse {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { opacity: 1; transform: scale(1); }
            50% { opacity: 0.7; transform: scale(1.05); }
            100% { opacity: 1; transform: scale(1); }
        }
        
        /* Floating Button */
        .floating-btn {
            position: fixed;
            bottom: 30px;
            right: 30px;
            width: 60px;
            height: 60px;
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
            box-shadow: 0 15px 40px rgba(0,0,0,0.4);
        }
        
        /* Chart Container */
        .chart-container {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 20px;
            margin-bottom: 25px;
            border: 1px solid rgba(255,255,255,0.1);
        }
        
        .chart-title {
            color: white;
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 20px;
        }
        
        /* Custom Scrollbar */
        ::-webkit-scrollbar {
            width: 8px;
        }
        
        ::-webkit-scrollbar-track {
            background: rgba(255,255,255,0.1);
            border-radius: 10px;
        }
        
        ::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            border-radius: 10px;
        }
        
        /* Text Gradient */
        .text-gradient {
            background: linear-gradient(135deg, #ff6b6b, #feca57);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        
        /* Donor Badge */
        .donor-badge {
            position: fixed;
            bottom: 30px;
            left: 30px;
            background: rgba(0,0,0,0.5);
            backdrop-filter: blur(10px);
            padding: 10px 20px;
            border-radius: 50px;
            color: white;
            font-size: 0.9rem;
            z-index: 1000;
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
                <i class="fas fa-heartbeat"></i> LIFE<span class="text-gradient">SAVER</span>
            </div>
            <div class="d-flex gap-2">
                <a href="/BloodBankSystem/dashboard" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-chart-line"></i> Dashboard
                </a>
                <a href="/BloodBankSystem/inventory" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-boxes"></i> Inventory
                </a>
                <a href="/BloodBankSystem/requests" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-ambulance"></i> Requests
                </a>
                <a href="/BloodBankSystem/logout" class="btn btn-outline-danger btn-sm">
   				 <i class="fas fa-sign-out-alt"></i> Logout
			</a>
            </div>
        </div>
    </div>
</nav>

<div class="container mt-4">
    
    <!-- Hero Section -->
    <div class="text-center mb-5">
        <h1 class="text-white display-4 fw-bold">
            <i class="fas fa-tint text-danger"></i> Blood Bank 
            <span class="text-gradient">Management System</span>
        </h1>
        <p class="text-white-50">Real-time blood inventory & emergency response system</p>
        <div class="mt-3">
            <span class="badge bg-danger pulse me-2">🟡 LIVE MONITORING</span>
            <span class="badge bg-success">SDG 3: Good Health</span>
        </div>
    </div>

    <!-- Statistics Row -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-hand-holding-heart" style="color: #ff6b6b;"></i>
                </div>
                <div class="stat-number" id="totalDonors">${totalDonors}</div>
                <div class="stat-label">Total Donors</div>
                <small class="text-white-50">+12 this month</small>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-chart-line" style="color: #feca57;"></i>
                </div>
                <div class="stat-number" id="pendingRequests">${pendingRequests}</div>
                <div class="stat-label">Pending Requests</div>
                <small class="text-white-50">Awaiting fulfillment</small>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-exclamation-triangle" style="color: #ff9f43;"></i>
                </div>
                <div class="stat-number" id="lowStockCount">${lowStockCount}</div>
                <div class="stat-label">Low Stock Items</div>
                <small class="text-white-50">Below threshold</small>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-droplet" style="color: #a29bfe;"></i>
                </div>
                <div class="stat-number">8</div>
                <div class="stat-label">Blood Types</div>
                <small class="text-white-50">All available</small>
            </div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="row mb-4">
        <div class="col-md-6">
            <div class="chart-container">
                <div class="chart-title">
                    <i class="fas fa-chart-pie"></i> Blood Stock Distribution
                </div>
                <canvas id="stockPieChart" height="200"></canvas>
            </div>
        </div>
        <div class="col-md-6">
            <div class="chart-container">
                <div class="chart-title">
                    <i class="fas fa-chart-bar"></i> Stock Levels by Type
                </div>
                <canvas id="stockBarChart" height="200"></canvas>
            </div>
        </div>
    </div>

    <!-- Blood Inventory Title -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="text-white">
            <i class="fas fa-tint text-danger"></i> Blood Inventory
        </h3>
        <span class="badge bg-info">Total Units: <span id="totalUnits">0</span></span>
    </div>

    <!-- Blood Cards Row -->
    <div class="row">
        <c:forEach items="${inventory}" var="stock">
            <div class="col-md-3">
                <div class="blood-card" onclick="showBloodDetails('${stock.bloodType.type}', ${stock.quantityUnits})">
                    <div class="blood-type ${stock.critical ? 'blood-critical' : (stock.lowStock ? 'blood-low' : 'blood-normal')}">
                        ${stock.bloodType.type}
                    </div>
                    <div class="blood-units">
                        <i class="fas fa-blood"></i> ${stock.quantityUnits} units
                    </div>
                    <div class="blood-stock-bar">
                        <div class="blood-stock-fill" style="width: ${(stock.quantityUnits / 20) * 100}%; 
                            background: ${stock.critical ? '#f45c43' : (stock.lowStock ? '#f2c94c' : '#38ef7d')};">
                        </div>
                    </div>
                    <small class="text-white-50 mt-2 d-block">
                        <i class="far fa-clock"></i> Updated: ${stock.lastUpdated}
                    </small>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- Live Alerts Section -->
    <div class="alert-section">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="text-white mb-0">
                <i class="fas fa-bell text-danger"></i> Live Alerts
            </h5>
            <span class="badge bg-danger pulse">REAL-TIME</span>
        </div>
        <div id="alertContainer">
            <div class="alert-item" style="border-left-color: #38ef7d;">
                <i class="fas fa-check-circle text-success me-2"></i>
                System initialized successfully
                <small class="text-white-50 float-end" id="initTime"></small>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <div class="text-center py-4 mt-4">
        <p class="text-white-50">
            <i class="fas fa-heart text-danger"></i> Saving Lives, One Donation at a Time 
            | © 2024 LifeSaver Blood Bank
        </p>
    </div>
</div>

<!-- Floating Action Button -->
<div class="floating-btn" onclick="location.reload()">
    <i class="fas fa-sync-alt fa-fw text-white"></i>
</div>

<!-- Donor Badge -->
<div class="donor-badge">
    <i class="fas fa-users"></i> <span id="liveDonors">${totalDonors}</span> Active Donors
</div>

<script>
    // Initialize time
    function updateTime() {
        var now = new Date();
        var timeStr = now.getHours() + ':' + (now.getMinutes()<10?'0'+now.getMinutes():now.getMinutes()) + ':' + (now.getSeconds()<10?'0'+now.getSeconds():now.getSeconds());
        var initTimeElem = document.getElementById('initTime');
        if(initTimeElem) initTimeElem.innerText = timeStr;
    }
    updateTime();
    setInterval(updateTime, 1000);
    
    // Chart Data
    var bloodTypes = [];
    var stockLevels = [];
    
    <c:forEach items="${inventory}" var="stock">
        bloodTypes.push('${stock.bloodType.type}');
        stockLevels.push(${stock.quantityUnits});
    </c:forEach>
    
    // Calculate total units
    var total = stockLevels.reduce(function(a,b) { return a + b; }, 0);
    document.getElementById('totalUnits').innerText = total;
    
    // Pie Chart
    var ctx1 = document.getElementById('stockPieChart').getContext('2d');
    new Chart(ctx1, {
        type: 'doughnut',
        data: {
            labels: bloodTypes,
            datasets: [{
                data: stockLevels,
                backgroundColor: ['#ff6b6b', '#feca57', '#48dbfb', '#ff9f43', '#a29bfe', '#00cec9', '#fd79a8', '#6c5ce7'],
                borderWidth: 0,
                hoverOffset: 15
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: { color: 'white', font: { size: 11 } }
                }
            }
        }
    });
    
    // Bar Chart
    var ctx2 = document.getElementById('stockBarChart').getContext('2d');
    new Chart(ctx2, {
        type: 'bar',
        data: {
            labels: bloodTypes,
            datasets: [{
                label: 'Available Units',
                data: stockLevels,
                backgroundColor: 'rgba(255, 107, 107, 0.7)',
                borderRadius: 10,
                borderSkipped: false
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
    
    // Alert System
    var alertMessages = [
        { msg: '🩸 New donor registered! Thank you for saving lives.', type: 'success', icon: 'check-circle' },
        { msg: '⚠️ Low stock alert! Some blood types are running low.', type: 'warning', icon: 'exclamation-triangle' },
        { msg: '🚑 Urgent request received from City Hospital.', type: 'danger', icon: 'ambulance' },
        { msg: '📅 Blood donation camp scheduled for next weekend.', type: 'info', icon: 'calendar' },
        { msg: '📊 Inventory report generated successfully.', type: 'success', icon: 'file-alt' }
    ];
    
    function getCurrentTime() {
        var d = new Date();
        return d.getHours() + ':' + (d.getMinutes()<10?'0'+d.getMinutes():d.getMinutes()) + ':' + (d.getSeconds()<10?'0'+d.getSeconds():d.getSeconds());
    }
    
    function addAlert(message, type, icon) {
        var container = document.getElementById('alertContainer');
        var alertDiv = document.createElement('div');
        alertDiv.className = 'alert-item';
        
        var borderColor = '#38ef7d';
        if(type === 'danger') borderColor = '#f45c43';
        else if(type === 'warning') borderColor = '#f2c94c';
        else if(type === 'success') borderColor = '#38ef7d';
        else borderColor = '#48dbfb';
        
        alertDiv.style.borderLeftColor = borderColor;
        alertDiv.innerHTML = '<i class="fas fa-' + icon + ' me-2" style="color:' + borderColor + '"></i>' +
            message +
            '<small class="text-white-50 float-end">' + getCurrentTime() + '</small>';
        
        container.insertBefore(alertDiv, container.firstChild);
        
        setTimeout(function() { if(alertDiv) alertDiv.remove(); }, 8000);
        while(container.children.length > 8) container.removeChild(container.lastChild);
    }
    
    function showBloodDetails(bloodType, units) {
        var status = units <= 0 ? 'CRITICAL' : (units <= 10 ? 'LOW' : 'NORMAL');
        addAlert('📊 ' + bloodType + ': ' + units + ' units available (' + status + ')', 'info', 'info-circle');
    }
    
    // Random alerts
    setInterval(function() {
        var random = alertMessages[Math.floor(Math.random() * alertMessages.length)];
        addAlert(random.msg, random.type, random.icon);
    }, 20000);
    
    // Low stock alerts
    <c:forEach items="${inventory}" var="stock">
        <c:if test="${stock.lowStock and not stock.critical}">
            addAlert('⚠️ LOW STOCK: ${stock.bloodType.type} has only ${stock.quantityUnits} units remaining!', 'warning', 'exclamation-triangle');
        </c:if>
        <c:if test="${stock.critical}">
            addAlert('🔴 CRITICAL: ${stock.bloodType.type} is OUT OF STOCK!', 'danger', 'skull-crossbones');
        </c:if>
    </c:forEach>
    
    // Welcome alert
    setTimeout(function() {
        addAlert('🎉 Welcome to LifeSaver Blood Bank System!', 'success', 'heartbeat');
    }, 1000);
    
    // Update stats
    function updateStats() {
        fetch('/BloodBankSystem/inventory/api/status')
            .then(function(r) { return r.json(); })
            .then(function(data) {
                var low = 0, total = 0;
                for(var i = 0; i < data.length; i++) {
                    total += data[i].quantityUnits;
                    if(data[i].quantityUnits <= data[i].minThreshold) low++;
                }
                document.getElementById('lowStockCount').innerText = low;
                document.getElementById('totalUnits').innerText = total;
            })
            .catch(function(e) { console.log(e); });
    }
    setInterval(updateStats, 30000);
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>