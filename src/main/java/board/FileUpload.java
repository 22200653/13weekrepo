package board;

import com.oreilly.servlet.MultipartRequest;
import com.oreilly.servlet.multipart.DefaultFileRenamePolicy;

import javax.servlet.http.HttpServletRequest;
import java.io.File;
import java.io.IOException;

public class FileUpload {

    private static final int MAX_SIZE = 10 * 1024 * 1024; // 10MB
    private static final String ENCODING = "UTF-8";

    // MultipartRequest 생성 공통 메서드
    private MultipartRequest getMultipartRequest(HttpServletRequest request) throws IOException {
        // /upload 폴더의 실제 경로
        String uploadPath = request.getServletContext().getRealPath("/upload");

        // 폴더가 없으면 자동 생성
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists() || !uploadDir.isDirectory()) {
            uploadDir.mkdirs();   // 상위 폴더까지 모두 생성
        }

        return new MultipartRequest(
                request,
                uploadPath,
                MAX_SIZE,
                ENCODING,
                new DefaultFileRenamePolicy()
        );
    }


    // 새 글 작성용 업로드
    public BoardVO uploadForInsert(HttpServletRequest request) throws IOException {
        MultipartRequest multi = getMultipartRequest(request);

        BoardVO vo = new BoardVO();
        vo.setTitle(multi.getParameter("title"));
        vo.setWriter(multi.getParameter("writer"));
        vo.setContent(multi.getParameter("content"));

        String fileName = multi.getFilesystemName("uploadFile");
        vo.setUploadFile(fileName); // null 일 수도 있음

        // hit는 DB에서 default 0 처리
        return vo;
    }

    // 글 수정용 업로드
    public BoardVO uploadForUpdate(HttpServletRequest request) throws IOException {
        MultipartRequest multi = getMultipartRequest(request);

        BoardVO vo = new BoardVO();

        String seqStr = multi.getParameter("seq");
        if (seqStr != null && !seqStr.isEmpty()) {
            vo.setSeq(Integer.parseInt(seqStr));
        }

        vo.setTitle(multi.getParameter("title"));
        vo.setWriter(multi.getParameter("writer"));
        vo.setContent(multi.getParameter("content"));

        // 새 파일이 올라왔는지 확인
        String newFile = multi.getFilesystemName("uploadFile");
        if (newFile != null) {
            vo.setUploadFile(newFile);
        } else {
            // 새 파일 없으면 기존 파일명 유지
            String existingFile = multi.getParameter("existingFile");
            vo.setUploadFile(existingFile);
        }

        // hit는 여기서 건드리지 않음 (updateHit()로 관리)
        return vo;
    }
}
