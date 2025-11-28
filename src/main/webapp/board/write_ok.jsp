<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="board.BoardDAO, board.BoardVO, board.FileUpload" %>

<%
    request.setCharacterEncoding("UTF-8");

    BoardVO vo = null;

    try {
        FileUpload fu = new FileUpload();
        vo = fu.uploadForInsert(request);
    } catch (Exception e) {
        e.printStackTrace();
        // 에러 메시지 브라우저에 출력 후 뒤로 가기
        out.println("<script>alert('파일 업로드 중 오류가 발생했습니다.'); history.back();</script>");
        return;   // 더 진행하지 않고 여기서 끝
    }

    BoardDAO dao = new BoardDAO();
    dao.insertBoard(vo);

    response.sendRedirect("list.jsp");
%>
