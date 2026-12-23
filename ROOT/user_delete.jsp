<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.io.File" %>
<%@ include file="db.jsp" %>
<%
    request.setCharacterEncoding("UTF-8");

    if (!"POST".equalsIgnoreCase(request.getMethod())
        || session.getAttribute("csrf_token") == null
        || request.getParameter("csrf_token") == null
        || !request.getParameter("csrf_token").equals(session.getAttribute("csrf_token"))) {
%>
<script>
    alert('잘못된 접근입니다.');
    history.back();
</script>
<%
        return;
    }

    String username = (String) session.getAttribute("username");
    Integer selfUid = (Integer) session.getAttribute("idx");
    if (username == null || selfUid == null) {
%>
<script>
    alert('로그인 후 이용하세요.');
    location.href = 'index.jsp';
</script>
<%
        return;
    }

    boolean isAdmin = "admin".equals(username);
    int targetUid = selfUid;
    if (isAdmin && request.getParameter("uid") != null) {
        try {
            int maybe = Integer.parseInt(request.getParameter("uid"));
            if (maybe > 0) targetUid = maybe;
        } catch (Exception e) {}
    }

    // 게시글이 남아 있으면 외래키 때문에 회원을 지울 수 없으므로 첨부파일과 게시글을 먼저 지운다
    PreparedStatement files = db_conn.prepareStatement(
        "SELECT board_file FROM board_table WHERE user_idx = ? AND board_file IS NOT NULL AND board_file <> ''");
    files.setInt(1, targetUid);
    ResultSet fileRs = files.executeQuery();
    while (fileRs.next()) {
        new File(application.getRealPath("/userupload"), fileRs.getString("board_file")).delete();
    }
    PreparedStatement deletePosts = db_conn.prepareStatement("DELETE FROM board_table WHERE user_idx = ?");
    deletePosts.setInt(1, targetUid);
    deletePosts.executeUpdate();

    PreparedStatement delete = db_conn.prepareStatement("DELETE FROM user_table WHERE user_idx = ?");
    delete.setInt(1, targetUid);
    delete.executeUpdate();

    if (!isAdmin || targetUid == selfUid) {
        session.invalidate();
%>
<script>
    alert('회원 탈퇴가 완료되었습니다.');
    window.location.href = 'index.jsp';
</script>
<%
    } else {
%>
<script>
    alert('회원이 삭제되었습니다.');
    window.location.href = 'admin/admin.jsp';
</script>
<%
    }
%>
