<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Blood Bank System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .register-container {
            width: 100%;
            max-width: 500px;
        }
        
        .register-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            animation: fadeInUp 0.6s ease;
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .logo {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .logo i {
            font-size: 3rem;
            color: #e74c3c;
        }
        
        .logo h2 {
            font-size: 1.8rem;
            font-weight: 700;
            margin-top: 10px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            font-weight: 500;
            margin-bottom: 8px;
            color: #333;
        }
        
        .input-group {
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid #ddd;
            transition: 0.3s;
        }
        
        .input-group:focus-within {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }
        
        .input-group-text {
            background: white;
            border: none;
        }
        
        .form-control {
            border: none;
            padding: 12px;
        }
        
        .form-control:focus {
            box-shadow: none;
        }
        
        .btn-register {
            background: linear-gradient(135deg, #667eea, #764ba2);
            border: none;
            padding: 12px;
            border-radius: 12px;
            font-weight: 600;
            width: 100%;
            color: white;
            transition: 0.3s;
        }
        
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102,126,234,0.4);
        }
        
        .login-link {
            text-align: center;
            margin-top: 20px;
        }
        
        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        
        .login-link a:hover {
            text-decoration: underline;
        }
        
        .alert {
            border-radius: 12px;
            margin-bottom: 20px;
        }
        
        .password-strength {
            margin-top: 5px;
            font-size: 0.8rem;
        }
    </style>
</head>
<body>

<div class="register-container">
    <div class="register-card">
        <div class="logo">
            <i class="fas fa-user-plus"></i>
            <h2>Create Account</h2>
            <p class="text-muted">Join us in saving lives</p>
        </div>
        
        <% if(request.getAttribute("error") != null) { %>
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <form action="/BloodBankSystem/register" method="post">
            <div class="form-group">
                <label><i class="fas fa-user"></i> Full Name</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-user"></i></span>
                    <input type="text" name="fullName" class="form-control" placeholder="Enter your full name" required>
                </div>
            </div>
            
            <div class="form-group">
                <label><i class="fas fa-user-circle"></i> Username</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-user-circle"></i></span>
                    <input type="text" name="username" class="form-control" placeholder="Choose a username" required>
                </div>
            </div>
            
            <div class="form-group">
                <label><i class="fas fa-envelope"></i> Email</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                    <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
                </div>
            </div>
            
            <div class="form-group">
                <label><i class="fas fa-lock"></i> Password</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-lock"></i></span>
                    <input type="password" name="password" id="password" class="form-control" placeholder="Create a password" required>
                </div>
                <div class="password-strength" id="passwordStrength"></div>
            </div>
            
            <div class="form-group">
                <label><i class="fas fa-lock"></i> Confirm Password</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-check"></i></span>
                    <input type="password" name="confirmPassword" id="confirmPassword" class="form-control" placeholder="Confirm your password" required>
                </div>
            </div>
            
            <button type="submit" class="btn-register">
                <i class="fas fa-user-plus"></i> Register
            </button>
        </form>
        
        <div class="login-link">
            <p>Already have an account? <a href="/BloodBankSystem/login">Login here</a></p>
        </div>
        
        <hr class="my-3">
        
        <div class="text-center text-muted small">
            <p><i class="fas fa-heart" style="color: #e74c3c;"></i> Join the mission to save lives</p>
        </div>
    </div>
</div>

<script>
    // Password strength checker
    document.getElementById('password').addEventListener('keyup', function() {
        var password = this.value;
        var strength = document.getElementById('passwordStrength');
        
        if(password.length === 0) {
            strength.innerHTML = '';
            return;
        }
        
        var strengthLevel = 0;
        if(password.length >= 6) strengthLevel++;
        if(password.match(/[a-z]/)) strengthLevel++;
        if(password.match(/[A-Z]/)) strengthLevel++;
        if(password.match(/[0-9]/)) strengthLevel++;
        if(password.match(/[^a-zA-Z0-9]/)) strengthLevel++;
        
        switch(strengthLevel) {
            case 1:
                strength.innerHTML = '<span class="text-danger">Weak password</span>';
                break;
            case 2:
                strength.innerHTML = '<span class="text-warning">Fair password</span>';
                break;
            case 3:
                strength.innerHTML = '<span class="text-info">Good password</span>';
                break;
            case 4:
                strength.innerHTML = '<span class="text-success">Strong password</span>';
                break;
            case 5:
                strength.innerHTML = '<span class="text-success">Very Strong password</span>';
                break;
        }
    });
    
    // Password match checker
    document.getElementById('confirmPassword').addEventListener('keyup', function() {
        var password = document.getElementById('password').value;
        var confirm = this.value;
        
        if(password !== confirm) {
            this.style.borderColor = 'red';
        } else {
            this.style.borderColor = 'green';
        }
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>