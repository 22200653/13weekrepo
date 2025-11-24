package board;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BoardDAO {

    private final String BOARD_INSERT =
            "insert into BOARD (title, writer, content) values (?,?,?)";
    private final String BOARD_UPDATE =
            "update BOARD set title=?, writer=?, content=? where seq=?";
    private final String BOARD_DELETE =
            "delete from BOARD where seq=?";
    private final String BOARD_GET =
            "select * from BOARD where seq=?";
    private final String BOARD_LIST =
            "select * from BOARD order by seq desc";

    // 글 추가
    public int insertBoard(BoardVO vo) {
        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(BOARD_INSERT)) {

            stmt.setString(1, vo.getTitle());
            stmt.setString(2, vo.getWriter());
            stmt.setString(3, vo.getContent());

            return stmt.executeUpdate(); // 성공 시 1

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // 글 삭제
    public int deleteBoard(int seq) {
        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(BOARD_DELETE)) {

            stmt.setInt(1, seq);
            return stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // 글 수정
    public int updateBoard(BoardVO vo) {
        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(BOARD_UPDATE)) {

            stmt.setString(1, vo.getTitle());
            stmt.setString(2, vo.getWriter());
            stmt.setString(3, vo.getContent());
            stmt.setInt(4, vo.getSeq());

            return stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // 글 1개 조회
    public BoardVO getBoard(int seq) {
        BoardVO one = null;

        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(BOARD_GET)) {

            stmt.setInt(1, seq);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    one = new BoardVO();
                    one.setSeq(rs.getInt("seq"));
                    one.setTitle(rs.getString("title"));
                    one.setWriter(rs.getString("writer"));
                    one.setContent(rs.getString("content"));
                    one.setRegdate(rs.getTimestamp("regdate"));
                    one.setCnt(rs.getInt("cnt"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return one;
    }

    // 글 전체 목록 조회
    public List<BoardVO> getBoardList() {
        List<BoardVO> list = new ArrayList<>();

        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(BOARD_LIST);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                BoardVO one = new BoardVO();
                one.setSeq(rs.getInt("seq"));
                one.setTitle(rs.getString("title"));
                one.setWriter(rs.getString("writer"));
                one.setContent(rs.getString("content"));
                one.setRegdate(rs.getTimestamp("regdate"));
                one.setCnt(rs.getInt("cnt"));
                list.add(one);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ✅ 제목/작성자 검색 기능 (최종)
    public List<BoardVO> searchBoards(String type, String keyword) {
        List<BoardVO> list = new ArrayList<>();

        // 안전하게 컬럼 고정(화이트리스트) : SQL Injection 방지
        String column = "title";
        if ("writer".equals(type)) column = "writer";

        String sql = "select * from BOARD where " + column + " like ? order by seq desc";

        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, "%" + keyword + "%");

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    BoardVO one = new BoardVO();
                    one.setSeq(rs.getInt("seq"));
                    one.setTitle(rs.getString("title"));
                    one.setWriter(rs.getString("writer"));
                    one.setContent(rs.getString("content"));
                    one.setRegdate(rs.getTimestamp("regdate"));
                    one.setCnt(rs.getInt("cnt"));
                    list.add(one);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
