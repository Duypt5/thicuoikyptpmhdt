<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Đăng nhập hệ thống VIP</title>

    <link href="<c:url value='/static/vendors/bootstrap/dist/css/bootstrap.min.css'/>" rel="stylesheet">
    <link href="<c:url value='/static/vendors/font-awesome/css/font-awesome.min.css'/>" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            overflow: hidden;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .login_wrapper {
            width: 100%;
            max-width: 400px;
            padding: 15px;
        }

        .login_content {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px 30px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.2);
            text-align: center;
            color: #fff;
        }

        .login_content h1 {
            font-weight: 700;
            color: #fff;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 30px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }


        .input-group-custom {
            position: relative;
            margin-bottom: 25px;
        }

        .input-group-custom i {
            position: absolute;
            top: 50%;
            left: 15px;
            transform: translateY(-50%);
            color: #fff;
            font-size: 18px;
            z-index: 10;
            transition: 0.3s;
        }

        .form-control {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            border-radius: 30px;
            padding: 12px 15px 12px 45px;
            color: #fff;
            font-size: 15px;
            box-shadow: none;
            transition: 0.3s;
            height: 50px;
        }

        .form-control::placeholder {
            color: #e0e0e0;
        }

        .form-control:focus {
            background: rgba(255, 255, 255, 0.3);
            box-shadow: 0 0 15px rgba(255, 255, 255, 0.3);
            color: #fff;
        }


        .form-control:focus + i, .form-control:focus ~ i {
            color: #ffeb3b;
            text-shadow: 0 0 10px #ffeb3b;
        }


        .btn-vip {
            background: linear-gradient(45deg, #ff357a, #fff172);
            border: none;
            border-radius: 30px;
            padding: 12px;
            font-weight: 600;
            font-size: 16px;
            color: #fff;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 5px 15px rgba(255, 53, 122, 0.4);
            transition: 0.4s;
            width: 100%;
            cursor: pointer;
        }

        .btn-vip:hover {
            transform: translateY(-3px) scale(1.02);
            box-shadow: 0 10px 20px rgba(255, 53, 122, 0.6);
            background: linear-gradient(45deg, #fff172, #ff357a);
        }


        .alert-danger {
            background: rgba(255, 82, 82, 0.8);
            border: none;
            color: white;
            border-radius: 10px;
            font-size: 14px;
        }


        .separator {
            margin-top: 30px;
            border-top: 1px solid rgba(255,255,255,0.3);
            padding-top: 20px;
        }

        .separator h1 i {
            font-size: 26px;
            margin-right: 5px;
        }

        .separator p {
            font-size: 12px;
            color: rgba(255,255,255,0.8);
        }


        .btn:focus, .form-control:focus {
            outline: none !important;
            box-shadow: none;
        }
    </style>
</head>

<body>
<div class="login_wrapper">
    <section class="login_content">
        <form action="<c:url value='/processLogin'/>" method="post">

            <h1><i class="fa fa-rocket"></i> MEMBER LOGIN</h1>

            <c:if test="${not empty msg}">
                <div class="alert alert-danger">
                    <i class="fa fa-exclamation-triangle"></i> ${msg}
                </div>
            </c:if>

            <div class="input-group-custom">
                <i class="fa fa-user"></i>
                <input type="text" name="username" class="form-control" placeholder="Tên đăng nhập" required="" autocomplete="off"/>
            </div>

            <div class="input-group-custom">
                <i class="fa fa-lock"></i>
                <input type="password" name="password" class="form-control" placeholder="Mật khẩu" required="" />
            </div>

            <div style="margin-top: 25px;">
                <button type="submit" class="btn btn-vip">
                    Đăng nhập ngay <i class="fa fa-arrow-right"></i>
                </button>
            </div>

            <div class="clearfix"></div>

            <div class="separator">
                <div>
                    <h1><i class="fa fa-paw" style="color: #ffeeb3;"></i> Gentelella Alela!</h1>
                    <p>©2025 Quản lý kho nội bộ - <span style="color: #ffeb3b;">Phiên bản Pro</span></p>
                </div>
            </div>
        </form>
    </section>
</div>
</body>
</html>