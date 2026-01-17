<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${title}</title>

    <link href="<c:url value='/static/vendors/bootstrap/dist/css/bootstrap.min.css' />" rel="stylesheet">
    <link href="<c:url value='/static/vendors/font-awesome/css/font-awesome.min.css' />" rel="stylesheet">
    <link href="<c:url value='/static/build/css/custom.min.css' />" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>

        body { font-family: 'Poppins', sans-serif; background-color: #f0f2f5; }

        .vip-card {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            border: none;
            padding: 40px;
            margin-top: 20px;
            overflow: hidden;
            position: relative;
        }


        .vip-card::before {
            content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 5px;
            background: linear-gradient(90deg, #667eea, #764ba2);
        }

        h2.vip-title {
            text-align: center; font-weight: 700; color: #444; margin-bottom: 30px;
            text-transform: uppercase; letter-spacing: 1px;
        }

        label { font-weight: 600; color: #555; font-size: 14px; margin-bottom: 5px; }

        .input-group-vip { position: relative; margin-bottom: 20px; }

        .input-group-addon-vip {
            background-color: #f8f9fa; border: 1px solid #ced4da; border-right: none;
            color: #764ba2; min-width: 45px; text-align: center; font-size: 16px;
            border-radius: 30px 0 0 30px; padding: 10px;
        }

        .form-control-vip {
            height: 45px; border-radius: 0 30px 30px 0; border: 1px solid #ced4da;
            border-left: none; box-shadow: none; font-size: 14px;
        }

        .form-control-vip:focus { border-color: #764ba2; background: #fff; }


        .img-preview-box {
            width: 100%; height: 260px; border: 2px dashed #ddd; border-radius: 15px;
            display: flex; align-items: center; justify-content: center;
            background: #fafafa; margin-bottom: 20px; overflow: hidden;
        }
        .img-preview-box img { max-width: 100%; max-height: 100%; object-fit: contain; }


        .btn-container { text-align: center; margin-top: 30px; padding-top: 20px; border-top: 1px solid #eee; }

        .btn-vip-save {
            background: linear-gradient(45deg, #11998e, #38ef7d); border: none; color: #fff;
            padding: 10px 40px; border-radius: 50px; font-weight: 600; text-transform: uppercase;
            box-shadow: 0 4px 15px rgba(56, 239, 125, 0.4); transition: 0.3s;
        }
        .btn-vip-save:hover { transform: translateY(-3px); color: #fff; }

        .btn-vip-cancel {
            background: #e9ecef; color: #555; padding: 10px 30px; border-radius: 50px;
            font-weight: 600; border: none; margin-right: 15px;
        }
    </style>
</head>

<body class="nav-md">
<div class="container body">
    <div class="main_container">

        <div class="col-md-3 left_col">
            <div class="left_col scroll-view">
                <div class="navbar nav_title" style="border: 0;">
                    <a href="<c:url value='/index'/>" class="site_title"><i class="fa fa-paw"></i> <span>Alela!</span></a>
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
                </nav>
            </div>
        </div>

        <div class="right_col" role="main">
            <div class="row">
                <div class="col-md-10 col-md-offset-1">

                    <form:form modelAttribute="product" action="${pageContext.request.contextPath}/product/save" method="POST">
                        <form:hidden path="id" />
                        <form:hidden path="activeFlag" />
                        <form:hidden path="createDate" />
                        <form:hidden path="updateDate" />

                        <div class="vip-card">
                            <h2 class="vip-title"><i class="fa fa-edit"></i> ${title}</h2>

                            <div class="row">
                                <div class="col-md-7">

                                    <div class="form-group">
                                        <label>Mã sản phẩm <span class="text-danger">*</span></label>
                                        <div class="input-group input-group-vip">
                                            <span class="input-group-addon input-group-addon-vip"><i class="fa fa-barcode"></i></span>
                                            <form:input path="code" required="required" cssClass="form-control form-control-vip" placeholder="VD: SP001"/>
                                        </div>
                                        <form:errors path="code" cssClass="text-danger small"/>
                                    </div>

                                    <div class="form-group">
                                        <label>Tên sản phẩm <span class="text-danger">*</span></label>
                                        <div class="input-group input-group-vip">
                                            <span class="input-group-addon input-group-addon-vip"><i class="fa fa-tag"></i></span>
                                            <form:input path="name" required="required" cssClass="form-control form-control-vip" placeholder="Nhập tên sản phẩm..."/>
                                        </div>
                                        <form:errors path="name" cssClass="text-danger small"/>
                                    </div>

                                    <div class="form-group">
                                        <label>Danh mục <span class="text-danger">*</span></label>
                                        <div class="input-group input-group-vip">
                                            <span class="input-group-addon input-group-addon-vip"><i class="fa fa-list-ul"></i></span>
                                            <form:select path="category.id" cssClass="form-control form-control-vip" required="required">
                                                <form:option value="" label="-- Chọn danh mục --"/>
                                                <form:options items="${categories}" itemValue="id" itemLabel="name" />
                                            </form:select>
                                        </div>
                                        <form:errors path="category.id" cssClass="text-danger small"/>
                                    </div>

                                    <div class="form-group">
                                        <label>Giá bán (VNĐ) <span class="text-danger">*</span></label>
                                        <div class="input-group input-group-vip">
                                            <span class="input-group-addon input-group-addon-vip"><i class="fa fa-money"></i></span>
                                            <form:input path="price" type="number" required="required" cssClass="form-control form-control-vip" placeholder="Nhập giá bán..."/>
                                        </div>
                                        <form:errors path="price" cssClass="text-danger small"/>
                                    </div>

                                </div>

                                <div class="col-md-5">
                                    <label>Hình ảnh mô tả</label>

                                    <div class="img-preview-box">
                                        <img id="imagePreview" src="<c:url value='${product.imgUrl}'/>" onerror="this.style.display='none'; document.getElementById('placeholder-icon').style.display='block';" />
                                        <div id="placeholder-icon" style="text-align: center; color: #ccc; display: none;">
                                            <i class="fa fa-picture-o" style="font-size: 50px;"></i>
                                            <p>Chưa có ảnh</p>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label>URL Hình ảnh</label>
                                        <div class="input-group input-group-vip">
                                            <span class="input-group-addon input-group-addon-vip"><i class="fa fa-link"></i></span>
                                            <form:input path="imgUrl" id="imgUrlInput" cssClass="form-control form-control-vip" placeholder="Dán link ảnh vào đây..."/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label>Mô tả ngắn</label>
                                        <form:textarea path="description" rows="3" cssClass="form-control" style="border-radius: 15px; padding: 10px;" placeholder="Ghi chú thêm..."/>
                                    </div>
                                </div>
                            </div>

                            <div class="btn-container">
                                <a href="<c:url value='/index'/>" class="btn btn-vip-cancel">Hủy bỏ</a>
                                <button type="submit" class="btn btn-vip-save">Lưu dữ liệu</button>
                            </div>

                        </div>
                    </form:form>

                </div>
            </div>
        </div>

    </div>
</div>

<script src="<c:url value='/static/vendors/jquery/dist/jquery.min.js' />"></script>
<script src="<c:url value='/static/vendors/bootstrap/dist/js/bootstrap.min.js' />"></script>
<script src="<c:url value='/static/build/js/custom.min.js' />"></script>

<script>
    $(document).ready(function() {
        var $imgInput = $('#imgUrlInput');
        var $imgPreview = $('#imagePreview');
        var $placeholder = $('#placeholder-icon');

        function updateImage() {
            var url = $imgInput.val();
            if (url && url.trim() !== "") {
                $imgPreview.attr('src', url);
                $imgPreview.show(); $placeholder.hide();
            } else {
                $imgPreview.hide(); $placeholder.show();
            }
        }

        // Kiểm tra ngay khi load
        var currentSrc = "${product.imgUrl}";
        if (!currentSrc || currentSrc === "" || currentSrc === "null") {
            $imgPreview.hide(); $placeholder.show();
        } else { $placeholder.hide(); }

        $imgInput.on('input change', updateImage);
        $imgPreview.on('error', function() { $(this).hide(); $placeholder.show(); });
    });
</script>

</body>
</html>