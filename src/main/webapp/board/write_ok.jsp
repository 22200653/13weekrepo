<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="board.BoardDAO, board.BoardVO" %>
<%
    request.setCharacterEncoding("UTF-8");

    String title = request.getParameter("title");
    String writer = request.getParameter("writer");
    String content = request.getParameter("content");

    BoardVO vo = new BoardVO();
    vo.setTitle(title);
    vo.setWriter(writer);
    vo.setContent(content);

    BoardDAO dao = new BoardDAO();
    dao.insertBoard(vo);

    response.sendRedirect("list.jsp");
%>
