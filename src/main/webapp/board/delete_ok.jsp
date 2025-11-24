<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="board.BoardDAO" %>
<%
    int seq = Integer.parseInt(request.getParameter("seq"));

    BoardDAO dao = new BoardDAO();
    dao.deleteBoard(seq);

    response.sendRedirect("list.jsp");
%>
