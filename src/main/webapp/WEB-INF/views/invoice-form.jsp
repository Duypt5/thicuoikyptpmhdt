<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${title} - Hệ thống VIP</title>

    <link href="<c:url value='/static/vendors/bootstrap/dist/css/bootstrap.min.css'/>" rel="stylesheet">
    <link href="<c:url value='/static/vendors/font-awesome/css/font-awesome.min.css'/>" rel="stylesheet">
    <link href="<c:url value='/static/build/css/custom.min.css'/>" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f0f2f5;
        }


        .vip-card {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            border: none;
            padding: 40px;
            margin-top: 20px;
            position: relative;
            overflow: hidden;
        }


        .vip-card-header {
            margin-bottom: 30px;
            text-align: center;
            position: relative;
        }

        .vip-card-header h2 {
            font-weight: 700;
            color: #2c3e50;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin: 0;
            font-size: 24px;
        }

        .vip-card-header::after {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background: linear-gradient(to right, #4e54c8, #8f94fb);
            margin: 15px auto 0;
            border-radius: 2px;
        }


        label {
            font-weight: 600;
            color: #555;
            margin-bottom: 8px;
            font-size: 14px;
        }


        .input-group-vip {
            position: relative;
            margin-bottom: 25px;
        }

        .input-group-vip .input-group-addon {
            background-color: #f8f9fa;
            border: 1px solid #ced4da;
            border-right: none;
            border-top-left-radius: 30px;
            border-bottom-left-radius: 30px;
            color: #4e54c8;
            font-size: 16px;
            padding: 10px 15px;
            width: 50px;
            text-align: center;
        }

        .form-control-vip {
            border-top-right-radius: 30px !important;
            border-bottom-right-radius: 30px !important;
            border-top-left-radius: 0;
            border-bottom-left-radius: 0;
            height: 45px;
            border: 1px solid #ced4da;
            border-left: none;
            box-shadow: none;
            padding-left: 10px;
            font-size: 14px;
            transition: all 0.3s;
        }

        .form-control-vip:focus {
            border-color: #4e54c8;
            box-shadow: none; /* Bỏ shadow mặc định */
            background-color: #fff;
        }

        /* Hiệu ứng khi focus cả group */
        .input-group-vip:focus-within .input-group-addon,
        .input-group-vip:focus-within .form-control-vip {
            border-color: #4e54c8;
            box-shadow: 0 0 0 0.2rem rgba(78, 84, 200, 0.1);
        }


        .btn-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
        }

        .btn-gradient-save {
            background: linear-gradient(45deg, #11998e, #38ef7d);
            border: none;
            color: white;
            padding: 12px 40px;
            border-radius: 50px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 5px 15px rgba(56, 239, 125, 0.4);
            transition: all 0.3s;
        }

        .btn-gradient-save:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(56, 239, 125, 0.6);
            color: #fff;
        }

        .btn-cancel {
            background: #e9ecef;
            color: #6c757d;
            border: none;
            padding: 12px 40px;
            border-radius: 50px;
            font-weight: 600;
            text-transform: uppercase;
            transition: all 0.3s;
        }

        .btn-cancel:hover {
            background: #dee2e6;
            color: #495057;
        }


        .alert-custom {
            border-radius: 10px;
            border: none;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            display: flex;
            align-items: center;
        }
        .alert-custom i {
            margin-right: 10px;
            font-size: 20px;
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

            <div class="clearfix"></div>

            <div class="row">
                <div class="col-md-8 col-md-offset-2 col-sm-12 col-xs-12"> <div class="vip-card">

                    <div class="vip-card-header">
                        <h2><i class="fa fa-edit"></i> Thông tin ${title}</h2>
                    </div>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-custom">
                            <i class="fa fa-exclamation-circle"></i> ${error}
                        </div>
                    </c:if>

                    <form:form modelAttribute="invoice"
                               action="${pageContext.request.contextPath}/invoice/save"
                               method="post">

                        <form:hidden path="type"/>

                        <div class="form-group">
                            <label>Sản phẩm cần xử lý</label>
                            <div class="input-group input-group-vip">
                                <span class="input-group-addon"><i class="fa fa-cube"></i></span>
                                <form:select path="product.id" cssClass="form-control form-control-vip" required="true">
                                    <form:option value="" label="-- Vui lòng chọn sản phẩm --"/>
                                    <form:options items="${products}" itemValue="id" itemLabel="name"/>
                                </form:select>
                            </div>
                            <form:errors path="product.id" cssClass="text-danger small"/>
                        </div>

                        <div class="row">
                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label>Số lượng</label>
                                    <div class="input-group input-group-vip">
                                        <span class="input-group-addon"><i class="fa fa-sort-numeric-asc"></i></span>
                                        <form:input path="qty" type="number" min="1" cssClass="form-control form-control-vip" required="true" placeholder="Nhập số lượng..."/>
                                    </div>
                                    <form:errors path="qty" cssClass="text-danger small"/>
                                </div>
                            </div>

                            <div class="col-md-6 col-sm-12">
                                <div class="form-group">
                                    <label>Đơn giá (VNĐ)</label>
                                    <div class="input-group input-group-vip">
                                        <span class="input-group-addon"><i class="fa fa-money"></i></span>
                                        <form:input path="price" type="number" step="1000" cssClass="form-control form-control-vip" required="true" placeholder="Nhập giá bán/nhập..."/>
                                    </div>
                                    <form:errors path="price" cssClass="text-danger small"/>
                                </div>
                            </div>
                        </div>

                        <div class="btn-container">
                            <a href="<c:url value='/stock'/>" class="btn btn-cancel">
                                <i class="fa fa-arrow-left"></i> Quay lại
                            </a>
                            <button type="submit" class="btn btn-gradient-save">
                                <i class="fa fa-check"></i> Lưu thông tin
                            </button>
                        </div>

                    </form:form>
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