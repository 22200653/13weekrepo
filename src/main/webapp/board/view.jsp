<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="board.BoardDAO, board.BoardVO" %>
<%
    int seq = Integer.parseInt(request.getParameter("seq"));

    BoardDAO dao = new BoardDAO();

    // 조회수 증가
    dao.updateHit(seq);

    // 글 정보 조회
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
    <title>자유게시판 - 상세보기</title>
    <link rel="stylesheet" href="../cssFile/style.css">
</head>
<body>
<div class="container">
    <div class="card">

        <div class="header">
            <div class="header-title">게시글 상세보기</div>
            <div>
                <a href="list.jsp" class="btn btn-outline">목록</a>
            </div>
        </div>

        <div class="view-wrapper">
            <div class="view-row">
                <span class="view-label">제목</span>
                <div class="view-value"><%= post.getTitle() %></div>
            </div>

            <div class="view-row meta">
                <span>작성자: <strong><%= post.getWriter() %></strong></span>
                <span>작성일: <%= post.getRegdate() %></span>
                <span>조회수: <%= post.getHit() %></span>
            </div>

            <div class="view-row">
                <span class="view-label">내용</span>
                <div class="view-content"><%= post.getContent().replaceAll("\n", "<br>") %></div>
            </div>

            <div class="view-row">
                <span class="view-label">첨부파일</span>
                <div class="view-value">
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

            <div class="view-actions">
                <a href="edit.jsp?seq=<%= post.getSeq() %>" class="btn btn-outline">수정</a>
                <a href="delete_ok.jsp?seq=<%= post.getSeq() %>"
                   onclick="return confirm('삭제하시겠습니까?');"
                   class="btn btn-danger">삭제</a>
            </div>
        </div>

    </div>

    <div class="footer">
        © 2025 MyBoard · All Rights Reserved
    </div>
</div>
</body>
</html>
