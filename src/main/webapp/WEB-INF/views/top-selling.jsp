<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Top 10 Sản Phẩm Bán Chạy</title>
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">

  <style>
    body {
      background-color: #f8f9fa;
      padding: 20px;
    }
    .card {
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      border: none;
    }
    .table img {
      border-radius: 5px;
      object-fit: cover;
      border: 1px solid #ddd;
    }
    .header-title {
      color: #2c3e50;
      font-weight: bold;
      margin-bottom: 20px;
      text-transform: uppercase;
    }
  </style>
</head>
<body>

<div class="container">
  <div class="card">
    <div class="card-body">

      <div class="mb-3">
        <a href="<c:url value='/index'/>" class="btn btn-secondary">
          <i class="fas fa-arrow-left"></i> Quay lại trang chủ
        </a>
      </div>

      <h2 class="text-center header-title">Top 10 Sản Phẩm Bán Chạy</h2>

      <div class="table-responsive">
        <table class="table table-bordered table-hover table-striped">
          <thead class="thead-dark">
          <tr>
            <th class="text-center">#</th>
            <th class="text-center">Mã sản phẩm</th>
            <th>Tên sản phẩm</th>
            <th class="text-center">Danh mục</th>
            <th class="text-center">Hình ảnh</th>
          </tr>
          </thead>
          <tbody>
          <c:if test="${empty products}">
            <tr>
              <td colspan="5" class="text-center">Chưa có dữ liệu bán hàng</td>
            </tr>
          </c:if>

          <c:forEach var="p" items="${products}" varStatus="loop">
            <tr>
              <td class="text-center font-weight-bold">${loop.index + 1}</td>
              <td class="text-center"><span class="badge badge-info">${p.code}</span></td>
              <td>${p.name}</td>
              <td class="text-center">${p.category.name}</td>
              <td class="text-center">
                <img src="<c:url value='${p.imgUrl}'/>" width="60" height="60"
                     onerror="this.src='https://via.placeholder.com/60'"/>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>

</body>
</html>