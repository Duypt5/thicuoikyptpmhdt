<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lịch sử nhập / xuất VIP</title>

    <link href="<c:url value='/static/vendors/bootstrap/dist/css/bootstrap.min.css'/>" rel="stylesheet">
    <link href="<c:url value='/static/vendors/font-awesome/css/font-awesome.min.css'/>" rel="stylesheet">
    <link href="<c:url value='/static/build/css/custom.min.css'/>" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f7f7f7;
        }

        .page-title h3 {
            font-weight: 700;
            color: #2c3e50;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 20px;
        }


        .vip-card {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            border: none;
            overflow: hidden; /* Để bo tròn góc header */
            padding: 0;
            margin-bottom: 30px;
        }


        .vip-table-head {
            background: linear-gradient(45deg, #6a11cb, #2575fc); /* Màu Tím - Xanh */
            color: white;
            text-transform: uppercase;
            font-size: 14px;
            letter-spacing: 1px;
        }

        .vip-table-head th {
            border: none !important;
            padding: 15px !important;
            text-align: center;
        }


        .table-hover tbody tr {
            transition: all 0.2s ease-in-out;
        }

        .table-hover tbody tr:hover {
            background-color: #f0f4ff;
            transform: scale(1.005);
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            z-index: 10;
            position: relative;
        }

        .table td {
            vertical-align: middle !important;
            padding: 12px !important;
            color: #555;
            font-size: 14px;
            border-top: 1px solid #eee;
        }


        .badge-vip {
            padding: 8px 12px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
            min-width: 100px;
            text-align: center;
        }

        .badge-import {
            background: rgba(46, 204, 113, 0.15);
            color: #27ae60;
            border: 1px solid rgba(46, 204, 113, 0.3);
        }

        .badge-export {
            background: rgba(231, 76, 60, 0.15);
            color: #c0392b;
            border: 1px solid rgba(231, 76, 60, 0.3);
        }


        .badge-vip i {
            margin-right: 5px;
        }


        .price-text {
            font-weight: bold;
            color: #2c3e50;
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

            <div class="page-title">
                <div class="title_left">
                    <h3><i class="fa fa-history" style="color: #6a11cb;"></i> Lịch sử Nhập / Xuất Kho</h3>
                </div>
            </div>

            <div class="clearfix"></div>

            <div class="row">
                <div class="col-md-12 col-sm-12 col-xs-12">

                    <div class="vip-card">
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead class="vip-table-head">
                                <tr>
                                    <th>STT</th>
                                    <th>Trạng thái</th> <th style="text-align: left; padding-left: 20px;">Tên Sản phẩm</th>
                                    <th>Số lượng</th>
                                    <th style="text-align: right; padding-right: 20px;">Giá trị</th>
                                    <th>Thời gian</th>
                                </tr>
                                </thead>
                                <tbody>

                                <c:forEach items="${histories}" var="h" varStatus="loop">
                                    <tr>
                                        <td class="text-center font-weight-bold">${loop.index + 1}</td>

                                        <td class="text-center">
                                            <c:choose>
                                                <c:when test="${h.type == 1}">
                                                    <span class="badge-vip badge-import">
                                                        <i class="fa fa-arrow-circle-down"></i> Nhập kho
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge-vip badge-export">
                                                        <i class="fa fa-arrow-circle-up"></i> Xuất kho
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td style="font-weight: 600; padding-left: 20px;">${h.product.name}</td>

                                        <td class="text-center">
                                            <span style="background: #eee; padding: 5px 10px; border-radius: 5px; font-weight: bold;">
                                                    ${h.qty}
                                            </span>
                                        </td>

                                        <td class="text-right price-text" style="padding-right: 20px;">
                                            <fmt:formatNumber value="${h.price}" type="currency" currencySymbol="VNĐ" maxFractionDigits="0"/>
                                        </td>

                                        <td class="text-center">
                                            <i class="fa fa-clock-o" style="color: #999;"></i> ${h.createDate}
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty histories}">
                                    <tr>
                                        <td colspan="6" class="text-center" style="padding: 50px;">
                                            <i class="fa fa-inbox" style="font-size: 40px; color: #ddd;"></i>
                                            <p style="margin-top: 10px; color: #999;">Chưa có dữ liệu lịch sử nào.</p>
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