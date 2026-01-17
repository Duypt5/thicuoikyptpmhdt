<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="menu_section">
    <h3>Chức năng</h3>
    <ul class="nav side-menu">

        <li>
            <a>
                <i class="fa fa-archive"></i>
                Quản lý kho
                <span class="fa fa-chevron-down"></span>
            </a>
            <ul class="nav child_menu">
                <li><a href="<c:url value='/invoice/import'/>">Nhập kho</a></li>
                <li><a href="<c:url value='/invoice/export'/>">Xuất kho</a></li>
                <li><a href="<c:url value='/stock'/>">Tồn kho</a></li>
                <li><a href="<c:url value='/invoice/list'/>">Danh sách hóa đơn</a></li>
                <li><a href="<c:url value='/history'/>">Lịch sử nhập / xuất</a></li>
            </ul>
        </li>

        <li>
            <a href="<c:url value='/index'/>">
                <i class="fa fa-home"></i>
                Trang chủ
            </a>
        </li>

        <li>
            <a><i class="fa fa-bar-chart-o"></i> Báo cáo <span class="fa fa-chevron-down"></span></a>
            <ul class="nav child_menu">
                <li><a href="<c:url value='/report/top-selling'/>">Top bán chạy</a></li>
            </ul>
        </li>

    </ul>
</div>