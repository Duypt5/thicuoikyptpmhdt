<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh sách hóa đơn VIP</title>

    <link href="<c:url value='/static/vendors/bootstrap/dist/css/bootstrap.min.css'/>" rel="stylesheet">
    <link href="<c:url value='/static/vendors/font-awesome/css/font-awesome.min.css'/>" rel="stylesheet">
    <link href="<c:url value='/static/build/css/custom.min.css'/>" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f0f2f5;
        }

        .page-header-title {
            font-size: 24px;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 1px;
            display: flex;
            align-items: center;
        }

        .page-header-title i {
            margin-right: 10px;
            color: #4e54c8;
        }


        .vip-card {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            padding: 25px;
            border: none;
        }


        .vip-table {
            border-collapse: separate;
            border-spacing: 0 12px;
            width: 100%;
        }

        .vip-table thead th {
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%); /* Gradient Xanh Dương mát mắt */
            color: white;
            border: none;
            padding: 15px;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
        }

        .vip-table thead th:first-child { border-radius: 10px 0 0 10px; }
        .vip-table thead th:last-child { border-radius: 0 10px 10px 0; }

        .vip-table tbody tr {
            background: #fff;
            box-shadow: 0 5px 10px rgba(0,0,0,0.05); /* Đổ bóng nhẹ cho từng dòng */
            transition: all 0.25s ease;
        }

        .vip-table tbody tr:hover {
            transform: scale(1.01); /* Phóng to nhẹ khi di chuột */
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            z-index: 10;
        }

        .vip-table td {
            padding: 15px;
            vertical-align: middle;
            border-top: 1px solid #f8f9fa;
            border-bottom: 1px solid #f8f9fa;
            color: #555;
            font-size: 14px;
        }

        .vip-table td:first-child { border-left: 1px solid #f8f9fa; border-radius: 10px 0 0 10px; }
        .vip-table td:last-child { border-right: 1px solid #f8f9fa; border-radius: 0 10px 10px 0; }


        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .status-import {
            background-color: #e6fffa;
            color: #2c7a7b;
            border: 1px solid #b2f5ea;
        }

        .status-export {
            background-color: #fff5f5;
            color: #c53030;
            border: 1px solid #fed7d7;
        }


        .invoice-code {
            font-family: 'Consolas', monospace;
            background: #edf2f7;
            color: #2d3748;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: bold;
            border: 1px solid #e2e8f0;
        }


        .price-text {
            font-weight: 700;
            color: #2c3e50;
        }


        .qty-badge {
            background: #f0f0f0;
            padding: 5px 10px;
            border-radius: 5px;
            font-weight: 600;
        }
    </style>
</head>

<body class="nav-md">
<div class="container body">
    <div class="main_container">

        <div class="col-md-3 left_col">
            <div class="left_col scroll-view">
                <div class="navbar nav_title" style="border: 0;">
                    <a href="<c:url value='/index'/>" class="site_title">
                        <i class="fa fa-paw"></i>
                        <span>Gentelella Alela!</span>
                    </a>
                </div>
                <div class="clearfix"></div>
                <div id="sidebar-menu" class="main_menu_side hidden-print main_menu">
                    <jsp:include page="sidebar.jsp"/>
                </div>
            </div>
        </div>
        <div class="top_nav">
            <div class="nav_menu">
                <nav>
                    <div class="nav toggle">
                        <a id="menu_toggle"><i class="fa fa-bars"></i></a>
                    </div>
                </nav>
            </div>
        </div>
        <div class="right_col" role="main">

            <div class="page-header-title">
                <i class="fa fa-file-text"></i> Danh sách Hóa đơn
            </div>

            <div class="row">
                <div class="col-md-12 col-sm-12 col-xs-12">

                    <div class="vip-card">

                        <div class="table-responsive">
                            <table class="table vip-table">
                                <thead>
                                <tr>
                                    <th class="text-center">#</th>
                                    <th>Mã hóa đơn</th>
                                    <th class="text-center">Loại phiếu</th>
                                    <th>Sản phẩm</th>
                                    <th class="text-center">Số lượng</th>
                                    <th class="text-right">Tổng giá trị</th>
                                    <th class="text-center">Thời gian</th>
                                </tr>
                                </thead>
                                <tbody>

                                <c:forEach items="${invoices}" var="i" varStatus="loop">
                                    <tr>
                                        <td class="text-center font-weight-bold" style="color: #999;">
                                                ${loop.index + 1}
                                        </td>

                                        <td>
                                            <span class="invoice-code">
                                                <i class="fa fa-hashtag" style="font-size: 10px;"></i> ${i.code}
                                            </span>
                                        </td>

                                        <td class="text-center">
                                            <c:choose>
                                                <c:when test="${i.type == 1}">
                                                    <span class="status-badge status-import">
                                                        <i class="fa fa-arrow-down"></i> Nhập kho
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge status-export">
                                                        <i class="fa fa-arrow-up"></i> Xuất kho
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td style="font-weight: 600; color: #444;">
                                                ${i.product.name}
                                        </td>

                                        <td class="text-center">
                                            <span class="qty-badge">${i.qty}</span>
                                        </td>

                                        <td class="text-right price-text">
                                            <fmt:formatNumber value="${i.price}" type="currency" currencySymbol="VNĐ" maxFractionDigits="0"/>
                                        </td>

                                        <td class="text-center" style="font-size: 13px; color: #777;">
                                            <i class="fa fa-clock-o"></i> ${i.createDate}
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty invoices}">
                                    <tr>
                                        <td colspan="7" class="text-center" style="padding: 40px;">
                                            <i class="fa fa-folder-open-o" style="font-size: 50px; color: #ddd; margin-bottom: 15px;"></i>
                                            <p style="color: #999;">Chưa phát sinh hóa đơn nào trong hệ thống.</p>
                                        </td>
                                    </tr>
                                </c:if>

                                </tbody>
                            </table>
                        </div>

                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="<c:url value='/static/vendors/jquery/dist/jquery.min.js'/>"></script>
<script src="<c:url value='/static/vendors/bootstrap/dist/js/bootstrap.min.js'/>"></script>
<script src="<c:url value='/static/build/js/custom.min.js'/>"></script>

</body>
</html>