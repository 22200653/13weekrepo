<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>자유게시판 - 새 글 작성</title>
    <link rel="stylesheet" href="../cssFile/style.css">
</head>

<body>
<div class="container">
    <div class="card">

        <div class="header">
            <div class="header-title">새 글 작성</div>
            <a href="list.jsp" class="btn btn-outline">목록</a>
        </div>

        <div class="form-wrapper">
            <!-- 파일 업로드를 위해 enctype 추가 -->
            <form action="write_ok.jsp" method="post" enctype="multipart/form-data">

                <div class="form-row">
                    <label>제목 *</label>
                    <input type="text" name="title" required>
                </div>

                <div class="form-row">
                    <label>작성자 *</label>
                    <input type="text" name="writer" required>
                </div>

                <div class="form-row">
                    <label>내용 *</label>
                    <textarea name="content" required></textarea>
                </div>

                <div class="form-row">
                    <label>첨부파일</label>
                    <input type="file" name="uploadFile">
                </div>

                <div class="form-actions">
                    <button class="btn btn-primary" type="submit">저장</button>
                    <a class="btn btn-outline" href="list.jsp">취소</a>
                </div>

            </form>
        </div>

    </div>
</div>
</body>
</html>
