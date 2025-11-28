<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="board.BoardDAO, board.BoardVO" %>
<%
    int seq = Integer.parseInt(request.getParameter("seq"));
    BoardDAO dao = new BoardDAO();
    BoardVO post = dao.getBoard(seq);

    if (post == null) {
        response.sendRedirect("list.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>자유게시판 - 글 수정</title>
    <link rel="stylesheet" href="../cssFile/style.css">
</head>

<body>
<div class="container">
    <div class="card">

        <div class="header">
            <div class="header-title">글 수정</div>
            <a href="list.jsp" class="btn btn-outline">목록</a>
        </div>

        <div class="form-wrapper">
            <form action="edit_ok.jsp" method="post" enctype="multipart/form-data">
                <input type="hidden" name="seq" value="<%= post.getSeq() %>">
                <input type="hidden" name="existingFile" value="<%= post.getUploadFile() != null ? post.getUploadFile() : "" %>">

                <div class="form-row">
                    <label>제목 *</label>
                    <input type="text" name="title" value="<%= post.getTitle() %>" required>
                </div>

                <div class="form-row">
                    <label>작성자 *</label>
                    <input type="text" name="writer" value="<%= post.getWriter() %>" required>
                </div>

                <div class="form-row">
                    <label>내용 *</label>
                    <textarea name="content" required><%= post.getContent() %></textarea>
                </div>

                <div class="form-row">
                    <label>현재 첨부파일</label>
                    <div>
                        <%
                            String fileName = post.getUploadFile();
                            if (fileName != null && !fileName.isEmpty()) {
                        %>
                        <a href="../upload/<%= fileName %>"><%= fileName %></a>
                        <%
                        } else {
                        %>
                        없음
                        <%
                            }
                        %>
                    </div>
                </div>

                <div class="form-row">
                    <label>새 첨부파일 (선택)</label>
                    <input type="file" name="uploadFile">
                </div>

                <div class="form-actions">
                    <button class="btn btn-primary" type="submit">수정 저장</button>
                    <a class="btn btn-outline" href="view.jsp?seq=<%= post.getSeq() %>">취소</a>
                </div>

            </form>
        </div>

    </div>
</div>
</body>
</html>
