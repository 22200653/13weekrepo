<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="board.BoardDAO, board.BoardVO, java.util.List" %>
<%
    BoardDAO dao = new BoardDAO();

    String type = request.getParameter("type");       // title / writer
    String keyword = request.getParameter("keyword"); // 검색어
    String sort = request.getParameter("sort");       // 정렬 기준 (title)

    List<BoardVO> posts;

    if (type != null && keyword != null && !keyword.trim().isEmpty()) {
        // 검색이 우선
        posts = dao.searchBoards(type, keyword.trim());
    } else if ("title".equals(sort)) {
        // 제목 정렬
        posts = dao.getBoardList("title");
    } else {
        // 기본 목록
        posts = dao.getBoardList();
    }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>자유게시판 - 목록</title>
    <link rel="stylesheet" href="../cssFile/style.css">
</head>
<body>

<div class="container">
    <div class="card">

        <div class="header">
            <div class="header-title">자유게시판</div>

            <form method="get" action="list.jsp" class="toolbar">
                <select class="select" name="type">
                    <option value="title" <%= "title".equals(type) ? "selected" : "" %>>제목</option>
                    <option value="writer" <%= "writer".equals(type) ? "selected" : "" %>>작성자</option>
                </select>

                <input type="text" class="input" name="keyword" placeholder="검색어 입력"
                       value="<%= keyword != null ? keyword : "" %>">

                <button class="btn btn-primary" type="submit">Search</button>
                <a href="list.jsp" class="btn btn-outline">Reset</a>
                <a href="write.jsp" class="btn btn-outline">Add</a>
            </form>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th class="center">no</th>
                    <th>
                        <a href="list.jsp?sort=title" class="sort-link">
                            title
                            <% if ("title".equals(sort)) { %>▲<% } %>
                        </a>
                    </th>
                    <th class="center">writer</th>
                    <th class="center">hit</th>
                    <th class="center">created_date</th>
                    <th class="center">menu</th>
                </tr>
                </thead>

                <tbody>
                <%
                    if (posts == null || posts.size() == 0) {
                %>
                <tr><td colspan="6" class="center" style="padding:20px;">게시물이 없습니다.</td></tr>
                <%
                } else {
                    for (BoardVO p : posts) {
                %>
                <tr>
                    <td class="center"><%= p.getSeq() %></td>
                    <td>
                        <a href="view.jsp?seq=<%=p.getSeq()%>"><%= p.getTitle() %></a>
                    </td>
                    <td class="center"><%= p.getWriter() %></td>
                    <td class="center"><%= p.getHit() %></td>
                    <td class="center"><%= p.getRegdate() %></td>
                    <td class="center">
                        <a href="edit.jsp?seq=<%=p.getSeq()%>" class="btn btn-sm btn-outline">Edit</a>
                        <a href="delete_ok.jsp?seq=<%=p.getSeq()%>"
                           onclick="return confirm('삭제하시겠습니까?');"
                           class="btn btn-sm btn-danger">Delete</a>
                    </td>
                </tr>
                <%
                        }
                    }
                %>
                </tbody>
            </table>
        </div>

        <div class="pagination">
            <a class="page active" href="#">1</a>
            <a class="page" href="#">2</a>
        </div>

    </div>

    <div class="footer">
        © 2025 MyBoard · All Rights Reserved
    </div>
</div>

</body>
</html>
