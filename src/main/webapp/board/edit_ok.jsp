<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="board.BoardDAO, board.BoardVO, board.FileUpload" %>
<%
    request.setCharacterEncoding("UTF-8");

    FileUpload fu = new FileUpload();
    BoardVO vo = fu.uploadForUpdate(request);

    BoardDAO dao = new BoardDAO();
    dao.updateBoard(vo);

    response.sendRedirect("view.jsp?seq=" + vo.getSeq());
%>
