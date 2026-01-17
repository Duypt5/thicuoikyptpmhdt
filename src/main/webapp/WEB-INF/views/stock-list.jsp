    <%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <!DOCTYPE html>
    <html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Quản lý Tồn kho</title>

        <link href="<c:url value='/static/vendors/bootstrap/dist/css/bootstrap.min.css'/>" rel="stylesheet">
        <link href="<c:url value='/static/vendors/font-awesome/css/font-awesome.min.css'/>" rel="stylesheet">
        <link href="<c:url value='/static/build/css/custom.min.css'/>" rel="stylesheet">

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

        <style>

            body { font-family: 'Poppins', sans-serif; background: #f7f7f7; font-size: 13px; color: #555; }

            .x_panel { border-radius: 8px; border: none; box-shadow: 0 2px 8px rgba(0,0,0,0.05); padding: 15px; }
            .x_title { border-bottom: 1px solid #eee; padding-bottom: 5px; margin-bottom: 15px; }
            .x_title h2 { font-weight: 600; color: #2c3e50; font-size: 16px; margin-top: 5px; }


            .table-hover tbody tr:hover { background-color: #f8fcfd; transition: 0.2s; }
            .table > thead > tr > th {
                border-bottom: 2px solid #3498db;
                color: #444;
                font-weight: 600;
                text-transform: uppercase;
                font-size: 12px;
                padding: 8px;
            }
            .table > tbody > tr > td {
                vertical-align: middle;
                padding: 8px;
                border-top: 1px solid #eee;
            }


            .code-badge {
                background: #fff; color: #1abc9c;
                padding: 2px 6px; border-radius: 3px;
                font-weight: 600; font-family: monospace; border: 1px solid #1abc9c;
                font-size: 11px;
            }


            .product-thumb {
                width: 32px; height: 32px; border-radius: 4px; object-fit: cover; /* Giảm kích thước ảnh */
                border: 1px solid #ddd; background: #fff; padding: 1px;
            }
            .icon-thumb {
                width: 32px; height: 32px; border-radius: 4px; background: #f0f0f0; color: #aaa;
                display: flex; align-items: center; justify-content: center; font-size: 14px;
            }


            .progress-mini { height: 5px; border-radius: 10px; background: #eee; margin-top: 4px; width: 80px; margin-bottom: 0;}
            .progress-bar-custom-red { background: #e74c3c; }
            .progress-bar-custom-green { background: #2ecc71; }


            .label-custom { padding: 4px 8px; border-radius: 12px; font-size: 10px; font-weight: 600; }
            .label-danger-custom { background: #feeeee; color: #c0392b; border: 1px solid #e74c3c; }
            .label-success-custom { background: #e8f8f5; color: #27ae60; border: 1px solid #2ecc71; }


            .product-name-text { font-weight: 600; color: #333; font-size: 13px; }
            .category-text { font-size: 11px; color: #888; }


            .qty-text { font-weight: 700; font-size: 13px; color: #333; }


            .empty-state-box { text-align: center; padding: 30px; color: #ccc; }
            .empty-state-box i { font-size: 40px; margin-bottom: 10px; color: #eee; }
        </style>
    </head>

    <body class="nav-md">
    <div class="container body">
        <div class="main_container">

            <div class="col-md-3 left_col">
                <div class="left_col scroll-view">
                    <div class="navbar nav_title" style="border: 0;">
                        <a href="<c:url value='/index'/>" class="site_title">
                            <i class="fa fa-cubes"></i> <span>Kho Hàng</span>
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
                        <div class="nav toggle"><a id="menu_toggle"><i class="fa fa-bars"></i></a></div>
                        <ul class="nav navbar-nav navbar-right">
                            <li>
                                <a href="javascript:;" class="user-profile dropdown-toggle" data-toggle="dropdown">
                                    <img src="<c:url value='/static/images/img.jpg'/>" alt="">Admin
                                    <span class=" fa fa-angle-down"></span>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </div>

            <div class="right_col" role="main">
                <div class="">
                    <div class="page-title">
                        <div class="title_left">
                            <h4 style="margin: 10px 0;"><i class="fa fa-bar-chart"></i> Báo cáo tồn kho</h4>
                        </div>
                    </div>

                    <div class="clearfix"></div>

                    <div class="row">
                        <div class="col-md-12 col-sm-12 col-xs-12">
                            <div class="x_panel">
                                <div class="x_title">
                                    <h2><i class="fa fa-list-alt"></i> Danh sách hàng hóa</h2>
                                    <div class="clearfix"></div>
                                </div>

                                <div class="x_content">
                                    <div class="table-responsive">
                                        <table class="table table-hover">
                                            <thead>
                                            <tr class="headings">
                                                <th class="text-center" width="4%">#</th>
                                                <th width="8%">Ảnh</th>
                                                <th width="12%">Mã SP</th>
                                                <th width="30%">Tên sản phẩm</th>
                                                <th width="15%">Tồn kho</th>
                                                <th width="15%" class="text-center">Trạng thái</th>
                                            </tr>
                                            </thead>
                                            <tbody>
                                            <c:forEach items="${stocks}" var="s" varStatus="loop">
                                                <tr>
                                                    <td class="text-center text-muted" style="font-size: 11px;">${loop.index + 1}</td>

                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${not empty s.product.imgUrl}">
                                                                <img src="<c:url value='${s.product.imgUrl}'/>" class="product-thumb" alt="img">
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div class="icon-thumb"><i class="fa fa-cube"></i></div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>

                                                    <td><span class="code-badge">${s.product.code}</span></td>

                                                    <td>
                                                        <div class="product-name-text">${s.product.name}</div>
                                                        <div class="category-text"><i class="fa fa-angle-right"></i> ${s.product.category.name}</div>
                                                    </td>

                                                    <td>
                                                        <div style="display: flex; align-items: center; justify-content: flex-start; gap: 10px;">
                                                            <span class="qty-text">${s.qty}</span>
                                                            <div class="progress progress-mini">
                                                                <div class="progress-bar ${s.qty < 10 ? 'progress-bar-custom-red' : 'progress-bar-custom-green'}"
                                                                     role="progressbar"
                                                                     style="width: ${s.qty > 100 ? 100 : s.qty}%;">
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </td>

                                                    <td class="text-center">
                                                        <c:choose>
                                                            <c:when test="${s.qty < 10}">
                                                                <span class="label-custom label-danger-custom">Sắp hết</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="label-custom label-success-custom">Sẵn sàng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </tr>
                                            </c:forEach>

                                            <c:if test="${empty stocks}">
                                                <tr>
                                                    <td colspan="6">
                                                        <div class="empty-state-box">
                                                            <i class="fa fa-inbox"></i>
                                                            <p>Kho hàng đang trống.</p>
                                                        </div>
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
        </div>
    </div>

    <script src="<c:url value='/static/vendors/jquery/dist/jquery.min.js'/>"></script>
    <script src="<c:url value='/static/vendors/bootstrap/dist/js/bootstrap.min.js'/>"></script>
    <script src="<c:url value='/static/build/js/custom.min.js'/>"></script>

    </body>
    </html>