<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blood Requests | Emergency Management</title>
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
        
        .stat-card {
            background: linear-gradient(135deg, rgba(255,255,255,0.1), rgba(255,255,255,0.05));
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid rgba(255,255,255,0.1);
            cursor: pointer;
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
        
        .form-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 25px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .form-card h4 {
            color: white;
            margin-bottom: 20px;
        }
        
        .form-control, .form-select {
            background: rgba(255,255,255,0.1);
            border: 1px solid rgba(255,255,255,0.2);
            color: white;
            border-radius: 12px;
            padding: 12px;
        }
        
        .form-control:focus, .form-select:focus {
            background: rgba(255,255,255,0.2);
            border-color: #ff6b6b;
            box-shadow: none;
            color: white;
        }
        
        .form-control::placeholder {
            color: rgba(255,255,255,0.5);
        }
        
        .form-label {
            color: rgba(255,255,255,0.8);
            font-size: 0.85rem;
            font-weight: 500;
        }
        
        .btn-submit {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            border: none;
            padding: 12px;
            border-radius: 12px;
            font-weight: 600;
            width: 100%;
            transition: 0.3s;
            color: white;
        }
        
        .btn-submit:hover {
            transform: scale(1.02);
            box-shadow: 0 10px 25px rgba(255,107,107,0.3);
        }
        
        .request-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 18px;
            margin-bottom: 15px;
            transition: all 0.3s ease;
            border-left: 4px solid;
            cursor: pointer;
        }
        
        .request-card:hover {
            transform: translateX(5px);
            background: rgba(255,255,255,0.1);
        }
        
        .request-urgent { border-left-color: #dc3545; }
        .request-high { border-left-color: #ffc107; }
        .request-normal { border-left-color: #28a745; }
        
        .hospital-name {
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
        }
        
        .request-details {
            color: rgba(255,255,255,0.7);
            font-size: 0.85rem;
            margin-top: 8px;
        }
        
        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.7rem;
            font-weight: 600;
        }
        
        .status-pending {
            background: #ffc107;
            color: black;
            animation: pulse 1.5s infinite;
        }
        
        .status-fulfilled {
            background: #28a745;
            color: white;
        }
        
        .status-cancelled {
            background: #6c757d;
            color: white;
        }
        
        .status-processing {
            background: #17a2b8;
            color: white;
        }
        
        .urgency-urgent {
            background: #dc3545;
            color: white;
            animation: pulse 1.5s infinite;
        }
        
        .urgency-high {
            background: #ffc107;
            color: black;
        }
        
        .urgency-normal {
            background: #28a745;
            color: white;
        }
        
        .btn-fulfill {
            background: linear-gradient(135deg, #28a745, #20c997);
            border: none;
            padding: 6px 12px;
            border-radius: 10px;
            font-size: 0.75rem;
            font-weight: 600;
            transition: 0.3s;
            color: white;
        }
        
        .btn-cancel {
            background: linear-gradient(135deg, #dc3545, #c82333);
            border: none;
            padding: 6px 12px;
            border-radius: 10px;
            font-size: 0.75rem;
            font-weight: 600;
            transition: 0.3s;
            color: white;
        }
        
        .btn-fulfill:hover, .btn-cancel:hover {
            transform: scale(1.05);
        }
        
        .chart-container {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 20px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .chart-title {
            color: white;
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 15px;
        }
        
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
        
        .toast-notification {
            position: fixed;
            bottom: 30px;
            left: 30px;
            background: rgba(0,0,0,0.9);
            backdrop-filter: blur(10px);
            padding: 12px 20px;
            border-radius: 12px;
            color: white;
            font-size: 0.85rem;
            z-index: 1000;
            animation: slideInLeft 0.3s ease;
            border-left: 3px solid;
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
        
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }
        
        .shake {
            animation: shake 0.5s ease;
        }
        
        .empty-state {
            text-align: center;
            padding: 50px;
            color: rgba(255,255,255,0.5);
        }
        
        .empty-state i {
            font-size: 4rem;
            margin-bottom: 15px;
        }
        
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
        
        .filter-btn {
            background: rgba(255,255,255,0.1);
            border: 1px solid rgba(255,255,255,0.2);
            color: white;
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            transition: 0.3s;
        }
        
        .filter-btn:hover, .filter-btn.active {
            background: #ff6b6b;
            border-color: #ff6b6b;
        }
        
        .request-count {
            background: #ff6b6b;
            border-radius: 20px;
            padding: 2px 8px;
            font-size: 0.7rem;
            margin-left: 8px;
        }
    </style>
</head>
<body>

<div class="animated-bg"></div>

<nav class="glass-nav">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center">
            <div class="logo">
                <i class="fas fa-ambulance"></i> REQUEST<span style="color: #ff6b6b;">HUB</span>
            </div>
            <div class="d-flex gap-2">
                <a href="/BloodBankSystem/dashboard" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-chart-line"></i> Dashboard
                </a>
                <a href="/BloodBankSystem/inventory" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-boxes"></i> Inventory
                </a>
            </div>
        </div>
    </div>
</nav>

<div class="container mt-4">
    
    <div class="text-center mb-4">
        <h1 class="text-white display-5 fw-bold">
            <i class="fas fa-hospital-user text-danger"></i> Hospital 
            <span style="background: linear-gradient(135deg, #ff6b6b, #feca57); -webkit-background-clip: text; background-clip: text; color: transparent;">Requests</span>
        </h1>
        <p class="text-white-50">Manage and track emergency blood requests from hospitals</p>
    </div>

    <div class="row mb-4">
        <div class="col-md-3">
            <div class="stat-card" onclick="filterRequests('all')">
                <div class="stat-number" id="totalRequests">0</div>
                <div class="stat-label">Total Requests</div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" onclick="filterRequests('PENDING')">
                <div class="stat-number" id="pendingCount" style="color: #ffc107;">0</div>
                <div class="stat-label">Pending</div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" onclick="filterRequests('URGENT')">
                <div class="stat-number" id="urgentCount" style="color: #dc3545;">0</div>
                <div class="stat-label">Urgent Requests</div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" onclick="filterRequests('FULFILLED')">
                <div class="stat-number" id="fulfilledCount" style="color: #28a745;">0</div>
                <div class="stat-label">Fulfilled</div>
            </div>
        </div>
    </div>

    <div class="row mb-4">
        <div class="col-md-6">
            <div class="chart-container">
                <div class="chart-title">
                    <i class="fas fa-chart-pie"></i> Request Distribution by Status
                </div>
                <canvas id="statusChart" height="180"></canvas>
            </div>
        </div>
        <div class="col-md-6">
            <div class="chart-container">
                <div class="chart-title">
                    <i class="fas fa-chart-bar"></i> Most Requested Blood Types
                </div>
                <canvas id="bloodTypeChart" height="180"></canvas>
            </div>
        </div>
    </div>

    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
        <div>
            <button class="filter-btn active" onclick="filterRequests('all')">All Requests</button>
            <button class="filter-btn" onclick="filterRequests('PENDING')">Pending</button>
            <button class="filter-btn" onclick="filterRequests('URGENT')">Urgent</button>
            <button class="filter-btn" onclick="filterRequests('FULFILLED')">Fulfilled</button>
            <button class="filter-btn" onclick="filterRequests('CANCELLED')">Cancelled</button>
        </div>
        <div>
            <input type="text" id="searchHospital" class="form-control form-control-sm" placeholder="🔍 Search hospital..." style="width: 200px;">
        </div>
    </div>

    <div class="row">
        <div class="col-md-4">
            <div class="form-card">
                <h4>
                    <i class="fas fa-plus-circle text-success"></i> New Request
                </h4>
                <form id="requestForm">
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-hospital"></i> Hospital Name
                        </label>
                        <input type="text" name="hospitalName" id="hospitalName" class="form-control" placeholder="e.g., City General Hospital" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-tint"></i> Blood Type
                        </label>
                        <select name="bloodTypeId" id="bloodTypeId" class="form-select" required>
                            <option value="">Select Blood Type</option>
                            <c:forEach items="${bloodTypes}" var="bt">
                                <option value="${bt.id}">${bt.type}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-box"></i> Quantity (Units)
                        </label>
                        <input type="number" name="quantity" id="quantity" class="form-control" min="1" placeholder="1" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-exclamation-triangle"></i> Urgency Level
                        </label>
                        <select name="urgencyLevel" id="urgencyLevel" class="form-select" required>
                            <option value="URGENT">🔴 URGENT - Emergency (Immediate)</option>
                            <option value="HIGH">🟠 HIGH - Within 24 hours</option>
                            <option value="NORMAL">🟢 NORMAL - Within 3 days</option>
                        </select>
                    </div>
                    
                    <button type="submit" class="btn-submit">
                        <i class="fas fa-paper-plane"></i> Submit Request
                    </button>
                </form>
            </div>
            
            <div class="form-card mt-3">
                <h6 class="text-white">
                    <i class="fas fa-lightbulb text-warning"></i> Quick Tips
                </h6>
                <ul class="text-white-50 small">
                    <li>Urgent requests are processed immediately</li>
                    <li>High priority requests are handled within 24h</li>
                    <li>Normal requests are processed within 3 days</li>
                    <li>Click on any request card to view details</li>
                </ul>
            </div>
        </div>
        
        <div class="col-md-8">
            <div class="form-card" style="max-height: 600px; overflow-y: auto;">
                <h4 class="mb-3">
                    <i class="fas fa-list"></i> Recent Requests
                    <span class="request-count" id="displayCount">0</span>
                </h4>
                
                <div id="requestsList">
                    <c:if test="${empty requests}">
                        <div class="empty-state">
                            <i class="fas fa-inbox"></i>
                            <p>No requests yet</p>
                            <small>Create your first hospital request using the form</small>
                        </div>
                    </c:if>
                    
                    <c:forEach items="${requests}" var="req">
                        <div class="request-card" 
                             data-status="${req.status}"
                             data-urgency="${req.urgencyLevel}"
                             data-hospital="${fn:toLowerCase(req.hospitalName)}"
                             style="border-left-color: ${req.urgencyLevel == 'URGENT' ? '#dc3545' : (req.urgencyLevel == 'HIGH' ? '#ffc107' : '#28a745')};">
                            <div class="d-flex justify-content-between align-items-start">
                                <div>
                                    <div class="hospital-name">
                                        <i class="fas fa-hospital"></i> ${req.hospitalName}
                                    </div>
                                    <div class="request-details">
                                        <i class="fas fa-tint"></i> <strong>${req.bloodType.type}</strong> 
                                        | <i class="fas fa-box"></i> ${req.quantity} units
                                        | <i class="far fa-clock"></i> ${req.requestTime}
                                    </div>
                                </div>
                                <div class="text-end">
                                    <span class="status-badge status-${fn:toLowerCase(req.status)}">
                                        ${req.status}
                                    </span>
                                    <span class="status-badge urgency-${fn:toLowerCase(req.urgencyLevel)} ms-1">
                                        ${req.urgencyLevel}
                                    </span>
                                </div>
                            </div>
                            <div class="mt-2">
                                <c:if test="${req.status == 'PENDING'}">
                                    <button class="btn-fulfill me-1" onclick="fulfillRequest(${req.id})">
                                        <i class="fas fa-check"></i> Fulfill
                                    </button>
                                    <button class="btn-cancel" onclick="cancelRequest(${req.id})">
                                        <i class="fas fa-times"></i> Cancel
                                    </button>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>

    <div class="text-center py-4 mt-4">
        <p class="text-white-50 small">
            <i class="fas fa-heart text-danger"></i> Emergency Response System | Last updated: <span id="lastUpdated"></span>
        </p>
    </div>
</div>

<div class="floating-btn" onclick="refreshPage()">
    <i class="fas fa-sync-alt fa-fw text-white"></i>
</div>

<script>
    let currentFilter = 'all';
    
    function updateLastUpdated() {
        var d = new Date();
        document.getElementById('lastUpdated').innerText = d.toLocaleTimeString();
    }
    updateLastUpdated();
    setInterval(updateLastUpdated, 1000);
    
    function showToast(message, isError) {
        var toast = document.createElement('div');
        toast.className = 'toast-notification';
        toast.style.borderLeftColor = isError ? '#dc3545' : '#28a745';
        toast.innerHTML = '<i class="fas fa-' + (isError ? 'exclamation-triangle' : 'check-circle') + ' me-2"></i>' + message;
        document.body.appendChild(toast);
        setTimeout(function() { toast.remove(); }, 3000);
    }
    
    document.getElementById('requestForm').addEventListener('submit', function(e) {
        e.preventDefault();
        
        var formData = new FormData(this);
        var params = new URLSearchParams();
        for(var pair of formData) {
            params.append(pair[0], pair[1]);
        }
        
        fetch('/BloodBankSystem/requests/create?' + params.toString(), {
            method: 'POST'
        }).then(function(response) {
            if(response.ok) {
                showToast('Request submitted successfully!', false);
                setTimeout(function() { location.reload(); }, 800);
            } else {
                showToast('Failed to submit request', true);
            }
        }).catch(function() {
            showToast('Error submitting request', true);
        });
    });
    
    function fulfillRequest(id) {
        fetch('/BloodBankSystem/requests/fulfill?id=' + id, {
            method: 'POST'
        }).then(function(response) {
            if(response.ok) {
                showToast('Request fulfilled successfully!', false);
                setTimeout(function() { location.reload(); }, 500);
            } else {
                showToast('Failed to fulfill request (insufficient stock?)', true);
            }
        });
    }
    
    function cancelRequest(id) {
        if(confirm('Are you sure you want to cancel this request?')) {
            fetch('/BloodBankSystem/requests/cancel?id=' + id, {
                method: 'POST'
            }).then(function(response) {
                if(response.ok) {
                    showToast('Request cancelled', false);
                    setTimeout(function() { location.reload(); }, 500);
                } else {
                    showToast('Failed to cancel request', true);
                }
            });
        }
    }
    
    function filterRequests(type) {
        currentFilter = type;
        
        document.querySelectorAll('.filter-btn').forEach(function(btn) {
            btn.classList.remove('active');
        });
        event.target.classList.add('active');
        
        var cards = document.querySelectorAll('.request-card');
        var visibleCount = 0;
        
        cards.forEach(function(card) {
            var status = card.getAttribute('data-status');
            var urgency = card.getAttribute('data-urgency');
            
            if(type === 'all') {
                card.style.display = '';
                visibleCount++;
            } else if(type === 'URGENT') {
                if(urgency === 'URGENT' && status === 'PENDING') {
                    card.style.display = '';
                    visibleCount++;
                } else {
                    card.style.display = 'none';
                }
            } else {
                if(status === type) {
                    card.style.display = '';
                    visibleCount++;
                } else {
                    card.style.display = 'none';
                }
            }
        });
        
        document.getElementById('displayCount').innerText = visibleCount;
        
        var container = document.getElementById('requestsList');
        container.classList.add('shake');
        setTimeout(function() { container.classList.remove('shake'); }, 500);
    }
    
    document.getElementById('searchHospital').addEventListener('keyup', function() {
        var searchValue = this.value.toLowerCase();
        var cards = document.querySelectorAll('.request-card');
        
        cards.forEach(function(card) {
            var hospital = card.getAttribute('data-hospital');
            if(hospital && hospital.includes(searchValue)) {
                card.style.display = '';
            } else {
                if(card.style.display !== 'none') {
                    card.style.display = 'none';
                }
            }
        });
    });
    
    function calculateStats() {
        var total = 0;
        var pending = 0;
        var urgent = 0;
        var fulfilled = 0;
        
        var cards = document.querySelectorAll('.request-card');
        cards.forEach(function(card) {
            total++;
            var status = card.getAttribute('data-status');
            var urgency = card.getAttribute('data-urgency');
            
            if(status === 'PENDING') pending++;
            if(status === 'FULFILLED') fulfilled++;
            if(urgency === 'URGENT' && status === 'PENDING') urgent++;
        });
        
        document.getElementById('totalRequests').innerText = total;
        document.getElementById('pendingCount').innerText = pending;
        document.getElementById('urgentCount').innerText = urgent;
        document.getElementById('fulfilledCount').innerText = fulfilled;
        document.getElementById('displayCount').innerText = total;
    }
    calculateStats();
    
    // Charts
    var statusCounts = [0, 0, 0];
    var bloodTypeRequests = {};
    
    <c:forEach items="${requests}" var="req">
        <c:choose>
            <c:when test="${req.status == 'PENDING'}">statusCounts[0]++;</c:when>
            <c:when test="${req.status == 'FULFILLED'}">statusCounts[1]++;</c:when>
            <c:when test="${req.status == 'CANCELLED'}">statusCounts[2]++;</c:when>
        </c:choose>
        
        var bt = '${req.bloodType.type}';
        if(bloodTypeRequests[bt]) bloodTypeRequests[bt]++;
        else bloodTypeRequests[bt] = 1;
    </c:forEach>
    
    var ctx1 = document.getElementById('statusChart').getContext('2d');
    new Chart(ctx1, {
        type: 'doughnut',
        data: {
            labels: ['Pending', 'Fulfilled', 'Cancelled'],
            datasets: [{
                data: [statusCounts[0], statusCounts[1], statusCounts[2]],
                backgroundColor: ['#ffc107', '#28a745', '#6c757d'],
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
    
    var bloodTypes = Object.keys(bloodTypeRequests);
    var requestCounts = Object.values(bloodTypeRequests);
    
    var ctx2 = document.getElementById('bloodTypeChart').getContext('2d');
    new Chart(ctx2, {
        type: 'bar',
        data: {
            labels: bloodTypes,
            datasets: [{
                label: 'Number of Requests',
                data: requestCounts,
                backgroundColor: 'rgba(255, 107, 107, 0.7)',
                borderRadius: 10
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
                    ticks: { color: 'white', stepSize: 1 }
                },
                x: { ticks: { color: 'white' } }
            }
        }
    });
    
    function refreshPage() {
        location.reload();
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>