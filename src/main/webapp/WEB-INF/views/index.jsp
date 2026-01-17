<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Quản lý sản phẩm VIP</title>

  <link href="<c:url value='/static/vendors/bootstrap/dist/css/bootstrap.min.css' />" rel="stylesheet">
  <link href="<c:url value='/static/vendors/font-awesome/css/font-awesome.min.css' />" rel="stylesheet">
  <link href="<c:url value='/static/build/css/custom.min.css' />" rel="stylesheet">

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
      margin-bottom: 20px;
      text-transform: uppercase;
      letter-spacing: 1px;
    }


    .vip-card {
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.08);
      border: none;
      padding: 25px;
      margin-bottom: 30px;
      transition: all 0.3s ease;
    }

    .vip-card:hover {
      box-shadow: 0 15px 35px rgba(0,0,0,0.12);
    }


    .vip-card-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 25px;
      border-bottom: 1px solid #eee;
      padding-bottom: 15px;
    }

    .vip-card-header h2 {
      margin: 0;
      font-size: 18px;
      font-weight: 600;
      color: #555;
    }


    .btn-gradient-add {
      background: linear-gradient(45deg, #11998e, #38ef7d); /* Màu xanh ngọc */
      border: none;
      color: white;
      padding: 10px 25px;
      border-radius: 50px;
      font-weight: 600;
      box-shadow: 0 5px 15px rgba(56, 239, 125, 0.4);
      transition: all 0.3s;
    }

    .btn-gradient-add:hover {
      transform: translateY(-3px);
      box-shadow: 0 8px 20px rgba(56, 239, 125, 0.6);
      color: #fff;
    }


    .search-container {
      background: #f8f9fa;
      padding: 15px;
      border-radius: 15px;
      margin-bottom: 20px;
      border: 1px solid #e9ecef;
      display: flex;
      gap: 10px;
      align-items: center;
    }

    .form-control-vip {
      border-radius: 30px;
      border: 1px solid #ced4da;
      padding-left: 20px;
      height: 45px;
      box-shadow: none;
      flex-grow: 1; /* Tự giãn rộng */
      max-width: 400px;
    }

    .form-control-vip:focus {
      border-color: #4e54c8;
      box-shadow: 0 0 0 0.2rem rgba(78, 84, 200, 0.25);
    }


    .vip-table {
      width: 100%;
      border-collapse: separate;
      border-spacing: 0 10px; /* Tạo khoảng cách giữa các dòng */
    }

    .vip-table thead th {
      background: linear-gradient(45deg, #4e54c8, #8f94fb); /* Gradient Tím Xanh */
      color: white;
      padding: 15px;
      border: none;
      font-weight: 600;
      text-transform: uppercase;
      font-size: 13px;
      letter-spacing: 0.5px;
    }

    .vip-table thead th:first-child { border-radius: 10px 0 0 10px; }
    .vip-table thead th:last-child { border-radius: 0 10px 10px 0; }

    .vip-table tbody tr {
      background: #fff;
      box-shadow: 0 2px 10px rgba(0,0,0,0.05);
      transition: all 0.2s;
    }

    .vip-table tbody tr:hover {
      transform: scale(1.01);
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
      z-index: 10;
      position: relative;
    }

    .vip-table td {
      padding: 15px;
      vertical-align: middle;
      border-top: 1px solid #f0f0f0;
      border-bottom: 1px solid #f0f0f0;
      color: #555;
    }

    .vip-table td:first-child { border-left: 1px solid #f0f0f0; border-radius: 10px 0 0 10px; }
    .vip-table td:last-child { border-right: 1px solid #f0f0f0; border-radius: 0 10px 10px 0; }


    .product-thumb {
      width: 50px;
      height: 50px;
      object-fit: cover;
      border-radius: 8px;
      border: 1px solid #eee;
    }


    .code-badge {
      background: #e3f2fd;
      color: #1976d2;
      padding: 5px 10px;
      border-radius: 6px;
      font-weight: 600;
      font-size: 12px;
    }


    .action-btn {
      width: 35px;
      height: 35px;
      border-radius: 50%;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      margin: 0 3px;
      transition: all 0.3s;
      color: white;
    }

    .btn-edit { background: linear-gradient(45deg, #f2994a, #f2c94c); box-shadow: 0 4px 10px rgba(242, 201, 76, 0.4); }
    .btn-delete { background: linear-gradient(45deg, #eb3349, #f45c43); box-shadow: 0 4px 10px rgba(235, 51, 73, 0.4); }

    .action-btn:hover { transform: translateY(-3px); opacity: 0.9; color: white; }

    /* Phân trang tròn */
    .pagination > li > a {
      border-radius: 50% !important;
      margin: 0 3px;
      border: none;
      color: #555;
      font-weight: 600;
      width: 40px;
      height: 40px;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .pagination > .active > a {
      background: linear-gradient(45deg, #4e54c8, #8f94fb);
      color: white;
      box-shadow: 0 4px 10px rgba(78, 84, 200, 0.4);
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
            <i class="fa fa-paw"></i> <span>Gentelella Alela!</span>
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
        <i class="fa fa-cubes" style="color: #4e54c8;"></i> Danh sách sản phẩm
      </div>

      <div class="row">
        <div class="col-md-12">

          <div class="vip-card">

            <div class="vip-card-header">
              <h2><i class="fa fa-list-alt"></i> Quản lý kho hàng</h2>
              <a href="<c:url value='/product/add'/>" class="btn-gradient-add">
                <i class="fa fa-plus-circle"></i> Thêm sản phẩm mới
              </a>
            </div>

            <div class="search-container">
              <form method="get" action="<c:url value='/index'/>" style="display: flex; width: 100%; align-items: center; gap: 10px;">
                <i class="fa fa-search" style="font-size: 20px; color: #aaa;"></i>
                <input type="text" name="search" value="${search}" class="form-control form-control-vip" placeholder="Nhập tên hoặc mã sản phẩm để tìm..."/>

                <button type="submit" class="btn btn-primary" style="border-radius: 30px; padding: 10px 25px;">
                  Tìm kiếm
                </button>
                <a href="<c:url value='/index'/>" class="btn btn-default" style="border-radius: 30px; padding: 10px 20px;">
                  <i class="fa fa-refresh"></i>
                </a>
              </form>
            </div>

            <div class="table-responsive">
              <table class="table vip-table">
                <thead>
                <tr>
                  <th class="text-center" style="width: 50px;">#</th>
                  <th class="text-center">Hình ảnh</th>
                  <th>Mã SP</th>
                  <th>Tên sản phẩm</th>
                  <th>Mô tả chi tiết</th>
                  <th class="text-center">Thao tác</th>
                </tr>
                </thead>
                <tbody>

                <c:forEach items="${products}" var="p" varStatus="loop">
                  <tr>
                    <td class="text-center font-weight-bold" style="color: #999;">
                        ${(currentPage - 1) * pageSize + loop.index + 1}
                    </td>

                    <td class="text-center">
                      <img src="<c:url value='${p.imgUrl}'/>" class="product-thumb"
                           onerror="this.src='https://via.placeholder.com/50?text=SP'"/>
                    </td>

                    <td>
                      <span class="code-badge">${p.code}</span>
                    </td>

                    <td style="font-weight: 600; color: #333;">${p.name}</td>

                    <td style="font-size: 13px; color: #777;">
                      <c:choose>
                        <c:when test="${p.description.length() > 50}">
                          ${p.description.substring(0, 50)}...
                        </c:when>
                        <c:otherwise>
                          ${p.description}
                        </c:otherwise>
                      </c:choose>
                    </td>

                    <td class="text-center">
                      <a href="<c:url value='/product/edit/${p.id}'/>" class="action-btn btn-edit" title="Chỉnh sửa">
                        <i class="fa fa-pencil"></i>
                      </a>
                      <a href="<c:url value='/product/delete/${p.id}'/>" class="action-btn btn-delete"
                         onclick="return confirm('Cảnh báo: Bạn có chắc chắn muốn xóa sản phẩm này không?')" title="Xóa">
                        <i class="fa fa-trash"></i>
                      </a>
                    </td>
                  </tr>
                </c:forEach>

                <c:if test="${empty products}">
                  <tr>
                    <td colspan="6" class="text-center" style="padding: 40px;">
                      <i class="fa fa-box-open" style="font-size: 40px; color: #ddd; margin-bottom: 15px;"></i>
                      <p>Không tìm thấy sản phẩm nào trong kho.</p>
                    </td>
                  </tr>
                </c:if>

                </tbody>
              </table>
            </div>

            <c:if test="${totalPages > 1}">
              <div class="text-center" style="margin-top: 20px;">
                <ul class="pagination justify-content-center">

                  <li class="${currentPage == 1 ? 'disabled' : ''}">
                    <a href="<c:url value='/index?page=${currentPage - 1}&search=${search}'/>">
                      <i class="fa fa-chevron-left"></i>
                    </a>
                  </li>

                  <c:forEach begin="1" end="${totalPages}" var="i">
                    <li class="${i == currentPage ? 'active' : ''}">
                      <a href="<c:url value='/index?page=${i}&search=${search}'/>">${i}</a>
                    </li>
                  </c:forEach>

                  <li class="${currentPage == totalPages ? 'disabled' : ''}">
                    <a href="<c:url value='/index?page=${currentPage + 1}&search=${search}'/>">
                      <i class="fa fa-chevron-right"></i>
                    </a>
                  </li>

                </ul>
              </div>
            </c:if>
          </div>
        </div>
      </div>

    </div>
  </div>
</div>

<script src="<c:url value='/static/vendors/jquery/dist/jquery.min.js' />"></script>
<script src="<c:url value='/static/vendors/bootstrap/dist/js/bootstrap.min.js' />"></script>
<script src="<c:url value='/static/build/js/custom.min.js' />"></script>

</body>
</html>