package board;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class JDBCUtil {

    // ✅ Walab MariaDB 접속 정보
    private static final String DB_HOST = "walab.handong.edu";
    private static final int DB_PORT = 3306;
    private static final String DB_NAME = "W25_22200653";   // 보통 Walab 스키마명이 계정명과 동일
    private static final String DB_USER = "W25_22200653";
    private static final String DB_PASSWORD = "iP3aey";

    private static final String JDBC_URL =
            "jdbc:mariadb://" + DB_HOST + ":" + DB_PORT + "/" + DB_NAME +
                    "?useUnicode=true&characterEncoding=UTF-8";

    // ✅ MariaDB Driver
    private static final String JDBC_DRIVER = "org.mariadb.jdbc.Driver";

    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName(JDBC_DRIVER);
        return DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASSWORD);
    }

    // (선택) 로컬 연결 테스트용
    public static void main(String[] args) {
        try (Connection conn = getConnection()) {
            System.out.println("DB 연결 성공!");
        } catch (Exception e) {
            System.out.println("DB 연결 실패!");
            e.printStackTrace();
        }
    }
}
